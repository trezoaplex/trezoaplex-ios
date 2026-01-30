//
//  LoadListingOperationHandler.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/17/22.
//

import Foundation
import Trezoa

typealias LoadListingOperation = OperationResult<LazyListing, OperationError>

class LoadListingOperationHandler: OperationHandler {
    var trezoaplex: Trezoaplex

    typealias I = LazyListing
    typealias O = Listing

    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    func handle(operation: LoadListingOperation) -> OperationResult<Listing, OperationError> {
        operation.flatMap { lazyListing in
            OperationResult<Listing, OperationError>.init { callback in
                self.trezoaplex.nft.findByMetadata(lazyListing.metadata) { result in
                    switch result {
                    case .success(let nft):
                        callback(.success(Listing(listingReceipt: lazyListing, nft: nft)))
                    case .failure(let error):
                        callback(.failure(error))
                    }
                }
            }
        }
    }
}
