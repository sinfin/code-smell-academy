window.CodeSmellAcademy = window.CodeSmellAcademy || {}
window.CodeSmellAcademy.Ui = window.CodeSmellAcademy.Ui || {}
window.CodeSmellAcademy.Ui.Flash = {}

window.CodeSmellAcademy.Ui.Flash.flash = (data) => {
  const alert = window.CodeSmellAcademy.Ui.Alert.create({
    ...data,
    flash: true,
  })

  document.querySelector('.c-ui-flash').appendChild(alert)
}

window.CodeSmellAcademy.Ui.Flash.success = (content, data = {}) => {
  return window.CodeSmellAcademy.Ui.Flash.flash({
    ...data,
    content,
    variant: 'success',
  })
}

window.CodeSmellAcademy.Ui.Flash.alert = (content, data = {}) => {
  return window.CodeSmellAcademy.Ui.Flash.flash({
    ...data,
    content,
    variant: 'danger',
  })
}

window.CodeSmellAcademy.Ui.Flash.loader = (content, data = {}) => {
  return window.CodeSmellAcademy.Ui.Flash.flash({
    ...data,
    content,
    variant: 'loader',
  })
}

window.CodeSmellAcademy.Ui.Flash.clearFlashes = () => {
  document.querySelector('.c-ui-flash').innerHTML = ""
}

window.CodeSmellAcademy.Ui.Flash.flashMessageFromMeta = (response) => {
  if (typeof response === 'object' && response.meta && response.meta.flash) {
    if (response.meta.flash.success) {
      window.CodeSmellAcademy.Ui.Flash.success(response.meta.flash.success)
    } else if (response.meta.flash.alert) {
      window.CodeSmellAcademy.Ui.Flash.alert(response.meta.flash.alert)
    }
  }
}

window.CodeSmellAcademy.Ui.Flash.flashMessageFromApiErrors = (response) => {
  if (typeof response === 'object' && response.errors) {
    const flash = response.errors.map((obj) => `${obj.title} ${obj.detail}`)
    window.CodeSmellAcademy.Ui.Flash.alert(flash)
  }
}
