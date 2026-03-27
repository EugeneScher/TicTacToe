import Foundation
import Vapor

public struct GameBoardDTO: Content {
    public var cells: [[Int]]
    
    public init(cells: [[Int]]) {
        self.cells = cells
    }
}
