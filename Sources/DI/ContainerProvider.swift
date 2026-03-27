import Foundation
import Swinject
import Domain
import Datasource
import Web

public final class ContainerProvider {
    public nonisolated(unsafe) static let shared = ContainerProvider()
    
    public let container: Container
    
    private init() {
        container = Container()
        registerDependencies()
    }
    
    private func registerDependencies() {
        container.register(GameStorage.self) { _ in
            GameStorage()
        }.inObjectScope(.container)
        
        container.register(DomainToDatasourceMapper.self) { _ in
            DomainToDatasourceMapper()
        }
        
        container.register(DatasourceToDomainMapper.self) { _ in
            DatasourceToDomainMapper()
        }
        
        container.register(GameRepository.self) { r in
            GameRepository(
                storage: r.resolve(GameStorage.self)!,
                toDatasourceMapper: r.resolve(DomainToDatasourceMapper.self)!,
                toDomainMapper: r.resolve(DatasourceToDomainMapper.self)!
            )
        }
        
        container.register(GameServiceWithRepository.self) { r in
            GameServiceWithRepository(
                repository: r.resolve(GameRepository.self)!
            )
        }
        
        container.register(DomainToWebMapper.self) { _ in
            DomainToWebMapper()
        }
        
        container.register(WebToDomainMapper.self) { _ in
            WebToDomainMapper()
        }
        
        container.register(GameController.self) { r in
            GameController(
                repository: r.resolve(GameRepository.self)!,
                gameService: r.resolve(GameServiceWithRepository.self)!,
                domainToWebMapper: r.resolve(DomainToWebMapper.self)!,
                webToDomainMapper: r.resolve(WebToDomainMapper.self)!
            )
        }
    }
}
