
import SwiftUI

struct ContentView: View {
    // 「@State」をつけて変数を監視
    @State var count = 0

    var body: some View {
        VStack {
            // ここが宣言的
            // ラベルには count の値を表示すると宣言しておく
            Text("\(count)")
                .font(.system(size: 40))
                .foregroundColor(count > 10 ? .red : .black)

            Button("増やす") {
                count += 1
                // ここで「画面を更新しろ」という命令は不要。
                // システムが勝手に再描画してくれる。
            }
            .font(.title)
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
