import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["rows", "template"]
  static values = { placeholder: String }

  add() {
    const content = this.templateTarget.innerHTML.replaceAll(this.placeholderValue, Date.now().toString())
    this.rowsTarget.insertAdjacentHTML("beforeend", content)
  }

  remove(event) {
    event.currentTarget.closest("[data-nested-form-row]").remove()
  }
}
