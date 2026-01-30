//
//  FindAuctionHouseByCreatorAndMintOperationHandlerTests.swift
//  
//
//  Created by Michael J. Huber Jr. on 9/20/22.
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
//final class FindAuctionHouseByCreatorAndMintOperationHandlerTests: XCTestCase {
//    var trezoaplex: Trezoaplex!
//
//    override func setUpWithError() throws {
//        let trezoaConnection = TrezoaConnectionDriver(endpoint: .devnetTrezoa)
//        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
//        let storageDriver = MemoryStorageDriver()
//        trezoaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
//    }
//
//    func testFindAuctionHouseByAddressOperation() {
//        var result: Result<Auctionhouse, OperationError>?
//
//        let lock = RunLoopSimpleLock()
//        lock.dispatch { [weak self] in
//            let operation = FindAuctionHouseByCreatorAndMintOperationHandler(trezoaplex: self!.trezoaplex)
//            operation.handle(operation: FindAuctionHouseByCreatorAndMintOperation.pure(.success(
//                FindAuctionHouseByCreatorAndMintInput(
//                    creator: AuctionHouseTestDataProvider.creator,
//                    treasuryMint: AuctionHouseTestDataProvider.treasuryMint
//                )
//            ))).run {
//                result = $0
//                lock.stop()
//            }
//        }
//        lock.run()
//
//        let auctionHouse = try! result?.get()
//        XCTAssertNotNil(auctionHouse)
//
//        let expectedAuctionHouse = AuctionHouseTestDataProvider.expectedAuctionHouse
//
//        XCTAssertEqual(auctionHouse!.auctionHouseFeeAccount, expectedAuctionHouse.auctionHouseFeeAccount)
//        XCTAssertEqual(auctionHouse!.auctionHouseTreasury, expectedAuctionHouse.auctionHouseTreasury)
//        XCTAssertEqual(auctionHouse!.treasuryWithdrawalDestination, expectedAuctionHouse.treasuryWithdrawalDestination)
//        XCTAssertEqual(auctionHouse!.feeWithdrawalDestination, expectedAuctionHouse.feeWithdrawalDestination)
//        XCTAssertEqual(auctionHouse!.treasuryMint, expectedAuctionHouse.treasuryMint)
//        XCTAssertEqual(auctionHouse!.authority, expectedAuctionHouse.authority)
//        XCTAssertEqual(auctionHouse!.creator, expectedAuctionHouse.creator)
//    }
//}
