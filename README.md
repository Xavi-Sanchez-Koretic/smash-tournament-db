# smash-tournament-db
Base de datos de prácticas basada en el formato de Torneos de Super Smash Bros Ultimate

#Como preparar la base de datos

1. Primero ejecuta el script entero "01-create-tables.sql", este script crea automáticamente todas las tablas y sus relaciones correspondientes para que los campos funcionen correctamente a la hora de ejecutar consultas.

2. Una vez las tablas están creadas, se ejecuta en la misma terminal de nuestra base de datos el script "02-insert-data.sql", que importará los datos a la base de datos, importará los jugadores, torneos, enfrentamientos, entre otros datos importantes para la base de datos.

3. Una vez hecho eso, nuestra base de datos estará lista totalmente para poderse usar.

#Que decisiones se han tomado

Para diseñar la base de datos, se ha mantenido el formato real de los torneos de Super Smash Bros Ultimate y de como Start.gg (la página oficial de registro para torneos) guarda la información de cada jugador, regsitro y torneo, siguendo los patrones que pedía el enunciado, la base de datos tiene las tablas necesarias y con sus relaciones.

Para diseñar el esquema de la base de datos y prepararla con mayor facilidad, he usado https://dbdiagram.io y con ella he preparado las tablas para usarlas al momento.

