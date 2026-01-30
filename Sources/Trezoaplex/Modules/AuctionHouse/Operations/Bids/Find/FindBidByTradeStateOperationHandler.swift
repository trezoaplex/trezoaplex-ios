//
//  FindBidByTradeStateOperationHandler.swift
//  
//
//  Created by Michael J. Huber Jr. on 9/29/22.
//

import AuctionHouse
import Foundation
import Trezoa

typealias FindBidByTradeStateOperation = OperationResult<FindBidByTradeStateInput, OperationError>

class FindBidByTradeStateOperationHandler: OperationHandler {
    var trezoaplex: Trezoaplex

    typealias I = FindBidByTradeStateInput
    typealias O = Bid

    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    func handle(operation: FindBidByTradeStateOperation) -> OperationResult<Bid, OperationError> {
        operation.flatMap { input in
            OperationResult.pure(Bidreceipt.pda(tradeStateAddress: input.address)).flatMap { receiptAddress in
                OperationResult<Bid, Error>.init { callback in
                    self.trezoaplex.auctionHouse.findBidByReceipt(
                        receiptAddress.publicKey,
                        auctionHouse: input.auctionHouse
                    ) { result in
                        callback(result.mapError { $0 })
                    }
                }
            }.mapError { OperationError.findBidByTradeStateError($0) }
        }
    }
}
