
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["question", "progress", "next", "back"]

  connect() {
    this.currentQuestion = 0
    this.answers = {}

    this.showQuestion()
  }

  select(event) {
    const questionNumber = this.currentQuestion
    this.answers[questionNumber] = event.currentTarget.value

    this.showQuestion()
  }

  next() {
    if (this.answers[this.currentQuestion] === undefined) {
      alert("回答を選択してください。")
      return
    }

    if (this.currentQuestion < this.questionTargets.length - 1) {
      this.currentQuestion++
      this.showQuestion()
    } else {
      this.element.querySelector("form").requestSubmit()
    }
  }

  back() {
    if (this.currentQuestion > 0) {
      this.currentQuestion--
      this.showQuestion()
    }
  }

  showQuestion() {
    this.questionTargets.forEach((question, index) => {
      question.hidden = index !== this.currentQuestion
    })

    this.progressTarget.textContent =
      `${this.currentQuestion + 1} / ${this.questionTargets.length} 問`

    this.backTarget.disabled = this.currentQuestion === 0
    this.nextTarget.textContent =
      this.currentQuestion === this.questionTargets.length - 1
        ? "診断する"
        : "次へ"
  }
}
