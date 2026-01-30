//
//  ListingDataProvider.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/27/22.
//

import AuctionHouse
import Foundation
import Trezoa

@testable import Trezoaplex

struct ListingDataProvider {
    static func createListing(_ trezoaplex: Trezoaplex, auctionHouse: AuctionhouseArgs, mintAccount: PublicKey) -> Listing? {
        var result: Result<Listing, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = CreateListingOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: CreateListingOperation.pure(.success(
                CreateListingInput(auctionHouse: auctionHouse, mintAccount: mintAccount, price: 650)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func findListingByReceipt(_ trezoaplex: Trezoaplex, address: PublicKey, auctionHouse: AuctionhouseArgs) -> Listing? {
        var result: Result<Listing, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = FindListingByReceiptOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: FindListingByReceiptOperation.pure(.success(
                FindListingByReceiptInput(address: address, auctionHouse: auctionHouse)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func loadListing(_ trezoaplex: Trezoaplex, listing: LazyListing) -> Listing? {
        var result: Result<Listing, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = LoadListingOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: LoadListingOperation.pure(.success(listing))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }

    static func cancelListing(_ trezoaplex: Trezoaplex, auctionHouse: AuctionhouseArgs, listing: Listing) -> SignatureStatus? {
        var result: Result<SignatureStatus, OperationError>?

        let lock = RunLoopSimpleLock()
        lock.dispatch {
            let operation = CancelListingOperationHandler(trezoaplex: trezoaplex)
            operation.handle(operation: CancelListingOperation.pure(.success(
                CancelListingInput(auctionHouse: auctionHouse, listing: listing)
            ))).run {
                result = $0
                lock.stop()
            }
        }
        lock.run()

        return try? result?.get()
    }
}
