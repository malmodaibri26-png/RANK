import Foundation
import Observation

@Observable
final class QuizViewModel {
    let questions: [Question]
    var currentIndex = 0
    var score = 0
    var selectedIndex: Int? = nil
    var isFinished = false

    init(questions: [Question] = sampleQuestions) {
        self.questions = questions
    }

    var currentQuestion: Question { questions[currentIndex] }
    var progressText: String { "\(currentIndex + 1) / \(questions.count)" }
    var percentage: Int { questions.isEmpty ? 0 : score * 100 / questions.count }

    var level: String {
        switch percentage {
        case ..<40: return "Beginner"
        case 40..<75: return "Intermediate"
        default: return "Advanced"
        }
    }

    func select(_ index: Int) {
        guard selectedIndex == nil else { return }
        selectedIndex = index
        if index == currentQuestion.correctIndex { score += 1 }
    }

    func next() {
        if currentIndex + 1 < questions.count {
            currentIndex += 1
            selectedIndex = nil
        } else {
            isFinished = true
        }
    }

    func restart() {
        currentIndex = 0
        score = 0
        selectedIndex = nil
        isFinished = false
    }
}
