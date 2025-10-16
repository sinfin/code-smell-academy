window.Folio.Stimulus.register('c-ui-header', class extends window.Stimulus.Controller {
  toggleDropdownExpandedClass ({ detail: { value } }) {
    if (value) {
      this.element.classList.add("c-ui-header--toolbar-expanded")
    } else {
      this.element.classList.remove("c-ui-header--toolbar-expanded")
    }
  }

  toggleMenuOpenedClass () {
    this.element.classList.toggle("c-ui-header--menu-opened")
  }
})
