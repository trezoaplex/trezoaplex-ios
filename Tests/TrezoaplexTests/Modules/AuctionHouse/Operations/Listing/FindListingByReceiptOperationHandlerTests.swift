//
//  FindListingByReceiptOperationHandlerTests.swift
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

//import Foundation
//import Trezoa
//import XCTest
//
//@testable import Trezoaplex
//
//final class FindListingByReceiptOperationHandlerTests: XCTestCase {
//    func testFindListingByReceiptOperation() {
//        let trezoaplex = TestDataProvider.createTrezoaplex()
//        guard let auctionHouse = AuctionHouseDataProvider.createAuctionHouse(trezoaplex)
//        else { return XCTFail("Couldn't create auction house") }
//
//        guard let account = HotAccount(),
//              let nft = TestDataProvider.createNft(trezoaplex, mintAccount: .new(account))
//        else { return XCTFail("Couldn't create nft") }
//
//        guard let listing = ListingDataProvider.createListing(trezoaplex, auctionHouse: auctionHouse, mintAccount: nft.mint)?.listingReceipt
//        else { return XCTFail("Couldn't create listing") }
//
//        guard let address = listing.receipt?.publicKey
//        else { return XCTFail("Listing was created without a receipt address") }
//
//        guard let expectedListing = ListingDataProvider.findListingByReceipt(trezoaplex, address: address, auctionHouse: auctionHouse)?.listingReceipt
//        else { return XCTFail("Couldn't find listing") }
//
//        XCTAssertEqual(listing.tradeState.publicKey, expectedListing.tradeState.publicKey)
//        XCTAssertEqual(listing.bookkeeper, expectedListing.bookkeeper)
//        XCTAssertEqual(listing.auctionHouse.address, expectedListing.auctionHouse.address)
//        XCTAssertEqual(listing.seller, expectedListing.seller)
//        XCTAssertEqual(listing.metadata, expectedListing.metadata)
//        XCTAssertEqual(listing.receipt?.publicKey, expectedListing.receipt?.publicKey)
//    }
//}
