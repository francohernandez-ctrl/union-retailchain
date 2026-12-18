# RetailChain - UNION y UNION ALL

## Objetivo

El objetivo de esta actividad es aprender a combinar
información de dos sucursales utilizando UNION y UNION ALL.

La empresa RetailChain necesita conocer los productos
que comercializa y revisar los registros de inventario
de ambas sucursales.

## Consulta 1: UNION

### ¿Cuántas filas devuelve?

La consulta devuelve 11 filas.

Utilicé UNION porque necesito obtener un catálogo
unificado de productos sin registros duplicados.

Las sucursales tienen 14 registros en total,
pero los productos 103, 104 y 106 aparecen
en ambas sucursales.

Como seleccioné el código, nombre y categoría,
UNION elimina esas tres repeticiones.

La Webcam aparece con dos códigos diferentes,
107 y 111, por lo que ambos registros se conservan.

## Consulta 2: UNION ALL

### ¿Cuántas filas devuelve?

La consulta devuelve 14 filas.

Utilicé UNION ALL porque necesito conservar
todos los registros de inventario.

La Sucursal Norte tiene 7 registros y
la Sucursal Sur tiene otros 7.

UNION ALL permite mantener los registros
de ambas sucursales, incluso cuando un
producto está presente en las dos.

También agregué una columna para identificar
a qué sucursal pertenece cada registro.

## ¿Por qué UNION ALL es más eficiente?

UNION ALL generalmente es más eficiente porque
combina los resultados sin buscar duplicados.

En cambio, UNION necesita realizar una operación
adicional para identificar y eliminar filas repetidas.

Esta operación puede consumir más recursos
cuando trabajamos con grandes cantidades de datos.

## ¿Cuándo utilizaría cada uno?

Utilizaría UNION cuando necesito combinar
dos listas de clientes y obtener una sola lista
sin registros repetidos.

También podría utilizarlo para unificar códigos
de proveedores registrados en distintos sistemas.

Utilizaría UNION ALL cuando necesito combinar
las ventas diarias de varias sucursales sin
perder ninguna transacción.

Otro ejemplo sería reunir registros de asistencia
de empleados de diferentes establecimientos,
conservando todos los movimientos.

## ¿Qué pasa si las columnas no coinciden?

Para utilizar UNION o UNION ALL, ambas consultas
deben tener la misma cantidad de columnas.

Además, las columnas correspondientes deben
tener tipos de datos compatibles.

Si una consulta devuelve cuatro columnas y
la otra solamente tres, SQL genera un error.

También puede producirse un error cuando los
tipos de datos no se pueden convertir entre sí.

Por eso es importante mantener el mismo orden
y una estructura compatible en ambas consultas.

## Conclusión

Esta actividad me permitió comprender la diferencia
entre UNION y UNION ALL.

Aprendí que UNION elimina filas duplicadas,
mientras que UNION ALL conserva todos los registros.

También entendí que la elección depende de
la información que necesita analizar la empresa.

Para obtener un catálogo sin duplicados usaría UNION,
mientras que para revisar todos los registros
de inventario utilizaría UNION ALL.
