
// Parolayı göster / gizle: data-goster="parola" olan düğme, o kutunun türünü değiştirir
document.querySelectorAll("[data-goster]").forEach((dugme) => {
  dugme.addEventListener("click", () => {
    const kutu = document.getElementById(dugme.dataset.goster);
    const gizli = kutu.type === "password";
    kutu.type = gizli ? "text" : "password";
    dugme.textContent = gizli ? "Parolayı gizle" : "Parolayı göster";
  });
});
