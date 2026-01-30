//
//  FindBidByReceiptOperationHandler.swift
//  
//
//  Created by Michael J. Huber Jr. on 9/27/22.
//

import AuctionHouse
import Foundation
import Trezoa

typealias FindBidByReceiptOperation = OperationResult<FindBidByReceiptInput, OperationError>

class FindBidByReceiptOperationHandler: OperationHandler {
    var trezoaplex: Trezoaplex

    typealias I = FindBidByReceiptInput
    typealias O = Bid

    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    func handle(operation: FindBidByReceiptOperation) -> OperationResult<Bid, OperationError> {
        operation.flatMap { input in
            OperationResult<Bidreceipt, Error>.init { callback in
                Bidreceipt.fromAccountAddress(connection: self.trezoaplex.connection.api, address: input.address) {
                    callback($0)
                }
            }
            .mapError { OperationError.findBidByReceiptError($0) }
            .flatMap { bidReceipt in
                OperationResult<Bid, OperationError>.init { callback in
                    let lazyBid = LazyBid(auctionHouse: input.auctionHouse, bidReceipt: bidReceipt, publicKey: input.address)
                    self.trezoaplex.auctionHouse.loadBid(lazyBid) {
                        callback($0)
                    }
                }
            }
        }
    }
}
