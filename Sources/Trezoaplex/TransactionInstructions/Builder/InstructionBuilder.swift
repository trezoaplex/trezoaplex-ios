//
//  InstructionBuilder.swift
//  
//
//  Created by Michael J. Huber Jr. on 9/12/22.
//

import Foundation
import Trezoa

struct InstructionBuilder {
    let trezoaplex: Trezoaplex

    init(trezoaplex: Trezoaplex) {
        self.trezoaplex = trezoaplex
    }
}
