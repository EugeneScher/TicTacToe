import Foundation
import Vapor
import Leaf
import Domain
import Datasource

public struct GameViewContext: Encodable {
    let gameId: String
    let cell0, cell1, cell2, cell3, cell4, cell5, cell6, cell7, cell8: String
    let cell0Class, cell1Class, cell2Class, cell3Class, cell4Class, cell5Class, cell6Class, cell7Class, cell8Class: String
    let gameOver: Bool
    
    public init(game: CurrentGame, gameService: GameServiceProtocol) {
        self.gameId = game.id.uuidString
        
        func getCellData(_ val: Int) -> (String, String) {
            switch val {
            case GameBoard.playerX: return ("X", "x")
            case GameBoard.playerO: return ("O", "o")
            default: return ("", "")
            }
        }
        
        var cells: [(String, String)] = []
        for row in 0..<3 {
            for col in 0..<3 {
                cells.append(getCellData(game.board[row, col]))
            }
        }
        
        self.cell0 = cells[0].0; self.cell0Class = cells[0].1
        self.cell1 = cells[1].0; self.cell1Class = cells[1].1
        self.cell2 = cells[2].0; self.cell2Class = cells[2].1
        self.cell3 = cells[3].0; self.cell3Class = cells[3].1
        self.cell4 = cells[4].0; self.cell4Class = cells[4].1
        self.cell5 = cells[5].0; self.cell5Class = cells[5].1
        self.cell6 = cells[6].0; self.cell6Class = cells[6].1
        self.cell7 = cells[7].0; self.cell7Class = cells[7].1
        self.cell8 = cells[8].0; self.cell8Class = cells[8].1
        
        self.gameOver = game.board.isFull() || gameService.checkGameResult(for: game.board).isGameOver
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(gameId, forKey: .gameId)
        try container.encode(cell0, forKey: .cell0)
        try container.encode(cell1, forKey: .cell1)
        try container.encode(cell2, forKey: .cell2)
        try container.encode(cell3, forKey: .cell3)
        try container.encode(cell4, forKey: .cell4)
        try container.encode(cell5, forKey: .cell5)
        try container.encode(cell6, forKey: .cell6)
        try container.encode(cell7, forKey: .cell7)
        try container.encode(cell8, forKey: .cell8)
        try container.encode(cell0Class, forKey: .cell0Class)
        try container.encode(cell1Class, forKey: .cell1Class)
        try container.encode(cell2Class, forKey: .cell2Class)
        try container.encode(cell3Class, forKey: .cell3Class)
        try container.encode(cell4Class, forKey: .cell4Class)
        try container.encode(cell5Class, forKey: .cell5Class)
        try container.encode(cell6Class, forKey: .cell6Class)
        try container.encode(cell7Class, forKey: .cell7Class)
        try container.encode(cell8Class, forKey: .cell8Class)
        try container.encode(gameOver, forKey: .gameOver)
    }
    
    private enum CodingKeys: String, CodingKey {
        case gameId, cell0, cell1, cell2, cell3, cell4, cell5, cell6, cell7, cell8
        case cell0Class, cell1Class, cell2Class, cell3Class, cell4Class, cell5Class, cell6Class, cell7Class, cell8Class
        case gameOver
    }
}

public final class GameController: @unchecked Sendable {
    private let repository: GameRepositoryProtocol
    private let gameService: GameServiceProtocol
    private let domainToWebMapper: DomainToWebMapper
    private let webToDomainMapper: WebToDomainMapper
    
    public init(
        repository: GameRepositoryProtocol,
        gameService: GameServiceProtocol,
        domainToWebMapper: DomainToWebMapper,
        webToDomainMapper: WebToDomainMapper
    ) {
        self.repository = repository
        self.gameService = gameService
        self.domainToWebMapper = domainToWebMapper
        self.webToDomainMapper = webToDomainMapper
    }
    
    public func makeMove(req: Request) throws -> EventLoopFuture<CurrentGameDTO> {
        guard let gameIdString = req.parameters.get("id"),
              let gameId = UUID(uuidString: gameIdString) else {
            throw Abort(.badRequest, reason: "Invalid game ID")
        }
        
        let body = try req.content.decode(CurrentGameDTO.self)
        
        guard var game = webToDomainMapper.mapGame(body) else {
            throw Abort(.badRequest, reason: "Invalid game data")
        }
        
        guard let existingGame = repository.get(id: gameId) else {
            throw Abort(.notFound, reason: "Game not found")
        }
        
        let previousMoves = countMoves(on: existingGame.board)
        if !gameService.validateBoard(game.board, previousMoves: previousMoves) {
            throw Abort(.badRequest, reason: "Board validation failed")
        }
        
        game = CurrentGame(id: gameId, board: game.board, isPlayerTurn: false)
        repository.save(game: game)
        
        if let move = gameService.getNextMove(for: game) {
            var updatedBoard = game.board
            updatedBoard[move.row, move.col] = GameBoard.playerO
            game = CurrentGame(id: gameId, board: updatedBoard, isPlayerTurn: true)
            repository.save(game: game)
        }
        
        return req.eventLoop.makeSucceededFuture(domainToWebMapper.mapGame(game))
    }
    
    public func createGame(req: Request) throws -> EventLoopFuture<CurrentGameDTO> {
        let game = CurrentGame()
        repository.save(game: game)
        return req.eventLoop.makeSucceededFuture(domainToWebMapper.mapGame(game))
    }
    
    public func renderGame(req: Request) -> EventLoopFuture<View> {
        let game = CurrentGame()
        repository.save(game: game)
        return renderGameView(req: req, game: game)
    }
    
    public func createGameAndRender(req: Request) -> EventLoopFuture<View> {
        let game = CurrentGame()
        repository.save(game: game)
        return renderGameView(req: req, game: game)
    }
    
    public func makeMoveAndRender(req: Request) -> EventLoopFuture<View> {
        guard let gameIdString = req.parameters.get("id"),
              let gameId = UUID(uuidString: gameIdString) else {
            let newGame = CurrentGame()
            repository.save(game: newGame)
            return renderGameView(req: req, game: newGame)
        }
        
        let body = try? req.content.decode(CurrentGameDTO.self)
        
        guard var game = body.flatMap({ webToDomainMapper.mapGame($0) }) ?? repository.get(id: gameId) else {
            let newGame = CurrentGame()
            repository.save(game: newGame)
            return renderGameView(req: req, game: newGame)
        }
        
        if let existingGame = repository.get(id: gameId) {
            let previousMoves = countMoves(on: existingGame.board)
            if gameService.validateBoard(game.board, previousMoves: previousMoves) {
                game = CurrentGame(id: gameId, board: game.board, isPlayerTurn: false)
                repository.save(game: game)
                
                if let move = gameService.getNextMove(for: game) {
                    var updatedBoard = game.board
                    updatedBoard[move.row, move.col] = GameBoard.playerO
                    game = CurrentGame(id: gameId, board: updatedBoard, isPlayerTurn: true)
                    repository.save(game: game)
                }
            }
        }
        
        return renderGameView(req: req, game: game)
    }
    
    private func renderGameView(req: Request, game: CurrentGame) -> EventLoopFuture<View> {
        let context = GameViewContext(game: game, gameService: gameService)
        return req.view.render("index", context)
    }
    
    private func countMoves(on board: GameBoard) -> Int {
        var count = 0
        for row in 0..<GameBoard.size {
            for col in 0..<GameBoard.size {
                if board[row, col] != GameBoard.empty {
                    count += 1
                }
            }
        }
        return count
    }
}
