$('.c-pages-filter form').on('submit', function(event) {
  console.log('form submit')

  event.preventDefault()


  $("button[type='submit']").replaceWith('<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>')
  $(this)[0].classList.add('c-pages-filter-form-subitting')
})

