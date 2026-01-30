//
//  FindBidByReceiptOperationHandlerTests.swift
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
//final class FindBidByReceiptOperationHandlerTests: XCTestCase {
//    func testFindBidByReceiptOperation() {
//        let trezoaplex = TestDataProvider.createTrezoaplex()
//        guard let auctionHouse = AuctionHouseDataProvider.createAuctionHouse(trezoaplex)
//        else { return XCTFail("Couldn't create auction house") }
//
//        guard let account = HotAccount(),
//              let nft = TestDataProvider.createNft(trezoaplex, mintAccount: .new(account))
//        else { return XCTFail("Couldn't create nft") }
//
//        guard let bid = BidDataProvider.createBid(trezoaplex, auctionHouse: auctionHouse, mintAccount: nft.mint)?.bidReceipt
//        else { return XCTFail("Couldn't create bid") }
//
//        guard let address = bid.receipt?.publicKey
//        else { return XCTFail("Missing receipt") }
//
//        guard let expectedBid = BidDataProvider.findBidByReceipt(trezoaplex, address: address, auctionHouse: auctionHouse)?.bidReceipt
//        else { return XCTFail("Couldn't find bid") }
//
//        XCTAssertEqual(bid.tradeState.publicKey, expectedBid.tradeState.publicKey)
//        XCTAssertEqual(bid.bookkeeper, expectedBid.bookkeeper)
//        XCTAssertEqual(bid.auctionHouse.address, expectedBid.auctionHouse.address)
//        XCTAssertEqual(bid.buyer, expectedBid.buyer)
//        XCTAssertEqual(bid.metadata, expectedBid.metadata)
//        XCTAssertEqual(bid.receipt?.publicKey, expectedBid.receipt?.publicKey)
//    }
//}
