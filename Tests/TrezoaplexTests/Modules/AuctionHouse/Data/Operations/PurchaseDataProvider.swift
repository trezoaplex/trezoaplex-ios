//
//  PurchaseDataProvider.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/27/22.
//

import AuctionHouse
import Foundation
import Trezoa

@testable import Trezoaplex

struct PurchaseDataProvider {
    static func executeSale(_ trezoaplex: Trezoaplex, bid: Bid, listing: Listing, auctionHouse: AuctionhouseArgs) -> Purchase? {
        var result: Result<Purchase, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = ExecuteSaleOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: ExecuteSaleOperation.pure(.success(
                ExecuteSaleInput(bid: bid, listing: listing, auctionHouse: auctionHouse)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func findPurchaseByReceipt(_ trezoaplex: Trezoaplex, address: PublicKey, auctionHouse: AuctionhouseArgs) -> Purchase? {
        var result: Result<Purchase, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = FindPurchaseByReceiptOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: FindPurchaseByReceiptOperation.pure(.success(
                FindPurchaseByReceiptInput(address: address, auctionHouse: auctionHouse)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func loadPurchase(_ trezoaplex: Trezoaplex, purchase: LazyPurchase) -> Purchase? {
        var result: Result<Purchase, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = LoadPurchaseOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: LoadPurchaseOperation.pure(.success(purchase))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }
}
