import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["card", "overlay", "flashIcon", "acceptButton", "rejectButton"]

  connect() {
    this.startX = 0
    this.currentX = 0
    this.isDragging = false
    this.threshold = 100
    this.bindTopCard()
  }

  bindTopCard() {
    const card = this.topCard
    if (!card) return

    this.onTouchStart = this.dragStart.bind(this)
    this.onTouchMove = this.dragMove.bind(this)
    this.onTouchEnd = this.dragEnd.bind(this)
    this.onMouseDown = this.dragStart.bind(this)
    this.onMouseMove = this.dragMove.bind(this)
    this.onMouseUp = this.dragEnd.bind(this)

    card.addEventListener("touchstart", this.onTouchStart, { passive: true })
    card.addEventListener("touchmove", this.onTouchMove, { passive: false })
    card.addEventListener("touchend", this.onTouchEnd)
    card.addEventListener("mousedown", this.onMouseDown)
    document.addEventListener("mousemove", this.onMouseMove)
    document.addEventListener("mouseup", this.onMouseUp)
  }

  unbindTopCard() {
    const card = this.topCard
    if (!card) return
    card.removeEventListener("touchstart", this.onTouchStart)
    card.removeEventListener("touchmove", this.onTouchMove)
    card.removeEventListener("touchend", this.onTouchEnd)
    card.removeEventListener("mousedown", this.onMouseDown)
    document.removeEventListener("mousemove", this.onMouseMove)
    document.removeEventListener("mouseup", this.onMouseUp)
  }

  get topCard() {
    return this.cardTargets[0]
  }

  dragStart(e) {
    if (!this.topCard) return
    this.isDragging = true
    this.startX = e.type === "touchstart" ? e.touches[0].clientX : e.clientX
    this.topCard.style.transition = "none"
  }

  dragMove(e) {
    if (!this.isDragging || !this.topCard) return
    if (e.type === "touchmove") e.preventDefault()

    const clientX = e.type === "touchmove" ? e.touches[0].clientX : e.clientX
    this.currentX = clientX - this.startX
    const rotation = this.currentX * 0.08
    this.topCard.style.transform = `translateX(${this.currentX}px) rotate(${rotation}deg)`

    // Update background overlay using theme variables
    const progress = Math.min(Math.abs(this.currentX) / this.threshold, 1)
    const styles = getComputedStyle(document.body)
    const acceptRgb = styles.getPropertyValue("--color-accept-rgb").trim()
    const rejectRgb = styles.getPropertyValue("--color-reject-rgb").trim()

    if (this.hasOverlayTarget) {
      if (this.currentX > 0 && acceptRgb) {
        this.overlayTarget.style.background = `rgba(${acceptRgb}, ${progress * 0.12})`
      } else if (this.currentX < 0 && rejectRgb) {
        this.overlayTarget.style.background = `rgba(${rejectRgb}, ${progress * 0.12})`
      }
      this.overlayTarget.style.opacity = progress > 0.1 ? "1" : "0"
    }

    if (this.hasAcceptButtonTarget && acceptRgb) {
      this.acceptButtonTarget.style.backgroundColor =
        this.currentX > 0 ? `rgba(${acceptRgb}, ${progress * 0.12})` : ""
      this.acceptButtonTarget.style.borderColor =
        this.currentX > 0 ? `rgba(${acceptRgb}, ${Math.min(progress * 0.6, 0.6)})` : ""
    }

    if (this.hasRejectButtonTarget && rejectRgb) {
      this.rejectButtonTarget.style.backgroundColor =
        this.currentX < 0 ? `rgba(${rejectRgb}, ${progress * 0.12})` : ""
      this.rejectButtonTarget.style.borderColor =
        this.currentX < 0 ? `rgba(${rejectRgb}, ${Math.min(progress * 0.6, 0.6)})` : ""
    }
  }

  dragEnd() {
    if (!this.isDragging || !this.topCard) return
    this.isDragging = false

    if (Math.abs(this.currentX) > this.threshold) {
      const direction = this.currentX > 0 ? "right" : "left"
      this.flyOff(direction)
    } else {
      this.snapBack()
    }
  }

  accept() {
    if (!this.topCard) return
    this.flyOff("right")
  }

  reject() {
    if (!this.topCard) return
    this.flyOff("left")
  }

  flyOff(direction) {
    const card = this.topCard
    if (!card) return

    this.unbindTopCard()

    const flyDistance = direction === "right" ? window.innerWidth : -window.innerWidth
    card.style.transition = "transform 0.5s ease-out, opacity 0.5s ease-out"
    card.style.transform = `translateX(${flyDistance}px) rotate(${flyDistance * 0.05}deg)`
    card.style.opacity = "0"

    // Flash the icon
    this.flashResult(direction === "right")

    // Clear overlay
    if (this.hasOverlayTarget) {
      this.overlayTarget.style.opacity = "0"
    }
    this.resetActionButtons()

    const favorite = direction === "right" ? "true" : "false"
    const url = card.dataset.updateUrl
    const csrfToken = document.querySelector("meta[name=csrf-token]")?.content

    fetch(url, {
      method: "PATCH",
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
        "X-CSRF-Token": csrfToken,
        "Accept": "application/json"
      },
      body: `favorite=${favorite}`
    })

    // Remove card and rebind after fly-off animation completes (0.5s transition)
    setTimeout(() => {
      card.remove()
      if (this.cardTargets.length === 0) {
        window.location.href = "/matches"
        return
      }
      this.restack()
      this.bindTopCard()
    }, 500)
  }

  flashResult(isAccept) {
    if (!this.hasFlashIconTarget) return

    const color = isAccept ? "text-green-500" : "text-red-500"
    const svg = isAccept
      ? '<svg class="w-24 h-24" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="3"><path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" /></svg>'
      : '<svg class="w-24 h-24" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="3"><path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" /></svg>'

    this.flashIconTarget.innerHTML = `<div class="${color}">${svg}</div>`
    this.flashIconTarget.style.opacity = "1"
    this.flashIconTarget.style.transition = "opacity 0.3s ease-out"

    setTimeout(() => {
      this.flashIconTarget.style.opacity = "0"
    }, 400)
  }

  snapBack() {
    if (!this.topCard) return
    this.topCard.style.transition = "transform 0.3s ease-out"
    this.topCard.style.transform = ""
    this.currentX = 0

    if (this.hasOverlayTarget) {
      this.overlayTarget.style.opacity = "0"
    }
    this.resetActionButtons()
  }

  restack() {
    this.cardTargets.forEach((card, index) => {
      card.style.transition = "transform 0.3s ease-out"
      card.style.zIndex = this.cardTargets.length - index
      card.style.transform = `scale(${1 - index * 0.03}) translateY(${index * 8}px)`
      card.style.opacity = "1"
    })
  }

  resetActionButtons() {
    if (this.hasAcceptButtonTarget) {
      this.acceptButtonTarget.style.backgroundColor = ""
      this.acceptButtonTarget.style.borderColor = ""
    }
    if (this.hasRejectButtonTarget) {
      this.rejectButtonTarget.style.backgroundColor = ""
      this.rejectButtonTarget.style.borderColor = ""
    }
  }
}
