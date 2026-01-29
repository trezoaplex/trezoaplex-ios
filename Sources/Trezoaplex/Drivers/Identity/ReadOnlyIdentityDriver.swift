//
//  ReadOnlyIdentityDriver.swift
//  
//
//  Created by Arturo Jamaica on 4/9/22.
//

import Foundation
import Trezoa

class ReadOnlyIdentityDriver: IdentityDriver {
    let publicKey: PublicKey
    private let trezoaRPC: Api
    init(trezoaRPC: Api, publicKey: PublicKey) {
        self.trezoaRPC = trezoaRPC
        self.publicKey = publicKey
    }

    // MARK: - Sign

    func sign(serializedMessage: Data) throws -> Data {
        throw IdentityDriverError.methodNotAvailable
    }

    func signTransaction(transaction: Transaction, onComplete: @escaping (Result<Transaction, IdentityDriverError>) -> Void) {
        onComplete(.failure(IdentityDriverError.methodNotAvailable))
    }

    func signAllTransactions(transactions: [Transaction], onComplete: @escaping (Result<[Transaction?], IdentityDriverError>) -> Void) {
        onComplete(.failure(IdentityDriverError.methodNotAvailable))
    }

    // MARK: - Send

    func sendTransaction(serializedTransaction: String, onComplete: @escaping(Result<TransactionID, IdentityDriverError>) -> Void) {
        self.trezoaRPC.sendTransaction(serializedTransaction: serializedTransaction) { result in
            switch result {
            case .success(let transactionID):
                onComplete(.success(transactionID))
            case .failure(let error):
                onComplete(.failure(.sendTransactionError(error)))
            }
        }
    }
}
