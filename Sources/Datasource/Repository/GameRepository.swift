import Foundation
import Domain

public final class GameRepository: GameRepositoryProtocol {
    private let storage: GameStorage
    private let toDatasourceMapper: DomainToDatasourceMapper
    private let toDomainMapper: DatasourceToDomainMapper
    
    public init(
        storage: GameStorage,
        toDatasourceMapper: DomainToDatasourceMapper,
        toDomainMapper: DatasourceToDomainMapper
    ) {
        self.storage = storage
        self.toDatasourceMapper = toDatasourceMapper
        self.toDomainMapper = toDomainMapper
    }
    
    public func save(game: CurrentGame) {
        storage.save(game: game)
    }
    
    public func get(id: UUID) -> CurrentGame? {
        return storage.get(id: id)
    }
}
