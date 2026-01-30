//
//  AuctionHouseClient.swift
//  
//
//  Created by Michael J. Huber Jr. on 9/14/22.
//

import AuctionHouse
import Foundation
import Trezoa

public class AuctionHouseClient {
    let trezoaplex: Trezoaplex

    public init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    // MARK: - Auction House

    public func create(
        sellerFeeBasisPoints: UInt16,
        requiresSignOff: Bool = false,
        canChangeSalePrice: Bool = false,
        auctioneerScopes: [AuthorityScope] = [],
        treasuryMint: PublicKey = Auctionhouse.treasuryMintDefault,
        payer: Account? = nil,
        authority: Account? = nil,
        feeWithdrawalDestination: Account? = nil,
        treasuryWithdrawalDestinationOwner: PublicKey? = nil,
        auctioneerAuthority: PublicKey? = nil,
        onComplete: @escaping (Result<Auctionhouse, OperationError>) -> Void
    ) {
        let operation = CreateAuctionHouseOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: CreateAuctionHouseOperation.pure(.success(
            CreateAuctionHouseInput(
                sellerFeeBasisPoints: sellerFeeBasisPoints,
                requiresSignOff: requiresSignOff,
                canChangeSalePrice: canChangeSalePrice,
                auctioneerScopes: auctioneerScopes,
                treasuryMint: treasuryMint,
                payer: payer,
                authority: authority,
                feeWithdrawalDestination: feeWithdrawalDestination,
                treasuryWithdrawalDestinationOwner: treasuryWithdrawalDestinationOwner,
                auctioneerAuthority: auctioneerAuthority
            )
        ))).run { onComplete($0) }
    }

    public func findByAddress(_ address: PublicKey, onComplete: @escaping (Result<Auctionhouse, OperationError>) -> Void) {
        let operation = FindAuctionHouseByAddressOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindAuctionHouseByAddressOperation.pure(.success(address))).run { onComplete($0) }
    }

    public func findByCreatorAndMint(
        _ creator: PublicKey,
        and treasuryMint: PublicKey,
        onComplete: @escaping (Result<Auctionhouse, OperationError>) -> Void
    ) {
        let operation = FindAuctionHouseByCreatorAndMintOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindAuctionHouseByCreatorAndMintOperation.pure(.success(
            FindAuctionHouseByCreatorAndMintInput(creator: creator, treasuryMint: treasuryMint)
        ))).run { onComplete($0) }
    }

    // MARK: - Bid

    public func bid(
        auctionHouse: AuctionhouseArgs,
        buyer: Account? = nil,
        authority: Account? = nil,
        auctioneerAuthority: Account? = nil,
        mintAccount: PublicKey,
        seller: PublicKey? = nil,
        tokenAccountAddress: PublicKey? = nil,
        price: UInt64? = 0,
        tokens: UInt64? = 1,
        printReceipt: Bool = true,
        bookkeeper: Account? = nil,
        onComplete: @escaping (Result<Bid, OperationError>) -> Void
    ) {
        let operation = CreateBidOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: CreateBidOperation.pure(.success(
            CreateBidInput(
                auctionHouse: auctionHouse,
                buyer: buyer,
                authority: authority,
                auctioneerAuthority: auctioneerAuthority,
                mintAccount: mintAccount,
                seller: seller,
                tokenAccountAddress: tokenAccountAddress,
                price: price,
                tokens: tokens,
                printReceipt: printReceipt,
                bookkeeper: bookkeeper
            )
        ))).run { onComplete($0) }
    }

    public func findBidByReceipt(
        _ address: PublicKey,
        auctionHouse: AuctionhouseArgs,
        onComplete: @escaping (Result<Bid, OperationError>) -> Void
    ) {
        let operation = FindBidByReceiptOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindBidByReceiptOperation.pure(.success(
            FindBidByReceiptInput(
                address: address,
                auctionHouse: auctionHouse
            )
        ))).run { onComplete($0) }
    }

    public func findBidByTradeState(
        _ address: PublicKey,
        auctionHouse: AuctionhouseArgs,
        onComplete: @escaping (Result<Bid, OperationError>) -> Void
    ) {
        let operation = FindBidByTradeStateOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindBidByTradeStateOperation.pure(.success(
            FindBidByTradeStateInput(address: address, auctionHouse: auctionHouse)
        ))).run { onComplete($0) }
    }

    public func findBidsBy(
        type: BidPublicKeyType,
        auctionHouse: AuctionhouseArgs,
        onComplete: @escaping (Result<[Bidreceipt], OperationError>) -> Void
    ) {
        let operation = FindBidsByPublicKeyFieldOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindBidsByPublicKeyFieldOperation.pure(.success(
            FindBidsByPublicKeyFieldInput(
                type: type,
                auctionHouse: auctionHouse
            )
        ))).run { onComplete($0) }
    }

    public func loadBid(_ bid: LazyBid, onComplete: @escaping (Result<Bid, OperationError>) -> Void) {
        let operation = LoadBidOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: LoadBidOperation.pure(.success(bid))).run { onComplete($0) }
    }

    public func cancelBid(
        auctioneerAuthority: Account? = nil,
        auctionHouse: AuctionhouseArgs,
        bid: Bid,
        onComplete: @escaping (Result<SignatureStatus, OperationError>) -> Void
    ) {
        let operation = CancelBidOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: CancelBidOperation.pure(.success(
            CancelBidInput(
                auctioneerAuthority: auctioneerAuthority,
                auctionHouse: auctionHouse,
                bid: bid
            )
        ))).run { onComplete($0) }
    }

    // MARK: - Listing

    public func list(
        auctionHouse: AuctionhouseArgs,
        seller: Account? = nil,
        authority: Account? = nil,
        auctioneerAuthority: Account? = nil,
        mintAccount: PublicKey,
        tokenAccount: PublicKey? = nil,
        price: UInt64,
        tokens: UInt64 = 1,
        printReceipt: Bool = true,
        bookkeeper: Account? = nil,
        onComplete: @escaping (Result<Listing, OperationError>) -> Void
    ) {
        let operation = CreateListingOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: CreateListingOperation.pure(.success(
            CreateListingInput(
                auctionHouse: auctionHouse,
                seller: seller,
                authority: authority,
                auctioneerAuthority: auctioneerAuthority,
                mintAccount: mintAccount,
                tokenAccount: tokenAccount,
                price: price,
                tokens: tokens,
                printReceipt: printReceipt,
                bookkeeper: bookkeeper
            )
        ))).run { onComplete($0) }
    }

    public func findListingByReceipt(
        _ address: PublicKey,
        auctionHouse: AuctionhouseArgs,
        onComplete: @escaping (Result<Listing, OperationError>) -> Void
    ) {
        let operation = FindListingByReceiptOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindListingByReceiptOperation.pure(.success(
            FindListingByReceiptInput(
                address: address,
                auctionHouse: auctionHouse
            )
        ))).run { onComplete($0) }
    }

    public func loadListing(_ listing: LazyListing, onComplete: @escaping (Result<Listing, OperationError>) -> Void) {
        let operation = LoadListingOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: LoadListingOperation.pure(.success(listing))).run { onComplete($0) }
    }

    public func cancelListing(
        auctioneerAuthority: Account? = nil,
        auctionHouse: Auctionhouse,
        listing: Listing,
        onComplete: @escaping (Result<SignatureStatus, OperationError>) -> Void
    ) {
        let operation = CancelListingOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: CancelListingOperation.pure(.success(
            CancelListingInput(
                auctioneerAuthority: auctioneerAuthority,
                auctionHouse: auctionHouse,
                listing: listing
            )
        ))).run { onComplete($0) }
    }

    // MARK: - Sale

    public func executeSale(
        bid: Bid,
        listing: Listing,
        auctionHouse: AuctionhouseArgs,
        auctioneerAuthority: Account? = nil,
        bookkeeper: Account? = nil,
        printReceipt: Bool = true,
        onComplete: @escaping (Result<Purchase, OperationError>) -> Void
    ) {
        let operation = ExecuteSaleOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: ExecuteSaleOperation.pure(.success(
            ExecuteSaleInput(
                bid: bid,
                listing: listing,
                auctionHouse: auctionHouse,
                auctioneerAuthority: auctioneerAuthority,
                bookkeeper: bookkeeper,
                printReceipt: printReceipt
            )
        ))).run { onComplete($0) }
    }

    public func findPurchaseByReceipt(
        _ address: PublicKey,
        auctionHouse: AuctionhouseArgs,
        onComplete: @escaping (Result<Purchase, OperationError>) -> Void
    ) {
        let operation = FindPurchaseByReceiptOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindPurchaseByReceiptOperation.pure(.success(
            FindPurchaseByReceiptInput(
                address: address,
                auctionHouse: auctionHouse
            )
        ))).run { onComplete($0) }
    }

    public func loadPurchase(_ purchase: LazyPurchase, onComplete: @escaping (Result<Purchase, OperationError>) -> Void) {
        let operation = LoadPurchaseOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: LoadPurchaseOperation.pure(.success(purchase))).run { onComplete($0) }
    }
}
