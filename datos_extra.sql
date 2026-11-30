-- EJECUTAR UNA SOLA VEZ en Supabase > SQL Editor > Run
-- Parte 1: estadísticas oficiales (INEGI / COESPO Edomex)
insert into estadistica (titulo, valor, descripcion, fuente, anio) values
('Nacimientos de madres adolescentes en Villa Victoria', '402', 'Nacimientos registrados de madres de 10 a 19 años (7 menores de 15 y 395 de 15 a 19).', 'COESPO Edomex con base en INEGI, Estadística de Nacimientos Registrados', 2023),
('Porcentaje del total de nacimientos', '17.75%', 'De cada 100 nacimientos registrados en Villa Victoria, casi 18 fueron de madres adolescentes.', 'COESPO Edomex con base en INEGI', 2023),
('Nacimientos de madres adolescentes en Villa Victoria', '424', 'Nacimientos registrados de madres de 10 a 19 años (3 menores de 15 y 421 de 15 a 19).', 'COESPO Edomex con base en INEGI', 2020),
('Porcentaje del total de nacimientos', '18.56%', 'Proporción de nacimientos de madres adolescentes en Villa Victoria.', 'COESPO Edomex con base en INEGI', 2020),
('Madres adolescentes en unión libre (Estado de México)', '66.99%', 'Variable social: la mayoría de las madres adolescentes del estado vivía en unión libre; 26.56% era soltera y 4.88% casada.', 'COESPO Edomex con base en INEGI', 2023),
('Nacimientos de madres de 10 a 17 años en México', '85,357', 'Dato nacional. El Estado de México concentra el mayor número de nacimientos de madres adolescentes del país (9,833).', 'INEGI, Estadística de Nacimientos Registrados', 2025),
('Variable geográfica: zona rural', 'Rural', 'Villa Victoria es atendido por unidades médicas rurales IMSS Bienestar en San Luis, Santa Isabel del Monte, Turcio, Loma de San José y San Diego Suchitepec.', 'IMSS, Directorio de instalaciones', 2026);

-- Parte 2: chat más inteligente (sinónimos separados por comas)
update tema_chat set palabra_clave = 'condon,preservativo,profilactico' where palabra_clave = 'condón';
update tema_chat set palabra_clave = 'pastilla,emergencia,postcoital,dia siguiente' where palabra_clave = 'pastilla';
update tema_chat set palabra_clave = 'retraso,retrase,embaraz,no me baja,prueba de embarazo,estoy embarazada' where palabra_clave = 'retraso';
update tema_chat set palabra_clave = 'its,ets,infeccion,vih,sida,herpes,sifilis,gonorrea,vph' where palabra_clave = 'its';
update tema_chat set palabra_clave = 'miedo,familia,mis papas,mi mama,mi papa,padres,verguenza,regano' where palabra_clave = 'miedo';
update tema_chat set palabra_clave = 'anticonceptiv,metodo,implante,diu,inyeccion,parche,cuidarme' where palabra_clave = 'anticonceptivo';
update tema_chat set palabra_clave = 'ayuda,crisis,triste,deprim,suicid,violencia,abuso,peligro' where palabra_clave = 'ayuda';

insert into tema_chat (palabra_clave, respuesta) values
('primera vez,primera relacion,virgen', 'Puede haber embarazo desde la primera relación sexual. Usar condón y conocer otros métodos anticonceptivos te protege. Un profesional de salud puede orientarte sin juzgarte.'),
('escuela,estudiar,estudios,abandonar,prepa,cecytem', 'Un embarazo no tiene por qué cerrar tus metas. Habla con un adulto de confianza y con tu plantel, y acude a un centro de salud para tu atención y orientación. En la sección Pide apoyo puedes dejar tu solicitud.'),
('derecho,confidencial,menor de edad,sin permiso', 'Las y los adolescentes tienen derecho a recibir información y orientación en salud sexual y reproductiva con respeto y confidencialidad. Mira la sección Normativa para más detalles.'),
('donde,clinica,hospital,centro de salud,atencion medica,imss', 'Puedes acudir a un centro de salud o a una unidad médica IMSS Bienestar de Villa Victoria. Consulta la sección Centros de salud para ver el mapa y las ubicaciones.'),
('hola,buenas,buenos dias,buenas tardes,buenas noches,que tal', '¡Hola! Puedes preguntarme sobre condón, pastilla de emergencia, retraso o embarazo, ITS, métodos anticonceptivos, tus derechos o si tienes miedo. Todo es anónimo.'),
('gracias,adios,bye', 'Con gusto. Recuerda que si necesitas hablar con alguien, la Línea de la Vida es el 800 911 2000.');
