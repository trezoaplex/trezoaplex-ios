//
//  CreateListingOperationHandlerTests.swift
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
//final class CreateListingOperationHandlerTests: XCTestCase {
//    func testCreateListingOperation() {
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
//        XCTAssertEqual(listing.listingReceipt.auctionHouse.address, auctionHouse.address)
//        XCTAssertEqual(listing.nft.mint, nft.mint)
//    }
//}
