import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="modal-frame"
export default class extends Controller {
  initialize() {
    this.boundShow = this.show.bind(this)
    this.boundCloseWithKeyboard = this.closeWithKeyboard.bind(this)
    this.boundHandleSubmitEnd = this.handleSubmitEnd.bind(this)
    this.boundHandleLinkClick = this.handleLinkClick.bind(this)
  }

  connect() {
    // Keep listening while hidden so loaded content can open the modal.
    this.turboFrame = this.element.querySelector("turbo-frame")
    if (this.turboFrame) {
      this.turboFrame.addEventListener("turbo:frame-load", this.boundShow)
    }
  }

  disconnect() {
    if (this.turboFrame) {
      this.turboFrame.removeEventListener("turbo:frame-load", this.boundShow)
    }
    this.hide()
  }

  show() {
    // Add is-active class to show the modal
    this.element.classList.add("is-active")
    document.documentElement.classList.add("is-clipped")

    document.addEventListener("keydown", this.boundCloseWithKeyboard)
    this.element.addEventListener("turbo:submit-end", this.boundHandleSubmitEnd)
    this.element.addEventListener("click", this.boundHandleLinkClick)
  }

  hide() {
    // Remove is-active class to hide the modal
    this.element.classList.remove("is-active")
    document.documentElement.classList.remove("is-clipped")

    document.removeEventListener("keydown", this.boundCloseWithKeyboard)
    this.element.removeEventListener("turbo:submit-end", this.boundHandleSubmitEnd)
    this.element.removeEventListener("click", this.boundHandleLinkClick)
  }

  close(event) {
    event.preventDefault()
    this.hide()
    // Clear the turbo frame content
    const turboFrame = this.element.querySelector("turbo-frame")
    if (turboFrame) {
      turboFrame.innerHTML = ""
    }
  }

  isActive() {
    return this.element.classList.contains("is-active")
  }

  closeWithKeyboard(event) {
    if (event.key === "Escape" && this.isActive()) {
      this.close(event)
    }
  }

  handleSubmitEnd(event) {
    // Close modal on successful form submission
    // Check if the submission was from within this modal and was successful
    const form = event.target
    const isInModal = this.element.contains(form)
    const isSuccess = event.detail.success

    if (isInModal && isSuccess && this.isActive()) {
      this.close(event)
    }
  }

  handleLinkClick(event) {
    // Close modal when a link is clicked (e.g., Cancel button)
    // This allows cancel buttons to be plain links without knowing about modals
    const link = event.target.closest("a[href]")

    if (link && this.isActive()) {
      // Don't close if it's the modal close button itself
      if (!link.classList.contains("modal-close")) {
        // Prevent navigation and just close the modal
        event.preventDefault()
        this.close(event)
      }
    }
  }
}
