import Foundation

public final class GameService: GameServiceProtocol {
    
    public init() {}
    
    public func getNextMove(for game: CurrentGame) -> (row: Int, col: Int)? {
        let emptyCells = game.board.getEmptyCells()
        guard !emptyCells.isEmpty else { return nil }
        
        var bestScore = Int.min
        var bestMove: (row: Int, col: Int)?
        
        for (row, col) in emptyCells {
            var boardCopy = game.board.copy()
            boardCopy[row, col] = GameBoard.playerO
            
            let score = minimax(board: boardCopy, depth: 0, isMaximizing: false)
            
            if score > bestScore {
                bestScore = score
                bestMove = (row, col)
            }
        }
        
        return bestMove
    }
    
    public func validateBoard(_ board: GameBoard, previousMoves: Int) -> Bool {
        var moveCount = 0
        for row in 0..<GameBoard.size {
            for col in 0..<GameBoard.size {
                if board[row, col] != GameBoard.empty {
                    moveCount += 1
                }
            }
        }
        return moveCount == previousMoves + 1
    }
    
    public func checkGameResult(for board: GameBoard) -> GameResult {
        if let winner = checkWinner(board: board) {
            return winner == GameBoard.playerX ? .playerXWins : .playerOWins
        }
        
        if board.isFull() {
            return .draw
        }
        
        return .notFinished
    }
    
    private func minimax(board: GameBoard, depth: Int, isMaximizing: Bool) -> Int {
        if let winner = checkWinner(board: board) {
            return winner == GameBoard.playerO ? 10 - depth : depth - 10
        }
        
        if board.isFull() {
            return 0
        }
        
        let emptyCells = board.getEmptyCells()
        
        if isMaximizing {
            var bestScore = Int.min
            for (row, col) in emptyCells {
                var boardCopy = board.copy()
                boardCopy[row, col] = GameBoard.playerO
                let score = minimax(board: boardCopy, depth: depth + 1, isMaximizing: false)
                bestScore = max(score, bestScore)
            }
            return bestScore
        } else {
            var bestScore = Int.max
            for (row, col) in emptyCells {
                var boardCopy = board.copy()
                boardCopy[row, col] = GameBoard.playerX
                let score = minimax(board: boardCopy, depth: depth + 1, isMaximizing: true)
                bestScore = min(score, bestScore)
            }
            return bestScore
        }
    }
    
    private func checkWinner(board: GameBoard) -> Int? {
        for i in 0..<GameBoard.size {
            if board[i, 0] != GameBoard.empty &&
               board[i, 0] == board[i, 1] && board[i, 1] == board[i, 2] {
                return board[i, 0]
            }
            
            if board[0, i] != GameBoard.empty &&
               board[0, i] == board[1, i] && board[1, i] == board[2, i] {
                return board[0, i]
            }
        }
        
        if board[0, 0] != GameBoard.empty &&
           board[0, 0] == board[1, 1] && board[1, 1] == board[2, 2] {
            return board[0, 0]
        }
        
        if board[0, 2] != GameBoard.empty &&
           board[0, 2] == board[1, 1] && board[1, 1] == board[2, 0] {
            return board[0, 2]
        }
        
        return nil
    }
}
