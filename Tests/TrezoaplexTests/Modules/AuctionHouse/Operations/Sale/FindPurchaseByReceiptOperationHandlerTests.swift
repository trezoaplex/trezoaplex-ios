//
//  FindPurchaseByReceiptOperationHandlerTests.swift
//  
//
//  Created by Michael J. Huber Jr. on 10/27/22.
//
/// All Auction House tests are set to run locally using `amman`, but are commented out so CI can pass. To run these tests you will need the [js sdk](git@github.com:trezoaplex-foundation/js.git). With the repo cloned, from the terminal run the following commands from the `js` directory:
///
/// ```
/// yarn install
/// yarn amman:start
/// ```

//import AuctionHouse
//import Foundation
//import Trezoa
//import XCTest
//
//@testable import Trezoaplex
//
//final class FindPurchaseByReceiptOperationHandlerTests: XCTestCase {
//    func testFindPurchaseByReceiptOperation() {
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
//        guard let listing = ListingDataProvider.createListing(trezoaplex, auctionHouse: auctionHouse, mintAccount: nft.mint)
//        else { return XCTFail("Couldn't create listing") }
//
//        guard let purchase = PurchaseDataProvider.executeSale(trezoaplex, bid: bid, listing: listing, auctionHouse: auctionHouse)?.purchaseReceipt
//        else { return XCTFail("Couldn't execute sale") }
//
//        guard let address = purchase.receipt
//        else { return XCTFail("Missing receipt") }
//
//        guard let expectedPurchase = PurchaseDataProvider.findPurchaseByReceipt(trezoaplex, address: address, auctionHouse: auctionHouse)?.purchaseReceipt
//        else { return XCTFail("Couldn't find purchase") }
//
//        XCTAssertEqual(purchase.bookkeeper, expectedPurchase.bookkeeper)
//        XCTAssertEqual(purchase.auctionHouse.address, expectedPurchase.auctionHouse.address)
//        XCTAssertEqual(purchase.buyer, expectedPurchase.buyer)
//        XCTAssertEqual(purchase.metadata, expectedPurchase.metadata)
//        XCTAssertEqual(purchase.receipt, expectedPurchase.receipt)
//    }
//}
