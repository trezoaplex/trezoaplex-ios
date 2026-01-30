//
//  CancelBidOperationHandlerTests.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/25/22.
//
/// All Auction House tests are set to run locally using `amman`, but are commented out so CI can pass. To run these tests you will need the [js sdk](git@github.com:trezoaplex-foundation/js.git). With the repo cloned, from the terminal run the following commands from the `js` directory:
///
/// ```
/// yarn install
/// yarn amman:start
/// ```

//import Foundation
//import Trezoa
//import XCTest
//
//@testable import Trezoaplex
//
//final class CancelBidOperationHandlerTests: XCTestCase {
//    func testCancelBidOperation() {
//        let trezoaplex = TestDataProvider.createTrezoaplex()
//        guard let auctionHouse = AuctionHouseDataProvider.createAuctionHouse(trezoaplex)
//        else { return XCTFail("Couldn't create auction house") }
//
//        guard let account = HotAccount(),
//              let nft = TestDataProvider.createNft(trezoaplex, mintAccount: .new(account))
//        else { return XCTFail("Couldn't create nft") }
//
//        guard let bid = BidDataProvider.createBid(trezoaplex, auctionHouse: auctionHouse, mintAccount: nft.mint)
//        else { return XCTFail("Couldn't create bid") }
//
//        guard let signatureStatus = BidDataProvider.cancelBid(trezoaplex, auctionHouse: auctionHouse, bid: bid)
//        else { return XCTFail("Couldn't cancel bid") }
//
//        XCTAssertNotNil(signatureStatus)
//
//        let address = bid.bidReceipt.tradeState.publicKey
//        guard let canceledBid = BidDataProvider.findBidByTradeState(trezoaplex, address: address, auctionHouse: auctionHouse)
//        else { return XCTFail("Couldn't find bid") }
//
//        XCTAssertNotNil(canceledBid.bidReceipt.canceledAt)
//    }
//}
