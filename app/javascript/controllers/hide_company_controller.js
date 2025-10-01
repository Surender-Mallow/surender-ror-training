import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="hide-company"
export default class extends Controller {
  static targets= ["userType", "company", "companyName", "companyDescription"]
  static values = { showIf: String }

  connect() {
    this.toggle()
  }

  toggle() {
    const isEmployer = this.userTypeTarget.value === this.showIfValue
    
    if (isEmployer) {
      this.companyTarget.hidden = false
      this.makeCompanyFieldsRequired()
    } else {
      this.companyTarget.hidden = true
      this.makeCompanyFieldsOptional()
    }
  }

  makeCompanyFieldsRequired() {
    if (this.hasCompanyNameTarget) {
      this.companyNameTarget.required = true
      this.companyNameTarget.disabled = false
    }
    if (this.hasCompanyDescriptionTarget) {
      this.companyDescriptionTarget.required = true
      this.companyDescriptionTarget.disabled = false
    }
  }

  makeCompanyFieldsOptional() {
    if (this.hasCompanyNameTarget) {
      this.companyNameTarget.required = false
      this.companyNameTarget.value = ""
      this.companyNameTarget.disabled = true
    }
    if (this.hasCompanyDescriptionTarget) {
      this.companyDescriptionTarget.required = false
      this.companyDescriptionTarget.value = ""
      this.companyDescriptionTarget.disabled = true
    }
  }
}
