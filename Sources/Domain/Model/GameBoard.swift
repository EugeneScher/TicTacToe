import Foundation

public struct GameBoard: Equatable {
    public static let size = 3
    public static let empty = 0
    public static let playerX = 1
    public static let playerO = 2
    
    public private(set) var cells: [[Int]]
    
    public init(cells: [[Int]]? = nil) {
        self.cells = cells ?? Array(repeating: Array(repeating: GameBoard.empty, count: GameBoard.size), count: GameBoard.size)
    }
    
    public subscript(row: Int, col: Int) -> Int {
        get { cells[row][col] }
        set { cells[row][col] = newValue }
    }
    
    public func isFull() -> Bool {
        for row in 0..<GameBoard.size {
            for col in 0..<GameBoard.size {
                if cells[row][col] == GameBoard.empty {
                    return false
                }
            }
        }
        return true
    }
    
    public func getEmptyCells() -> [(Int, Int)] {
        var emptyCells: [(Int, Int)] = []
        for row in 0..<GameBoard.size {
            for col in 0..<GameBoard.size {
                if cells[row][col] == GameBoard.empty {
                    emptyCells.append((row, col))
                }
            }
        }
        return emptyCells
    }
    
    public func copy() -> GameBoard {
        return GameBoard(cells: cells)
    }
}
