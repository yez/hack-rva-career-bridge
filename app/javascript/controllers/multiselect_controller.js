import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["option", "checkbox"]

  toggle(event) {
    const label = event.currentTarget
    const checkbox = label.querySelector("input[type='checkbox']")
    checkbox.checked = !checkbox.checked

    if (checkbox.checked) {
      label.classList.add("bg-blue-50", "border-blue-400", "text-blue-700")
      label.classList.remove("bg-white", "border-gray-200", "text-gray-800")
    } else {
      label.classList.remove("bg-blue-50", "border-blue-400", "text-blue-700")
      label.classList.add("bg-white", "border-gray-200", "text-gray-800")
    }
  }
}
