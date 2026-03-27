import Foundation
import Domain

public final class WebToDomainMapper {
    
    public init() {}
    
    public func mapBoard(_ dto: GameBoardDTO) -> GameBoard {
        return GameBoard(cells: dto.cells)
    }
    
    public func mapGame(_ dto: CurrentGameDTO) -> CurrentGame? {
        guard let uuid = UUID(uuidString: dto.id) else { return nil }
        return CurrentGame(
            id: uuid,
            board: mapBoard(dto.board),
            isPlayerTurn: dto.isPlayerTurn
        )
    }
}
