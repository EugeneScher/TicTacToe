import Foundation

public struct CurrentGame: Equatable {
    public let id: UUID
    public var board: GameBoard
    public var isPlayerTurn: Bool
    
    public init(id: UUID = UUID(), board: GameBoard = GameBoard(), isPlayerTurn: Bool = true) {
        self.id = id
        self.board = board
        self.isPlayerTurn = isPlayerTurn
    }
}
