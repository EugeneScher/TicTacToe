import Foundation
import Domain

public final class GameStorage {
    private var games: [UUID: CurrentGame] = [:]
    private let lock = NSLock()
    
    public init() {}
    
    public func save(game: CurrentGame) {
        lock.lock()
        defer { lock.unlock() }
        games[game.id] = game
    }
    
    public func get(id: UUID) -> CurrentGame? {
        lock.lock()
        defer { lock.unlock() }
        return games[id]
    }
}
