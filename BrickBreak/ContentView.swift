import SwiftUI

struct ContentView: View {
    @EnvironmentObject var vm: GameViewModel
    
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            if let ball = vm.ball {
                Circle()
                    .fill(.white)
                    .frame(width: ball.width, height: ball.height)
                    .position(x: ball.center.x, y: ball.center.y)
            }
            
            if let paddle = vm.paddle {
                RoundedRectangle(cornerRadius: 10)
                    .fill(.blue)
                    .frame(width: paddle.width, height: paddle.height)
                    .position(x: paddle.center.x, y: paddle.center.y)
            }
        }
        .contentShape(Rectangle())
        .gesture(
            DragGesture()
                .onChanged { value in
                    vm.movePaddle(to: value.location.x)
                }
        )
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(GameViewModel())
    }
}
