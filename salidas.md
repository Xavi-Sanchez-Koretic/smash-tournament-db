1. Mostrar Torneos por Fecha (De más nuevo a Más viejo)

comando: ROLLBACKM;select * from "Torneo" ORDER BY "fecha_celebracion" DESC;

Resultado:         ^
 id |          nombre          |  fecha_celebracion  |     ubicacion      | aforo_maximo |   estado    | created_at                                                                                                          
----+--------------------------+---------------------+--------------------+--------------+-------------+---------------------
  1 | Civic War 47 - Bon Nadal | 2026-12-19 00:00:00 | Barri Vell, Girona |           32 | por empezar | 2026-12-19 00:00:00
  3 | Kagaribi 16              | 2026-11-20 00:00:00 | Kyoto, Japón       |         7000 | acabado     | 2026-10-20 00:00:00
  2 | Smash & Chill            | 2025-07-12 00:00:00 | Online             |           28 | empezado    | 2026-12-19 00:00:00

2. Mostrar Todos los Jugadores inscritos en un torneo concreto.

comando: SELECT j.* FROM "Jugadores" j JOIN "Inscripciones" i ON j."id" = i."Jugador_id" WHERE i."Torneo_id" = 1;

Resultado: 
 id | nickname  | nombre |  pais  |created_at                                                                                                                                                                           
----+-----------+--------+--------+---------------------
  1 | ThundIris |        | España | 2024-06-04 00:00:00
  2 | Sisqui    |        | España | 2014-06-04 00:00:00
  3 | Rold      |        | España | 2022-05-12 00:00:00
  7 | DAC Power |        | España | 2018-03-16 00:00:00
 10 | Coku505   |        | España | 2026-06-24 00:00:00

3. Mostrar todos los torneos en los que ha participado un jugador.

comando: SELECT t.* FROM "Torneo" t JOIN "Inscripciones" i ON t."id" = i."Torneo_id" WHERE i."Jugador_id" = 2;

Resultado:  
id |          nombre          |  fecha_celebracion  |     ubicacion      | aforo_maximo |   estado    |     created_at                                                                                                          
----+--------------------------+---------------------+--------------------+--------------+-------------+---------------------
  1 | Civic War 47 - Bon Nadal | 2026-12-19 00:00:00 | Barri Vell, Girona |           32 | por empezar | 2026-12-19 00:00:00
  3 | Kagaribi 16              | 2026-11-20 00:00:00 | Kyoto, Japón       |         7000 | acabado     | 2026-10-20 00:00:00

4. Mostrar los enfrentamientos de un torneo, indicando los dos jugadores y el ganador.

comando: SELECT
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

Resultado:  
enfrentamiento_id |      ronda      | jugador_1 | jugador_2 |  ganador                                                                                                                                                          
-------------------+-----------------+-----------+-----------+-----------
                 6 | Grand Final     | ThundIris | Sisqui    | ThundIris
                10 | Winners Finals  | Sisqui    | Coku505   | Sisqui
                 1 | Winners Round 1 | Rold      | Sisqui    | Sisqui

5. Mostrar todas las partidas de un enfrentamiento con los personajes utilizados

comando: SELECT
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

Resultado:  
numero_partida | personaje_jugador_1 | personaje_jugador_2 | ganador_partida                                                                                                                                                    
----------------+---------------------+---------------------+-----------------
              1 | Samus               | Banjo & Kazooie     | ThundIris
              2 | Ryu                 | Banjo & Kazooie     | DAC Power
              3 | Ryu                 | Banjo & Kazooie     | ThundIris
              4 | Ken                 | Banjo & Kazooie     | DAC Power
              5 | Ken                 | Banjo & Kazooie     | ThundIris

6. Mostrar cuántos jugadores se han inscrito en cada torneo.

comando: SELECT
  t."id" AS torneo_id,
  t."nombre" AS torneo,
  COUNT(i."Jugador_id") AS total_inscritos
FROM "Torneo" t
LEFT JOIN "Inscripciones" i ON t."id" = i."Torneo_id"
GROUP BY t."id", t."nombre"
ORDER BY t."id" ASC;

Resultado: 
torneo_id |          torneo          | total_inscritos                                                                                                                                                                          
-----------+--------------------------+-----------------
         1 | Civic War 47 - Bon Nadal |               5
         2 | Smash & Chill            |               5
         3 | Kagaribi 16              |              12

7. Mostrar los 5 personajes más utilizados en todas las partidas.

comando: SELECT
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

Resultado:
 personaje_id |    personaje    | veces_utilizado                                                                                                                                                                                
--------------+-----------------+-----------------
            1 | Ryu             |              12
            2 | Ken             |               9
            3 | Samus           |               9
            8 | Banjo & Kazooie |               5
            7 | Min Min         |               5

8. Mostrar cuántos enfrentamientos ha ganado cada Jugador.

comando: SELECT
  j."id" AS jugador_id,
  j."nickname",
  COUNT(e."id") AS enfrentamientos_ganados
FROM "Jugadores" j
LEFT JOIN "Enfrentamientos" e ON j."id" = e."ganador"
GROUP BY j."id", j."nickname"
ORDER BY enfrentamientos_ganados DESC, j."nickname" ASC;

Resultado:
 jugador_id | nickname  | enfrentamientos_ganados                                                                                                                                                                                
------------+-----------+-------------------------
          2 | Sisqui    |                       3
          1 | ThundIris |                       2
          6 | Asimo     |                       1
          5 | Migre     |                       1
          9 | MKLeo     |                       1
          8 | Riddles   |                       1
          3 | Rold      |                       1
          4 | AndresFN  |                       0
         10 | Coku505   |                       0
          7 | DAC Power |                       0
         12 | Doramigi  |                       0
         11 | Gluttony  |                       0

9. Mostrar los jugadores que han participado en algún torneo pero nunca han ganado un enfrentamiento.

comando: SELECT DISTINCT
  j."id" AS jugador_id,
  j."nickname"
FROM "Jugadores" j
JOIN "Inscripciones" i ON j."id" = i."Jugador_id"
LEFT JOIN "Enfrentamientos" e ON j."id" = e."ganador"
WHERE e."id" IS NULL
ORDER BY j."nickname" ASC;

Resultado:
 jugador_id | nickname                                                                                                                                                                                                           
------------+-----------
          4 | AndresFN
         10 | Coku505
          7 | DAC Power
         12 | Doramigi
         11 | Gluttony
         
10. Mostrar el ganador de cada torneo finalizado

comando: SELECT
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

Resultado: 
 torneo_id |   torneo    |  fecha_celebracion  | ganador_torneo                                                                                                                                                                  
-----------+-------------+---------------------+----------------
         3 | Kagaribi 16 | 2026-11-20 00:00:00 | Asimo