import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "submit"]

  submit(event) {
    event.preventDefault()

    const form = this.element
    const content = this.inputTarget.value.trim()
    if (!content) return

    const originalText = this.submitTarget.textContent
    this.submitTarget.textContent = "Sending..."
    this.submitTarget.disabled = true
    this.inputTarget.value = ""
    this.inputTarget.disabled = true

    fetch(form.action, {
      method: "POST",
      headers: {
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
        "Accept": "text/html"
      },
      body: new FormData(form)
    }).finally(() => {
      this.submitTarget.textContent = originalText
      this.submitTarget.disabled = false
      this.inputTarget.disabled = false
      this.inputTarget.focus()
    })
  }
}
