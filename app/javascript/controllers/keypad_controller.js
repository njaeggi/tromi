import { Controller } from "@hotwired/stimulus"

// Up to 6 digits, 2 decimals
const PATTERN = /^\d{1,6}(\.\d{0,2})?$/

export default class extends Controller {
  static targets = ["input", "display", "submit"]

  press({ params: { key } }) {
    const value = `${this.inputTarget.value}${key}`.replace(/^0(\d)/, "$1")
    if (PATTERN.test(value)) this.update(value)
  }

  delete() {
    this.update(this.inputTarget.value.slice(0, -1) || "0")
  }

  update(value) {
    this.inputTarget.value = value
    this.displayTarget.textContent = value
    this.submitTarget.disabled = Number(value) === 0
  }
}
