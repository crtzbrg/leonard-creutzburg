// Falls ein Bild im Ordner "bilder/" noch fehlt,
// wird es vorübergehend vom bisherigen Wix-Server geladen.
document.querySelectorAll("img[data-wix]").forEach(function (img) {
  function ersatz() {
    img.removeEventListener("error", ersatz);
    img.src = "https://static.wixstatic.com/media/" + img.dataset.wix;
  }
  img.addEventListener("error", ersatz);
  if (img.complete && img.naturalWidth === 0) ersatz();
});
