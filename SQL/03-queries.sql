#1
ROLLBACK;select * from "Torneo" ORDER BY "fecha_celebracion" DESC;

#2
SELECT j.* FROM "Jugadores" j JOIN "Inscripciones" i ON j."id" = i."Jugador_id" WHERE i."Torneo_id" = 1;

#3
SELECT t.* FROM "Torneo" t JOIN "Inscripciones" i ON t."id" = i."Torneo_id" WHERE i."Jugador_id" = 2;

#4
SELECT
  e."id" AS enfrentamiento_id,
  e."Ronda" AS ronda,
  j1."nickname" AS jugador_1,
  j2."nickname" AS jugador_2,
  jg."nickname" AS ganador
FROM "Enfrentamientos" e
JOIN "Jugadores" j1 ON e."player_1" = j1."id"
JOIN "Jugadores" j2 ON e."player_2" = j2."id"
LEFT JOIN "Jugadores" jg ON e."ganador" = jg."id"
WHERE e."Torneo_id" = 1;

#5
SELECT
  p."numero_partida",
  per1."nombre" AS personaje_jugador_1,
  per2."nombre" AS personaje_jugador_2,
  jg."nickname" AS ganador_partida
FROM "Partida" p
JOIN "Personaje" per1 ON p."personaje_player_1_id" = per1."id"
JOIN "Personaje" per2 ON p."personaje_player_2_id" = per2."id"
JOIN "Jugadores" jg ON p."Ganador_partida" = jg."id"
WHERE p."Enfrentamiento" = 2
ORDER BY p."numero_partida" ASC;

#6
SELECT
  t."id" AS torneo_id,
  t."nombre" AS torneo,
  COUNT(i."Jugador_id") AS total_inscritos
FROM "Torneo" t
LEFT JOIN "Inscripciones" i ON t."id" = i."Torneo_id"
GROUP BY t."id", t."nombre"
ORDER BY t."id" ASC;

#7
SELECT
per."id" AS personaje_id,
per."nombre" AS personaje,
COUNT(*) AS veces_utilizado
FROM(SELECT "personaje_player_1_id" AS personaje_id FROM "Partida"
UNION ALL
SELECT "personaje_player_2_id" AS personaje_id FROM "Partida") usos 
JOIN "Personaje" per ON usos.personaje_id = per."id"
GROUP BY per."id", per."nombre"
ORDER BY veces_utilizado DESC, per."nombre" ASC
LIMIT 5;

#8
SELECT
  j."id" AS jugador_id,
  j."nickname",
  COUNT(e."id") AS enfrentamientos_ganados
FROM "Jugadores" j
LEFT JOIN "Enfrentamientos" e ON j."id" = e."ganador"
GROUP BY j."id", j."nickname"
ORDER BY enfrentamientos_ganados DESC, j."nickname" ASC;

#9
SELECT DISTINCT
  j."id" AS jugador_id,
  j."nickname"
FROM "Jugadores" j
JOIN "Inscripciones" i ON j."id" = i."Jugador_id"
LEFT JOIN "Enfrentamientos" e ON j."id" = e."ganador"
WHERE e."id" IS NULL
ORDER BY j."nickname" ASC;

#10
SELECT
  t."id" AS torneo_id,
  t."nombre" AS torneo,
  t."fecha_celebracion",
  j."nickname" AS ganador_torneo
FROM "Torneo" t
LEFT JOIN "Enfrentamientos" e
  ON t."id" = e."Torneo_id" AND e."Ronda" ILIKE '%grand final%'
LEFT JOIN "Jugadores" j
  ON e."ganador" = j."id"
WHERE t."estado" = 'acabado'
ORDER BY t."fecha_celebracion" DESC;