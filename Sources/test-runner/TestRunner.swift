import Foundation
import Commands

@main
struct TestRunner {

  static func main() throws  {
    do {
      let swiftTest = try SwiftTestTool.parse()
      try swiftTest.run()
    } catch {
      print("error")
    }

  }

}
