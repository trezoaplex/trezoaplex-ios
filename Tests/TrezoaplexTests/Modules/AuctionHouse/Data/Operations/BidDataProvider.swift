//
//  BidDataProvider.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/27/22.
//

import AuctionHouse
import Foundation
import Trezoa

@testable import Trezoaplex

struct BidDataProvider {
    @discardableResult
    static func createBid(
        _ trezoaplex: Trezoaplex,
        auctionHouse: AuctionhouseArgs,
        mintAccount: PublicKey,
        buyer: Account? = nil,
        seller: Account? = nil,
        price: UInt64 = 650
    ) -> Bid? {
        var result: Result<Bid, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = CreateBidOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: CreateBidOperation.pure(.success(
                CreateBidInput(
                    auctionHouse: auctionHouse,
                    buyer: buyer,
                    mintAccount: mintAccount,
                    seller: seller?.publicKey,
                    price: price
                )
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func findBidByReceipt(_ trezoaplex: Trezoaplex, address: PublicKey, auctionHouse: AuctionhouseArgs) -> Bid? {
        var result: Result<Bid, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = FindBidByReceiptOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: FindBidByReceiptOperation.pure(.success(
                FindBidByReceiptInput(address: address, auctionHouse: auctionHouse)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func findBidByTradeState(_ trezoaplex: Trezoaplex, address: PublicKey, auctionHouse: AuctionhouseArgs) -> Bid? {
        var result: Result<Bid, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = FindBidByTradeStateOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: FindBidByTradeStateOperation.pure(.success(
                FindBidByTradeStateInput(address: address, auctionHouse: auctionHouse)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func findBidsBy(_ trezoaplex: Trezoaplex, type: BidPublicKeyType, auctionHouse: AuctionhouseArgs) -> [Bidreceipt] {
        var result: Result<[Bidreceipt], OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = FindBidsByPublicKeyFieldOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: FindBidsByPublicKeyFieldOperation.pure(.success(
                FindBidsByPublicKeyFieldInput(type: type, auctionHouse: auctionHouse)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return (try? result?.get()) ?? []
    }

    static func loadBid(_ trezoaplex: Trezoaplex, bid: LazyBid) -> Bid? {
        var result: Result<Bid, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = LoadBidOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: LoadBidOperation.pure(.success(bid))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func cancelBid(_ trezoaplex: Trezoaplex, auctionHouse: AuctionhouseArgs, bid: Bid) -> SignatureStatus? {
        var result: Result<SignatureStatus, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = CancelBidOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: CancelBidOperation.pure(.success(
                CancelBidInput(auctioneerAuthority: nil, auctionHouse: auctionHouse, bid: bid)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }
}
