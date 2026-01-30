//
//  FindNftsByMintListOnChainOperationHandler.swift
//  
//
//  Created by Arturo Jamaica on 4/18/22.
//

import Foundation
import XCTest
import Trezoa
@testable import Trezoaplex

class FindNftsByMintListOnChainOperationHandlerTests: XCTestCase {
    var trezoaplex: Trezoaplex!
    
    override func setUpWithError() throws {
        let trezoaConnection = TrezoaConnectionDriver(endpoint: .mainnetBetaTrezoa)
        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
        let storageDriver = MemoryStorageDriver()
        trezoaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
    }
    
    func testFindNftByMintListOnChainOperation(){
        var result: Result<[NFT?], OperationError>?
        let lock = RunLoopSimpleLock()
        
        lock.dispatch { [weak self] in
            let operation = FindNftsByMintListOnChainOperationHandler(trezoaplex: self!.trezoaplex)
            operation.handle(operation: FindNftsByMintListOperation.pure(.success(
                [PublicKey(string: "HG2gLyDxmYGUfNWnvf81bJQj38twnF2aQivpkxficJbn")!,
                 PublicKey(string: "B3n4QMZWCfsTZxC6bgJh9YGWFjESmExSYp8NGfJ8DQvF")!]
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()
        
        let nft = try! result?.get().first!
        XCTAssertNotNil(nft)
        XCTAssertEqual(nft!.metadataAccount.data.name, "Aurorian #628")
        XCTAssertEqual(nft!.metadataAccount.mint.base58EncodedString, "HG2gLyDxmYGUfNWnvf81bJQj38twnF2aQivpkxficJbn")
        
        let nft2 = try! result?.get()[1]
        XCTAssertNotNil(nft2)
        XCTAssertEqual(nft2!.metadataAccount.data.name, "Degen Ape #2031")
        XCTAssertEqual(nft2!.metadataAccount.mint.base58EncodedString, "B3n4QMZWCfsTZxC6bgJh9YGWFjESmExSYp8NGfJ8DQvF")
    }
}
