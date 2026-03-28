import { Controller } from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

export default class extends Controller {
  static values = {
    redirectUrl: String,
    duration: { type: Number, default: 15000 }
  }

  connect() {
    this.startRedirect()
  }

  disconnect() {
    if (this.timeoutId) {
      clearTimeout(this.timeoutId)
      this.timeoutId = null
    }
  }

  startRedirect() {
    if (!this.hasRedirectUrlValue) return

    this.timeoutId = setTimeout(() => {
      Turbo.visit(this.redirectUrlValue)
    }, this.durationValue)
  }
}
