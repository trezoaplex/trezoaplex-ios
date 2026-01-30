//
//  ExecuteSaleOperationHandlerTests.swift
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
//final class ExecuteSaleOperationHandlerTests: XCTestCase {
//    func testExecuteSaleOperation() {
//        let trezoaplex = TestDataProvider.createTrezoaplex()
//        guard let auctionHouse = AuctionHouseDataProvider.createAuctionHouse(trezoaplex)
//        else { return XCTFail("Couldn't create auction house") }
//
//        guard let account = HotAccount(),
//              let nft = TestDataProvider.createNft(trezoaplex, mintAccount: .new(account))
//        else { return XCTFail("Couldn't create nft") }
//
//        guard let listing = ListingDataProvider.createListing(trezoaplex, auctionHouse: auctionHouse, mintAccount: nft.mint)
//        else { return XCTFail("Couldn't create listing") }
//
//        let buyer = HotAccount()!
//        TestDataProvider.airDropFunds(trezoaplex, account: buyer.publicKey)
//
//        guard let bid = BidDataProvider.createBid(
//            trezoaplex,
//            auctionHouse: auctionHouse,
//            mintAccount: nft.mint,
//            buyer: buyer,
//            seller: trezoaplex.identity()
//        )
//        else { return XCTFail("Couldn't create bid") }
//
//        guard let purchase = PurchaseDataProvider.executeSale(trezoaplex, bid: bid, listing: listing, auctionHouse: auctionHouse)
//        else { return XCTFail("Couldn't execute sale") }
//
//        XCTAssertEqual(purchase.purchaseReceipt.auctionHouse.address, auctionHouse.address)
//        XCTAssertEqual(purchase.nft.mint, nft.mint)
//    }
//}
