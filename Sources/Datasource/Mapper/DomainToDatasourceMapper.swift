import Foundation
import Domain

public final class DomainToDatasourceMapper {
    
    public init() {}
    
    public func mapBoard(_ board: GameBoard) -> GameBoardEntity {
        return GameBoardEntity(cells: board.cells)
    }
    
    public func mapGame(_ game: CurrentGame) -> CurrentGameEntity {
        return CurrentGameEntity(
            id: game.id.uuidString,
            board: mapBoard(game.board),
            isPlayerTurn: game.isPlayerTurn
        )
    }
}
