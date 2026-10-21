import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "dropZone", "placeholderContainer", "previewContainer", "previewImage"]

  preview() {
    const [file] = this.inputTarget.files
    if (!file) return

    this.previewImageTarget.src = URL.createObjectURL(file)
    this.previewContainerTarget.hidden = false
    this.placeholderContainerTarget.hidden = true
  }

  dragOver(event) {
    event.preventDefault()
    this.dropZoneTarget.toggleAttribute("data-dragover", true)
  }

  dragLeave(event) {
    if (this.dropZoneTarget.contains(event.relatedTarget)) return

    this.dropZoneTarget.toggleAttribute("data-dragover", false)
  }

  drop(event) {
    event.preventDefault()
    this.dropZoneTarget.toggleAttribute("data-dragover", false)

    const file = [...event.dataTransfer.files].find((file) => this.inputTarget.accept.split(",").includes(file.type))
    if (!file) return

    const dataTransfer = new DataTransfer()
    dataTransfer.items.add(file)
    this.inputTarget.files = dataTransfer.files
    this.preview()
  }
}
