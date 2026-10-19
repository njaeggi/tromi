import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["link"]

  update() {
    this.linkTargets.forEach((link) => {
      if (this.isActive(new URL(link.href).pathname)) {
        link.setAttribute("aria-current", "page")
      } else {
        link.removeAttribute("aria-current")
      }
    })
  }

  isActive(path) {
    return location.pathname === path || location.pathname.startsWith(`${path}/`)
  }
}
