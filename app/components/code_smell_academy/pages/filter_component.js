document.querySelector('.c-pages-filter form').addEventListener('submit', function(event) {
  console.log('form submit')

  event.preventDefault()


  var button = document.querySelector("button[type='submit']")
  button.innerHTML = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span>'
  this.className += ' c-pages-filter-form-subitting'
})


// scroll handler pro viditelnost filtru
var scrollHandler = function() {
    var filter = document.querySelector('.c-pages-filter');
    if (filter) {
      var rect = filter.getBoundingClientRect();
      var vrchol = rect.top + window.pageYOffset;
      var height = filter.offsetHeight;
      var windowTop = window.pageYOffset;
      var vyskaOkna = window.innerHeight;
      
        
      // kontrola jestli je filtr ve viewportu
      var viditelny = vrchol < windowTop + vyskaOkna && vrchol + height > windowTop;
      if (viditelny) {
        filter.className = filter.className + ' active';
        console.log('filtr je viditelny, pridavam active class');
      } else {
        filter.classList.remove('active');
        console.log('filter not visible, odstranuji active class');
      }
    }
};
window.addEventListener('scroll', scrollHandler);

   
// taky zkontroluj pri nacteni stranky
document.addEventListener('DOMContentLoaded', function() {
  var filterElement = document.querySelector('.c-pages-filter');
  if (filterElement !== null) {
    let position = filterElement.getBoundingClientRect();
    var top = position.top + window.pageYOffset;
    var vyska = filterElement.offsetHeight;
    var scrollPos = window.pageYOffset;
    var windowHeight = window.innerHeight;
    
    
    // pokud je ve viewportu, pridej aktivni tridu
    var isVisible = top < scrollPos + windowHeight && top + vyska > scrollPos;
    if (isVisible == true) {
      filterElement.className += ' active';
    }
  }
})
