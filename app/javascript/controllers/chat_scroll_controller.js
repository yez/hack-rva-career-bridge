import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["messages"]

  messagesTargetConnected() {
    this.expanded = false
    this.collapsedClass = this.messagesTarget.dataset.chatScrollCollapsedClass
    this.expandedClass = this.messagesTarget.dataset.chatScrollExpandedClass

    // Start collapsed
    this.collapsedClass.split(" ").forEach(c => this.messagesTarget.classList.add(c))

    if (this.messagesTarget.scrollHeight > this.messagesTarget.clientHeight) {
      this.expand()
    }
    this.scrollToBottom()
    this.observer = new MutationObserver(() => {
      this.expand()
      this.scrollToBottom()
    })
    this.observer.observe(this.messagesTarget, { childList: true, subtree: true, characterData: true })
  }

  disconnect() {
    this.observer?.disconnect()
  }

  expand() {
    if (this.expanded) return
    this.expanded = true
    this.collapsedClass.split(" ").forEach(c => this.messagesTarget.classList.remove(c))
    this.expandedClass.split(" ").forEach(c => this.messagesTarget.classList.add(c))
  }

  scrollToBottom() {
    requestAnimationFrame(() => {
      this.messagesTarget.scrollTop = this.messagesTarget.scrollHeight
    })
  }
}
