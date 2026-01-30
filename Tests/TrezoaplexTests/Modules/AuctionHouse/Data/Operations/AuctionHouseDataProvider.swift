//
//  AuctionHouseDataProvider.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/27/22.
//

import AuctionHouse
import Foundation

@testable import Trezoaplex

struct AuctionHouseDataProvider {
    static func createAuctionHouse(_ trezoaplex: Trezoaplex) -> Auctionhouse? {
        guard let auctionHouse = create(trezoaplex) else { return nil }

        TestDataProvider.airDropFunds(trezoaplex, account: auctionHouse.auctionHouseFeeAccount)

        return auctionHouse
    }

    private static func create(_ trezoaplex: Trezoaplex) -> Auctionhouse? {
        var result: Result<Auctionhouse, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = CreateAuctionHouseOperationHandler(trezoaplex: trezoaplex)
            operation.handle(
                operation: CreateAuctionHouseOperation.pure(.success(
                    CreateAuctionHouseInput(sellerFeeBasisPoints: 200, auctioneerAuthority: nil)
                ))
            ).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }
}
