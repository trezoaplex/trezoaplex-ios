//
//  FindPurchaseByReceiptOperationHandler.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/18/22.
//

import AuctionHouse
import Foundation
import Trezoa

typealias FindPurchaseByReceiptOperation = OperationResult<FindPurchaseByReceiptInput, OperationError>

class FindPurchaseByReceiptOperationHandler: OperationHandler {
    var trezoaplex: Trezoaplex

    typealias I = FindPurchaseByReceiptInput
    typealias O = Purchase

    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    func handle(operation: FindPurchaseByReceiptOperation) -> OperationResult<Purchase, OperationError> {
        operation.flatMap { input in
            OperationResult<Purchasereceipt, Error>.init { callback in
                Purchasereceipt.fromAccountAddress(connection: self.trezoaplex.connection.api, address: input.address) {
                    callback($0)
                }
            }
            .mapError { OperationError.findPurchaseByReceiptError($0) }
            .flatMap { purchaseReceipt in
                OperationResult<Purchase, OperationError>.init { callback in
                    let lazyPurchase = LazyPurchase(
                        auctionHouse: input.auctionHouse,
                        purchaseReceipt: purchaseReceipt,
                        publicKey: input.address
                    )
                    self.trezoaplex.auctionHouse.loadPurchase(lazyPurchase) {
                        callback($0)
                    }
                }
            }
        }
    }
}
