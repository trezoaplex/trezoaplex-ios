//
//  InstructionBuilder.swift
//  
//
//  Created by Michael J. Huber Jr. on 9/12/22.
//

import Foundation
import Trezoa

struct InstructionBuilder {
    let metaplex: Trezoaplex

    init(metaplex: Trezoaplex) {
        self.metaplex = metaplex
    }
}
