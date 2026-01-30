//
//  FindNftsByOwnerOnChainOperationHandler.swift
//  
//
//  Created by Arturo Jamaica on 4/21/22.
//

import Foundation
import Trezoa

typealias FindNftsByOwnerOperation = OperationResult<PublicKey, OperationError>

class FindNftsByOwnerOnChainOperationHandler: OperationHandler {
    typealias I = PublicKey
    typealias O = [NFT?]
    private var tokenGpaBuilder: TokenGpaBuilder?

    var trezoaplex: Trezoaplex
    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    func handle(operation: FindNftsByOwnerOperation) -> OperationResult<[NFT?], OperationError> {
        operation.flatMap { owner in
            self.tokenGpaBuilder = TokenProgram
                .tokenAccounts(connection: self.trezoaplex.connection)

            return self.tokenGpaBuilder!
                .selectMint()
                .whereOwner(owner: owner)
                .whereAmount(amount: 1)
                .getDataAsPublicKeys()
                .mapError { OperationError.getFindNftsByOwnerOperation($0) }
        }.flatMap { (publicKeys: [PublicKey]) in
            let operation = FindNftsByMintListOnChainOperationHandler(trezoaplex: self.trezoaplex)
            return operation.handle(operation: FindNftsByMintListOperation.pure(.success(
                publicKeys
            )))
        }
    }
}
