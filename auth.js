// Conexión a Supabase + login + control de roles
const { createClient } = supabase;
const db = createClient(SUPABASE_URL, SUPABASE_KEY);

// Devuelve {nombre, id_rol, email} o null si no hay sesión
async function getPerfil() {
  const { data: { session } } = await db.auth.getSession();
  if (!session) return null;
  const { data } = await db.from("usuarios").select("nombre,id_rol")
    .eq("id", session.user.id).single();
  return data ? { ...data, email: session.user.email } : null;
}

// Protege una página: rol 1 = admin, rol 2 = usuario
async function requireRole(rol) {
  const p = await getPerfil();
  if (!p) { location.href = "login.html"; return null; }
  if (rol && p.id_rol !== rol) {
    location.href = p.id_rol === 1 ? "admin.html" : "usuario.html";
    return null;
  }
  return p;
}

async function logout() {
  await db.auth.signOut();
  location.href = "login.html";
}

// Ajusta el botón de la barra según haya sesión o no
async function renderNav() {
  const el = document.getElementById("navSesion");
  if (!el) return;
  const p = await getPerfil();
  if (!p) {
    el.innerHTML = '<a class="btn btn-light btn-sm" href="login.html">Iniciar sesión</a>';
  } else {
    const panel = p.id_rol === 1 ? "admin.html" : "usuario.html";
    el.innerHTML = `<a class="btn btn-light btn-sm me-2" href="${panel}">Mi panel</a>
      <button class="btn btn-outline-light btn-sm" onclick="logout()">Salir</button>`;
  }
}
