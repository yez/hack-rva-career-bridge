import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "display", "label"]

  connect() {
    this.update()
  }

  update() {
    this.displayTarget.textContent = this.inputTarget.value
    if (this.hasLabelTarget) {
      const labels = JSON.parse(this.inputTarget.closest("[data-controller]").dataset.rangeLabelsValue || "{}")
      this.labelTarget.textContent = labels[this.inputTarget.value] || this.inputTarget.value
    }
  }
}
