import Foundation

public enum GameResult {
    case playerXWins
    case playerOWins
    case draw
    case notFinished
    
    public var isGameOver: Bool {
        switch self {
        case .playerXWins, .playerOWins, .draw:
            return true
        case .notFinished:
            return false
        }
    }
}
