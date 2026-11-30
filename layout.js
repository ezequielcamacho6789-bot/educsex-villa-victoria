// Barra superior y pie compartidos + utilidades
function esc(s) {
  return String(s ?? "").replace(/[&<>"']/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
}
function layout() {
  document.getElementById("nav").innerHTML = `
  <div class="alerta-vida text-center py-1">¿Necesitas ayuda? Línea de la Vida: <strong>800 911 2000</strong></div>
  <nav class="navbar navbar-expand-lg navbar-dark navbar-educ">
    <div class="container">
      <a class="navbar-brand d-flex align-items-center gap-2" href="index.html">
        <img src="img/logo-cecytem.png" class="logo" alt="CECyTEM"><span>EducSex Villa Victoria</span></a>
      <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menu"><span class="navbar-toggler-icon"></span></button>
      <div class="collapse navbar-collapse" id="menu">
        <ul class="navbar-nav me-auto">
          <li class="nav-item"><a class="nav-link" href="mitos.html">Mitos y realidades</a></li>
          <li class="nav-item"><a class="nav-link" href="test.html">Test</a></li>
          <li class="nav-item"><a class="nav-link" href="chat.html">Chat</a></li>
          <li class="nav-item"><a class="nav-link" href="centros.html">Centros de salud</a></li>
          <li class="nav-item"><a class="nav-link" href="normativa.html">Normativa</a></li>
          <li class="nav-item"><a class="nav-link" href="estadisticas.html">Estadísticas</a></li>
          <li class="nav-item"><a class="nav-link" href="apoyo.html">Pide apoyo</a></li>
        </ul>
        <div id="navSesion"></div>
      </div>
    </div>
  </nav>`;
  document.getElementById("foot").innerHTML =
    '<footer class="text-center py-3 mt-5">CECyTEM · Proyecto Escolar Comunitario EducSex · Grupo 501</footer>';
  renderNav();
}
