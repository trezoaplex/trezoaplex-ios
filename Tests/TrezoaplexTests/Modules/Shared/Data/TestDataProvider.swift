//
//  TestDataProvider.swift.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/24/22.
//

import Foundation
import Trezoa

@testable import Trezoaplex

struct TestDataProvider {
    static func createTrezoaplex() -> Trezoaplex {
        let account = HotAccount()!
        let url = URL(string: "http://127.0.0.1:8899")!
        let connection = TrezoaConnectionDriver(endpoint: .init(url: url, urlWebSocket: url, network: .testnet))
        let identityDriver = KeypairIdentityDriver(trezoaRPC: connection.api, account: account)
        let storageDriver = MemoryStorageDriver()

        let trezoaplex = Trezoaplex(connection: connection, identityDriver: identityDriver, storageDriver: storageDriver)
        airDropFunds(trezoaplex)

        return trezoaplex
    }

    static func createNft(_ trezoaplex: Trezoaplex, mintAccount: AccountState) -> NFT? {
        let input = CreateNftInput(
            mintAccountState: mintAccount,
            account: trezoaplex.identity(),
            name: "Lil Foxy2009",
            symbol: "LF",
            uri: "https://bafybeig7fvs66jwfszmddy5ojxyjvitgs7sfoxlk3lz3qhclqmvqtfbi4y.ipfs.nftstorage.link/2009.json",
            sellerFeeBasisPoints: 660,
            hasCreators: false,
            addressCount: 0,
            creators: [],
            isMutable: true
        )

        var result: Result<NFT, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = CreateNftOnChainOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: CreateNftOperation.pure(.success(input))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func findNft(_ trezoaplex: Trezoaplex, mint: PublicKey) -> NFT? {
        var result: Result<NFT, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = FindNftByMintOnChainOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: FindNftByMintOperation.pure(.success(mint))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    @discardableResult
    static func airDropFunds(_ trezoaplex: Trezoaplex, account publicKey: PublicKey? = nil) -> String? {
        let account = publicKey ?? trezoaplex.identity().publicKey
        
        var result: Result<String, Error>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            trezoaplex.connection.api.requestAirdrop(
                account: account.base58EncodedString,
                lamports: 1_000_000_000_000
            ) {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }
}
