//
//  FindNftsByCreatorOnChainOperationHandlerTests.swift
//
//
//  Created by Arturo Jamaica on 4/13/22.
//

import Foundation
import XCTest
import Trezoa
@testable import Trezoaplex

final class FindNftsByCreatorOnChainOperationHandlerTests: XCTestCase {
    var trezoaplex: Trezoaplex!
    
    override func setUpWithError() throws {
        let trezoaConnection = TrezoaConnectionDriver(endpoint: .mainnetBetaTrezoa)
        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
        let storageDriver = MemoryStorageDriver()
        trezoaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
    }
    
    func testFindNftsByCreatorOperation(){
        var result: Result<[NFT?], OperationError>?
        let lock = RunLoopSimpleLock()
        lock.dispatch { [weak self] in
            let operation = FindNftsByCreatorOnChainOperationHandler(trezoaplex: self!.trezoaplex)
            operation.handle(operation: FindNftsByCreatorOperation.pure(.success(
                FindNftsByCreatorInput(
                    creator: PublicKey(string: "9vwYtcJsH1MskNaixcjgNBnvBDkTBhyg25umod1rgMQL")!,
                    position: 1
                ))))
            .run {
                result = $0
                lock.stop()
            }
        }
        lock.run()
    }
}
