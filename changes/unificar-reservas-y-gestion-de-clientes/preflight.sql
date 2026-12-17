-- Solo lectura. Ejecutar sobre una copia anterior a V50.
-- Los tres primeros recuentos deben ser cero. No exportar datos personales.
SELECT COUNT(*) AS grupos_dni_duplicado FROM (
    SELECT UPPER(REPLACE(dni, ' ', '')) AS documento
    FROM app_user WHERE dni IS NOT NULL
    GROUP BY UPPER(REPLACE(dni, ' ', '')) HAVING COUNT(*) > 1
) conflictos;

SELECT COUNT(*) AS grupos_correo_duplicado FROM (
    SELECT LOWER(TRIM(email)) AS correo
    FROM app_user WHERE email IS NOT NULL
    GROUP BY LOWER(TRIM(email)) HAVING COUNT(*) > 1
) conflictos;

SELECT COUNT(*) AS perfiles_incompatibles
FROM app_user WHERE role = 'CLIENT_PROFILE'
AND (is_active IS NULL OR is_active <> FALSE OR email IS NOT NULL
     OR password_hash IS NULL OR password_hash <> '!');

-- Guardar recuentos y comparar después. V56 cambia el rol, no el total.
SELECT role, COUNT(*) AS cuentas FROM app_user GROUP BY role;
SELECT COUNT(*) AS total_cuentas FROM app_user;
SELECT COUNT(*) AS total_mascotas FROM customer_pet;
