import SwiftUI

struct RootView: View {
    @State private var viewModel = QuizViewModel()
    @State private var started = false

    var body: some View {
        Group {
            if viewModel.isFinished {
                PlacementResultView(
                    viewModel: viewModel,
                    onRetry: { viewModel.restart() },
                    onHome: {
                        viewModel.restart()
                        started = false
                    }
                )
            } else if started {
                PlacementTestView(viewModel: viewModel)
            } else {
                WelcomeView(onStart: { started = true })
            }
        }
        .animation(.easeInOut, value: viewModel.isFinished)
        .animation(.easeInOut, value: started)
    }
}