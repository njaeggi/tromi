import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "placeholderContainer", "previewContainer", "previewImage"]

  preview() {
    const [file] = this.inputTarget.files
    if (!file) return

    this.previewImageTarget.src = URL.createObjectURL(file)
    this.previewContainerTarget.hidden = false
    this.placeholderContainerTarget.hidden = true
  }
}
