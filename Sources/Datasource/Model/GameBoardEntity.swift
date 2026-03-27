import Foundation

public struct GameBoardEntity: Codable {
    public var cells: [[Int]]
    
    public init(cells: [[Int]]) {
        self.cells = cells
    }
}
