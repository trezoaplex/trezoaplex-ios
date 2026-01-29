import XCTest
import Trezoa
@testable import Trezoaplex

let TEST_PUBLICKEY = PublicKey(string: "Geh5Ss5knQGym81toYGXDbH3MFU2JCMK7E4QyeBHor1b")!

final class TrezoaplexTests: XCTestCase {
    var metaplex: Trezoaplex!
    
    override func setUpWithError() throws {
        let trezoaConnection = TrezoaConnectionDriver(endpoint: .mainnetBetaTrezoa)
        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
        let storageDriver = MemoryStorageDriver()
        metaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
    }
    
    func testSetUpTrezoaplex() {
        let trezoaConnection = TrezoaConnectionDriver(endpoint: .mainnetBetaTrezoa)
        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
        let storageDriver = MemoryStorageDriver()
        let metaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
        XCTAssertNotNil(metaplex)
    }
    
    func testGetAccountInfo() {
        var result: Result<BufferInfo<AccountInfo>, Error>?
        let lock = RunLoopSimpleLock()
        lock.dispatch { [weak self] in
            self?.metaplex.getAccountInfo(account: TEST_PUBLICKEY, decodedTo: AccountInfo.self) {
                result = $0
                lock.stop()
            }
        }
        lock.run()
        XCTAssertNotNil(result)
    }
    
    func testGetMultipleAccounts() {
        var result: Result<[BufferInfo<AccountInfo>?], Error>?
        let lock = RunLoopSimpleLock()
        lock.dispatch { [weak self] in
            self?.metaplex.getMultipleAccounts(accounts: [TEST_PUBLICKEY], decodedTo: AccountInfo.self) {
                result = $0
                lock.stop()
            }
        }
        lock.run()
        XCTAssertNotNil(result)
    }
}

