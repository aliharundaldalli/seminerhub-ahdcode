
// Parolayı göster / gizle: data-goster="parola" olan düğme, o kutunun türünü değiştirir
document.querySelectorAll("[data-goster]").forEach((dugme) => {
  dugme.addEventListener("click", () => {
    const kutu = document.getElementById(dugme.dataset.goster);
    const gizli = kutu.type === "password";
    kutu.type = gizli ? "text" : "password";
    dugme.textContent = gizli ? "Parolayı gizle" : "Parolayı göster";
  });
});

// Silme onayı: data-onay olan form, gönderilmeden önce sorar
document.querySelectorAll("form[data-onay]").forEach((form) => {
  form.addEventListener("submit", (olay) => {
    if (!confirm(form.dataset.onay)) {
      olay.preventDefault();
    }
  });
});
