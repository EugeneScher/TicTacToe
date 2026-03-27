import Foundation
import Domain

public protocol GameRepositoryProtocol {
    func save(game: CurrentGame)
    func get(id: UUID) -> CurrentGame?
}
