import { Controller } from "@hotwired/stimulus"
import Sortable from "sortablejs"

export default class extends Controller {
  connect() {
    this.sortable = Sortable.create(this.element, {
      handle: "[data-sortable-handle]",
      animation: 150,
      onEnd: () => this.update()
    })
  }

  disconnect() {
    this.sortable.destroy()
  }

  update() {
    this.element.querySelectorAll("[data-sortable-position]").forEach((input, index) => {
      input.value = index
    })
  }
}
