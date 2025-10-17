$('.c-pages-filter form').on('submit', function(event) {
  console.log('form submit')

  event.preventDefault()


  $("button[type='submit']").replaceWith('<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>')
  $(this)[0].classList.add('c-pages-filter-form-subitting')
})


// scroll handler pro viditelnost filtru
$(window).scroll(function() {
    var filter = $('.c-pages-filter');
    if (filter.length > 0) {
      var filterTop = filter.offset().top;
      var filterHeight = filter.outerHeight();
      var windowTop = $(window).scrollTop();
      var windowHeight = $(window).height();
      
        
      // kontrola jestli je filtr ve viewportu
      if (filterTop < windowTop + windowHeight && filterTop + filterHeight > windowTop) {
        filter.addClass('active');
        console.log('filter is visible, adding active class');
      } else {
        filter.removeClass('active');
        console.log('filter not visible, removing active class');
      }
    }
});

   
// taky zkontroluj pri nacteni stranky
$(document).ready(function() {
  var filter = $('.c-pages-filter');
  if (filter.length > 0) {
    var filterTop = filter.offset().top;
    var filterHeight = filter.outerHeight();
    var windowTop = $(window).scrollTop();
    var windowHeight = $(window).height();
    
    // pokud je ve viewportu, pridej aktivni tridu
    if (filterTop < windowTop + windowHeight && filterTop + filterHeight > windowTop) {
      filter.addClass('active');
    }
  }
})
