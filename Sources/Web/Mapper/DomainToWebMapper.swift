import Foundation
import Domain

public final class DomainToWebMapper {
    
    public init() {}
    
    public func mapBoard(_ board: GameBoard) -> GameBoardDTO {
        return GameBoardDTO(cells: board.cells)
    }
    
    public func mapGame(_ game: CurrentGame) -> CurrentGameDTO {
        return CurrentGameDTO(
            id: game.id.uuidString,
            board: mapBoard(game.board),
            isPlayerTurn: game.isPlayerTurn
        )
    }
}
