import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tableBody"]

  sync() {
    const button = this.element.querySelector(
      "[data-action='task-sync#sync']"
    )

    button.disabled = true

    fetch("/tasks/sync_users", {
      method: "patch",
      headers: {
        "X-CSRF-Token": document
          .querySelector("meta[name=csrf-token]")
          .content,
        "Accept": "text/html"
      }
    })
      .then(response => response.text())
      .then(html => {
        this.tableBodyTarget.outerHTML = html
      })
      .finally(() => {
        button.disabled = false
      })
  }
}
