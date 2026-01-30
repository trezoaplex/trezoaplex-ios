import XCTest
import Trezoa
@testable import Trezoaplex

let TEST_PUBLICKEY = PublicKey(string: "Geh5Ss5knQGym81toYGXDbH3MFU2JCMK7E4QyeBHor1b")!

final class TrezoaplexTests: XCTestCase {
    var trezoaplex: Trezoaplex!
    
    override func setUpWithError() throws {
        let trezoaConnection = TrezoaConnectionDriver(endpoint: .mainnetBetaTrezoa)
        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
        let storageDriver = MemoryStorageDriver()
        trezoaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
    }
    
    func testSetUpTrezoaplex() {
        let trezoaConnection = TrezoaConnectionDriver(endpoint: .mainnetBetaTrezoa)
        let trezoaIdentityDriver = ReadOnlyIdentityDriver(trezoaRPC: trezoaConnection.api, publicKey: TEST_PUBLICKEY)
        let storageDriver = MemoryStorageDriver()
        let trezoaplex = Trezoaplex(connection: trezoaConnection, identityDriver: trezoaIdentityDriver, storageDriver: storageDriver)
        XCTAssertNotNil(trezoaplex)
    }
    
    func testGetAccountInfo() {
        var result: Result<BufferInfo<AccountInfo>, Error>?
        let lock = RunLoopSimpleLock()
        lock.dispatch { [weak self] in
            self?.trezoaplex.getAccountInfo(account: TEST_PUBLICKEY, decodedTo: AccountInfo.self) {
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
            self?.trezoaplex.getMultipleAccounts(accounts: [TEST_PUBLICKEY], decodedTo: AccountInfo.self) {
                result = $0
                lock.stop()
            }
        }
        lock.run()
        XCTAssertNotNil(result)
    }
}

