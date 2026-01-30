//
//  FindNftsByCandyMachineOnChainOperationHandlerTests.swift
//  
//
//  Created by Arturo Jamaica on 4/21/22.
//

import Foundation
import XCTest
import Trezoa
@testable import Trezoaplex

final class FindNftsByCandyMachineOnChainOperationHandlerTest: XCTestCase {
    var trezoaplex: Trezoaplex!
    
    override func setUpWithError() throws {
        let trezoaConnection = TrezoaConnectionDriver(endpoint: .mainnetBetaTrezoa)
        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
        let storageDriver = MemoryStorageDriver()
        trezoaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
    }
    
    func testFindNftsByCandyMachineOperation(){
        var result: Result<[NFT?], OperationError>?
        let lock = RunLoopSimpleLock()
        lock.dispatch { [weak self] in
            let operation = FindNftsByCandyMachineOnChainOperationHandler(trezoaplex: self!.trezoaplex)
            operation.handle(operation: FindNftsByCandyMachineOperation.pure(.success(
                FindNftsByCandyMachineInput(
                    candyMachine: PublicKey(string: "cndy3Z4yapfJBmL3ShUp5exZKqR3z33thTzeNMm2gRZ")!,
                    version: 1
                )))
            ).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()
    }
}
