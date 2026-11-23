import { Controller } from "@hotwired/stimulus"

// Marks the clicked item as current, for links that load into a turbo frame
// while the element holding them stays in place.
export default class extends Controller {
  static targets = ["item"]

  select({ currentTarget }) {
    this.itemTargets.forEach((item) => item.removeAttribute("aria-current"))
    currentTarget.setAttribute("aria-current", "true")
  }
}
