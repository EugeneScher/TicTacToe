import Foundation
import Domain

public final class GameServiceWithRepository: GameServiceProtocol {
    private let repository: GameRepositoryProtocol
    
    public init(repository: GameRepositoryProtocol) {
        self.repository = repository
    }
    
    public func getNextMove(for game: CurrentGame) -> (row: Int, col: Int)? {
        let gameService = GameService()
        return gameService.getNextMove(for: game)
    }
    
    public func validateBoard(_ board: GameBoard, previousMoves: Int) -> Bool {
        let gameService = GameService()
        return gameService.validateBoard(board, previousMoves: previousMoves)
    }
    
    public func checkGameResult(for board: GameBoard) -> GameResult {
        let gameService = GameService()
        return gameService.checkGameResult(for: board)
    }
}
