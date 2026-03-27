import Foundation
import Vapor

public struct CurrentGameDTO: Content {
    public let id: String
    public var board: GameBoardDTO
    public var isPlayerTurn: Bool
    
    public init(id: String, board: GameBoardDTO, isPlayerTurn: Bool) {
        self.id = id
        self.board = board
        self.isPlayerTurn = isPlayerTurn
    }
}
