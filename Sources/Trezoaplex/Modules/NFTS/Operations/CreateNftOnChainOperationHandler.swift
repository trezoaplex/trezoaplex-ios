//
//  CreateNftOnChainOperationHandler.swift
//
//
//  Created by Michael J. Huber Jr. on 9/2/22.
//

import Foundation
import Trezoa

public enum AccountState {
    case new(Account)
    case existing(Account)

    var account: Account {
        switch self {
        case .new(let account):
            return account
        case .existing(let account):
            return account
        }
    }
}

public struct CreateNftInput {
    let mintAccountState: AccountState
    let account: Account
    let name: String
    let symbol: String?
    let uri: String
    let sellerFeeBasisPoints: UInt16
    let hasCreators: Bool
    let addressCount: UInt32
    let creators: [TrezoaplexCreator]
    let collection: TrezoaplexCollection? = nil
    let uses: TrezoaplexUses? = nil
    let isMutable: Bool
}

typealias CreateNftOperation = OperationResult<CreateNftInput, OperationError>

class CreateNftOnChainOperationHandler: OperationHandler {
    var trezoaplex: Trezoaplex

    typealias I = CreateNftInput
    typealias O = NFT

    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }

    func handle(operation: CreateNftOperation) -> OperationResult<NFT, OperationError> {
        let delay: TimeInterval = 5
        let attempts = 5

        let builder = InstructionBuilder(trezoaplex: trezoaplex)
        return operation.flatMap { input in
            OperationResult<[TransactionInstruction], Error>.init { callback in
                builder.createNftInstructions(input: input) {
                    callback($0)
                }
            }.mapError {
                OperationError.buildInstructionsError($0)
            }.flatMap { instructions in
                OperationResult<String, Error>.init { callback in
                    self.trezoaplex.connection.serializeTransaction(
                        instructions: instructions,
                        recentBlockhash: nil,
                        signers: [input.account, input.mintAccountState.account]
                    ) { callback($0) }
                }
                .mapError { OperationError.serializeTransactionError($0) }
            }.flatMap { serializedTransaction in
                let operation = {
                    OperationResult<TransactionID, IdentityDriverError>.init { onComplete in
                        self.trezoaplex.sendTransaction(serializedTransaction: serializedTransaction, onComplete: onComplete)
                    }.mapError { Retry.retry($0) }
                }
                let retry = OperationResult<TransactionID, IdentityDriverError>.retry(
                    with: delay,
                    attempts: attempts,
                    operation: operation
                ).mapError { OperationError.sendTransactionError($0) }
                return retry
            }.flatMap { signature in
                let operation: () -> OperationResult<SignatureStatus, Retry<Error>> = {
                    OperationResult<SignatureStatus, Error>.init { callback in
                        // We are sleeping here in order to wait for the transaction to finalize on the chain.
                        #warning("This needs to be refactored into something more elegant.")
                        sleep(3)
                        self.trezoaplex.confirmTransaction(
                            signature: signature,
                            configs: nil
                        ) { result in
                            switch result {
                            case .success(let signature):
                                guard let signature = signature, let status = signature.confirmationStatus, status == .finalized else {
                                    callback(.failure(OperationError.nilSignatureStatus))
                                    return
                                }
                                callback(.success(signature))
                            case .failure(let error):
                                callback(.failure(error))
                            }
                        }
                    }
                    .mapError { error in
                        if case OperationError.nilSignatureStatus = error {
                            return Retry.retry(error)
                        }
                        return Retry.doNotRetry(error)
                    }
                }
                let retry = OperationResult<SignatureStatus, Error>.retry(attempts: attempts, operation: operation)
                    .mapError { OperationError.confirmTransactionError($0) }
                return retry
            }.flatMap { (_: SignatureStatus) -> OperationResult<NFT, OperationError> in
                let findNft = FindNftByMintOnChainOperationHandler(trezoaplex: self.trezoaplex)
                return findNft.handle(operation: FindNftByMintOperation.pure(.success(input.mintAccountState.account.publicKey)))
            }
        }
    }
}
