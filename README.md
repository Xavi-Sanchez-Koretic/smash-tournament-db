# smash-tournament-db
Base de datos de prácticas basada en el formato de Torneos de Super Smash Bros Ultimate

#Como preparar la base de datos

1. Primero ejecuta el script entero "01-create-tables.sql", este script crea automáticamente todas las tablas y sus relaciones correspondientes para que los campos funcionen correctamente a la hora de ejecutar consultas.

2. Una vez las tablas están creadas, se ejecuta en la misma terminal de nuestra base de datos el script "02-insert-data.sql", que importará los datos a la base de datos, importará los jugadores, torneos, enfrentamientos, entre otros datos importantes para la base de datos.

3. Una vez hecho eso, nuestra base de datos estará lista totalmente para poderse usar.

#Que decisiones se han tomado

Para diseñar la base de datos, se ha mantenido el formato real de los torneos de Super Smash Bros Ultimate y de como Start.gg (la página oficial de registro para torneos) guarda la información de cada jugador, regsitro y torneo, siguendo los patrones que pedía el enunciado, la base de datos tiene las tablas necesarias y con sus relaciones.

Para diseñar el esquema de la base de datos y prepararla con mayor facilidad, he usado https://dbdiagram.io y con ella he preparado las tablas para usarlas al momento.

#Preguntas del desarollador

• ¿Una inscripción pertenece al jugador, al torneo o a ambos?

Pertenece tanto como al jugador, como al torneo, debido a que el torneo guarda todos los participantes, y el jugador guarda a que torneos va.

• Si dos jugadores se enfrentan tres veces en diferentes torneos, ¿cómo distingues esos
enfrentamientos?

Primero, por el identificador de torneo en la tabla Enfrentamientos, y además, porque en cada enfrentamiento está la ronda a la que pertence (Finales, Semis, Top 8, etc)

• ¿Dónde debería guardarse el personaje utilizado en una partida?

Se debe guardar en una tabla aparte para la partida, dentro de enfrentamiento estaría lo que es el set, osea que ronda és, quienes juegan y quién gana, y luego en la tabla de partida, se guardan las partidas jugadas, ya sean 2, 3 o las que hagan falta, esta tabla "Partida" nos permite almacenar a que enfrentamiento hace referencia, que número de partida es, que personaje a llevado cada jugador y quién ha ganado cada partida.

• ¿Es necesario almacenar todos los datos calculados o pueden obtenerse mediante consultas?

Pueden obtenerse mediante consultas, porque a veces guardar datos de consultas en la base de datos podría sobrecargarla y ocupar más espacio del que nos gustaría en la base de datos, por ende, los obtenemos por consultas.

• ¿Qué diferencia hay entre ganar una partida, ganar un enfrentamiento y ganar un torneo?

La diferencia es que ganar una partida y ganar un enfrentamiento, es que ganar una partida es solo ganar una ronda, y para ganar un enfrentamiento dependes de ganar un máximo de veces (por ejemplo para al mejor de 3, tienes que ganar 2 partidas, y para el mejor de 5 tienes que ganar 3), y luego de ganar un enfrentamiento a un torneo, la diferencia más grande es la ronda en la que estás, y que solo quede un jugador en pie, en este caso el ganador. 

#Fase 5. Soluciones a problemas de información.

1. Un jugador intenta inscribirse dos veces en el mismo torneo.

Solución: ALTER TABLE "Inscripciones"
ADD CONSTRAINT uq_inscripcion_torneo_jugador UNIQUE ("Torneo_id", "Jugador_id");

2. Alguien intenta crear una partida utilizando un personaje que no existe.

Si intentas insertar una partida con un id de personaje que no está en "Personaje", PostgreSQL lanzará un error de violación de clave foránea (foreign key constraint). Asegúrate de que el "Personaje" existe antes de crear datos.

3. Un organizador intenta borrar un jugador que ya tiene resultados registrados.
 
Las columnas "player_1", "player_2" y "ganador" de "Enfrentamientos", así como "Ganador_partida" de "Partida", referencian a "Jugadores" ("id") sin ON DELETE CASCADE y por eso no se borrarán.

DELETE FROM "Jugadores" WHERE "id" = ... sobre un jugador con enfrentamientos o partidas asociadas, PostgreSQL bloqueará el borrado por violación de clave foránea. Si en algún momento quisieras permitir borrarlo manteniendo historial o anulando referencias, tendrías que definir la regla de borrado (ON DELETE RESTRICT explícito, SET NULL en columnas opcionales o desactivar/archivar el jugador en vez de borrarlo).

4. Se intenta registrar un enfrentamiento entre un jugador y él mismo.

Solución: 
ALTER TABLE "Enfrentamientos"
ADD CONSTRAINT chk_jugadores_distintos CHECK ("player_1" <> "player_2");

5.Se introduce un resultado en el que un jugador gana tres partidas en un enfrentamiento al mejor de
tres.

Solución: CREATE OR REPLACE FUNCTION validar_bo3_partida()
RETURNS TRIGGER AS $$
DECLARE
  total_partidas INTEGER;
  victorias_ganador INTEGER;
BEGIN
  SELECT COUNT(*)
  INTO total_partidas
  FROM "Partida"
  WHERE "Enfrentamiento" = NEW."Enfrentamiento"
    AND ("personaje_player_1_id" IS NOT NULL);

  IF total_partidas >= 3 THEN
    RAISE EXCEPTION 'Un enfrentamiento Bo3 no puede tener más de 3 partidas';
  END IF;

  SELECT COUNT(*)
  INTO victorias_ganador
  FROM "Partida"
  WHERE "Enfrentamiento" = NEW."Enfrentamiento"
    AND "Ganador_partida" = NEW."Ganador_partida";

  IF victorias_ganador >= 2 THEN
    RAISE EXCEPTION 'En un Bo3 un jugador no puede ganar más de 2 partidas';
  END IF;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_validar_bo3_partida
BEFORE INSERT ON "Partida"
FOR EACH ROW
EXECUTE FUNCTION validar_bo3_partida();
