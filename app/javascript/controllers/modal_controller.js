import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static classes = ["modal", "hidden", "background", "backgroundHidden"];
  static targets = ["exitButton"];

  connect() {
    if (window.location.pathname == "/") {
      this.element.classList.add(this.modalClass);
      this.element.classList.remove(this.hiddenClass);
      this.exitButtonTarget.classList.remove(this.hiddenClass);
      this.element.parentElement.classList.remove(this.backgroundHiddenClass);
      this.element.parentElement.classList.add(this.backgroundClass);
    }
  }

  close(e) {
    if (window.location.pathname == "/") {
      if (e.code == "Escape") {
        this.element.classList.add(this.hiddenClass);
        this.element.parentElement.classList.remove(this.backgroundClass);
        this.element.parentElement.classList.add(this.backgroundHiddenClass);
      } else if (
        (e instanceof PointerEvent && !this.element.contains(e.target)) ||
        this.exitButtonTarget.contains(e.target)
      ) {
        this.element.classList.add(this.hiddenClass);
        this.element.parentElement.classList.remove(this.backgroundClass);
        this.element.parentElement.classList.add(this.backgroundHiddenClass);
      }
    }
  }
}
