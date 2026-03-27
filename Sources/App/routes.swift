import Vapor
import Web
import DI

public func routes(_ app: Application) throws {
    let controller = ContainerProvider.shared.container.resolve(GameController.self)!
    
    app.get { req -> EventLoopFuture<View> in
        controller.createGameAndRender(req: req)
    }
    
    app.post("game") { req -> EventLoopFuture<CurrentGameDTO> in
        try controller.createGame(req: req)
    }
    
    app.post("game", ":id") { req -> EventLoopFuture<CurrentGameDTO> in
        try controller.makeMove(req: req)
    }
}
