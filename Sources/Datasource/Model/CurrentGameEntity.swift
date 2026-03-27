import Foundation

public struct CurrentGameEntity: Codable {
    public let id: String
    public var board: GameBoardEntity
    public var isPlayerTurn: Bool
    
    public init(id: String, board: GameBoardEntity, isPlayerTurn: Bool) {
        self.id = id
        self.board = board
        self.isPlayerTurn = isPlayerTurn
    }
}
