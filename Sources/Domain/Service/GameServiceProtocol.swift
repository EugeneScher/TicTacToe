import Foundation

public protocol GameServiceProtocol {
    func getNextMove(for game: CurrentGame) -> (row: Int, col: Int)?
    
    func validateBoard(_ board: GameBoard, previousMoves: Int) -> Bool
    
    func checkGameResult(for board: GameBoard) -> GameResult
}
