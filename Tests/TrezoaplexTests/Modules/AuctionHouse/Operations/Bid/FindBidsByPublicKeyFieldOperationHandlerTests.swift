//
//  FindBidsByPublicKeyFieldOperationHandlerTests.swift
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
//final class FindBidsByPublicKeyFieldOperationHandlerTests: XCTestCase {
//    func testFindBidsByPublicKeyFieldOperation() {
//        let trezoaplex = TestDataProvider.createTrezoaplex()
//        guard let auctionHouse = AuctionHouseDataProvider.createAuctionHouse(trezoaplex)
//        else { return XCTFail("Couldn't create auction house") }
//
//        guard let account = HotAccount(),
//              let nft = TestDataProvider.createNft(trezoaplex, mintAccount: .new(account))
//        else { return XCTFail("Couldn't create nft") }
//
//        BidDataProvider.createBid(trezoaplex, auctionHouse: auctionHouse, mintAccount: nft.mint)
//
//        BidDataProvider.createBid(trezoaplex, auctionHouse: auctionHouse, mintAccount: nft.mint, price: 100)
//
//        let buyer = HotAccount()!
//        TestDataProvider.airDropFunds(trezoaplex, account: buyer.publicKey)
//
//        BidDataProvider.createBid(
//            trezoaplex, auctionHouse: auctionHouse,
//            mintAccount: nft.mint,
//            buyer: buyer,
//            seller: trezoaplex.identity()
//        )
//
//        let bids = BidDataProvider.findBidsBy(trezoaplex, type: .buyer(trezoaplex.identity().publicKey), auctionHouse: auctionHouse)
//
//        XCTAssert(bids.count == 2)
//    }
//}
