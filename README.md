# EducSex Villa Victoria

Plataforma web de orientación y redes de apoyo sobre embarazo adolescente en Villa Victoria, Estado de México.
Proyecto Escolar Comunitario (PEC) · CECyTEM · Módulo: Implementa aplicaciones web · Grupo 501.

## Funciones
- Login seguro con roles (Administrador y Usuario) usando Supabase Auth.
- Mitos y realidades, test de conocimientos, chat de orientación anónimo.
- Centros de salud con mapa y geolocalización (Leaflet + OpenStreetMap).
- Normativa, derechos e información de IMSS Bienestar; estadísticas oficiales (INEGI / COESPO Edomex).
- Formulario de apoyo (puede ser anónimo).
- Panel de Administrador con CRUD de contenidos; Panel de Usuario con sus resultados.

## Tecnologías
HTML5, CSS3, JavaScript, Bootstrap 5.3, Supabase (PostgreSQL + Auth + RLS), Leaflet.

## Estructura
Todos los archivos están en la raíz del repositorio:
```
index.html, login.html, mitos.html, test.html, chat.html, centros.html,
normativa.html, estadisticas.html, apoyo.html, usuario.html, admin.html
style.css      (estilos)
config.js      (URL y llave pública de Supabase)
auth.js        (conexión, login y control de roles)
layout.js      (barra de navegación y pie)
logo-cecytem.png
schema.sql, datos_extra.sql, arreglo_permisos.sql   (base de datos)
```

## Instalación y uso
1. Crear un proyecto en https://supabase.com.
2. En **SQL Editor** ejecutar en orden: `schema.sql`, `arreglo_permisos.sql` y `datos_extra.sql` (esta última una sola vez).
3. En **Authentication > Users** crear un usuario administrador y uno normal (marcar *Auto Confirm User*).
4. Convertir al administrador:
   ```sql
   update usuarios set id_rol = 1
   where id = (select id from auth.users where email = 'admin@educsex.com');
   ```
5. En `config.js` colocar el **Project URL** y la **publishable (anon) key** (Project Settings > API).
6. Abrir el proyecto con Live Server (VS Code) o publicarlo en GitHub Pages/Netlify.

## Despliegue
Sitio estático: basta con subir esta carpeta a GitHub Pages o Netlify. No requiere servidor propio.

## Seguridad
Row Level Security activo en todas las tablas: el contenido es de lectura pública, solo el administrador puede crear, editar o eliminar; cada usuario ve únicamente sus resultados. Nunca usar la llave `service_role` en el sitio.

## Aviso
Los textos de salud son orientación general y deben ser validados por un docente o especialista.

## Integrantes
Luis Adrián Anselmo Rangel, Ezequiel Camacho Reyna, Zoe Domínguez Contreras, Victor Ivan Lara Padua, Ana Laura Porfirio Segundo, Alexis Uriel Reyes Reyes, Karen Alejandro Cristino.
Docente: I.S.C. Gregorio Marín Colín.
