//
//  File.swift
//  
//
//  Created by Arturo Jamaica on 3/29/23.
//

import Foundation
import CandyMachineCore
import Foundation
import Trezoa

public class CandyMachineV3Client {
    let trezoaplex: Trezoaplex
    
    public init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }
    
    public func findByAddress(
        _ address: PublicKey,
        onComplete: @escaping (Result<CandyMachineV3, OperationError>) -> Void
    ) {
        let operation = FindCandyMachineV3ByAddressOperationHandler(trezoaplex: trezoaplex)
        operation.handle(operation: FindCandyMachineV3ByAddressOperation.pure(.success(address))).run { onComplete($0) }
    }
}
