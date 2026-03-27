import Foundation
import Domain

public final class DatasourceToDomainMapper {
    
    public init() {}
    
    public func mapBoard(_ entity: GameBoardEntity) -> GameBoard {
        return GameBoard(cells: entity.cells)
    }
    
    public func mapGame(_ entity: CurrentGameEntity) -> CurrentGame? {
        guard let uuid = UUID(uuidString: entity.id) else { return nil }
        return CurrentGame(
            id: uuid,
            board: mapBoard(entity.board),
            isPlayerTurn: entity.isPlayerTurn
        )
    }
}
