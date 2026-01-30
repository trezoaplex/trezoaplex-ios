//
//  LoadBidOperationHandler.swift
//  
//
//  Created by Michael J. Huber Jr. on 9/27/22.
//

import Foundation
import Trezoa

typealias LoadBidOperation = OperationResult<LazyBid, OperationError>

class LoadBidOperationHandler: OperationHandler {
    var trezoaplex: Trezoaplex

    typealias I = LazyBid
    typealias O = Bid

    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    func handle(operation: LoadBidOperation) -> OperationResult<Bid, OperationError> {
        operation.flatMap { lazyBid in
            OperationResult<Bid, OperationError>.init { callback in
                if let tokenAddress = lazyBid.tokenAddress {
                    self.trezoaplex.nft.findByToken(address: tokenAddress) { result in
                        switch result {
                        case .success(let nft):
                            callback(.success(Bid(bidReceipt: lazyBid, nft: nft)))
                        case .failure(let error):
                            callback(.failure(error))
                        }
                    }
                } else {
                    self.trezoaplex.nft.findByMetadata(lazyBid.metadata) { result in
                        switch result {
                        case .success(let nft):
                            callback(.success(Bid(bidReceipt: lazyBid, nft: nft)))
                        case .failure(let error):
                            callback(.failure(error))
                        }
                    }
                }
            }
        }
    }
}
