import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["rows", "template"]
  static values = { placeholder: String }

  add() {
    const content = this.templateTarget.innerHTML.replaceAll(this.placeholderValue, Date.now().toString())
    this.rowsTarget.insertAdjacentHTML("beforeend", content)
    this.dispatch("added", { target: this.rowsTarget })
  }

  remove(event) {
    const row = event.currentTarget.closest("[data-nested-form-row]")
    const destroyInput = row.querySelector("[data-nested-form-destroy]")

    if (destroyInput) {
      destroyInput.value = "1"
      row.hidden = true
    } else {
      row.remove()
    }
  }
}
