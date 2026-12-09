-- Defer constraint checking for INSERT
ROLLBACK;

INSERT INTO "Jugadores" ("nickname", "pais", "created_at")
VALUES
  ('ThundIris', 'España', '2024-06-04'),
  ('Sisqui', 'España', '2014-06-04'),
  ('Rold', 'España', '2022-05-12'),
  ('AndresFN', 'España', '2019-10-25'),
  ('Migre', 'España', '2022-04-23'),
  ('Asimo', 'Japón', '2016-08-22'),
  ('DAC Power', 'España', '2018-03-16'),
  ('Riddles', 'Canada', '2020-01-07'),
  ('MKLeo', 'México', '2015-06-12'),
  ('Coku505', 'España', '2026-06-24'),
  ('Gluttony', 'Francia', '2018-12-30'),
  ('Doramigi', 'Japón', '2019-02-27');
INSERT INTO "Torneo" ("nombre", "fecha_celebracion", "ubicacion", "aforo_maximo", "estado", "created_at")
VALUES
  ('Civic War 47 - Bon Nadal', '2026-12-19', 'Barri Vell, Girona', 32, 'por empezar', '2026-12-19'),
  ('Smash & Chill', '2025-07-12', 'Online', 28, 'empezado', '2026-12-19'),
  ('Kagaribi 16', '2026-11-20', 'Kyoto, Japón', 7000, 'acabado', '2026-10-20');
INSERT INTO "Enfrentamientos" ("Torneo_id", "Ronda", "player_1", "player_2", "ganador")
VALUES
  (1, 'Winners Round 1', 3, 2, 2),
  (2, 'Losers Finals', 1, 7, 1),
  (3, 'Grand Final', 6, 12, 6),
  (2, 'Winners Finals', 10, 5, 5),
  (3, 'Winners Semifinals', 2, 4, 2),
  (1, 'Grand Final', 1, 2, 1),
  (3, 'Losers Semifinals', 1, 3, 3),
  (3, 'Winners top 64', 11, 8, 8),
  (3, 'Losers round 2', 9, 5, 9),
  (1, 'Winners Finals', 2, 10, 2);
INSERT INTO "Personaje" ("nombre")
VALUES
  ('Ryu'),
  ('Ken'),
  ('Samus'),
  ('Dark Samus'),
  ('Wario'),
  ('Sonic'),
  ('Min Min'),
  ('Banjo & Kazooie'),
  ('Terry'),
  ('Joker');
INSERT INTO "Partida" ("Enfrentamiento", "numero_partida", "personaje_player_1_id", "personaje_player_2_id", "Ganador_partida")
VALUES
  (1, 1, 2, 4, 1),
  (1, 2, 1, 3, 2),
  (1, 3, 1, 3, 1),
  (1, 4, 2, 3, 2),
  (1, 5, 2, 3, 1),
  (2, 1, 3, 8, 1),
  (2, 2, 1, 8, 7),
  (2, 3, 1, 8, 1),
  (2, 4, 2, 8, 7),
  (2, 5, 2, 8, 1),
  (3, 1, 1, 7, 12),
  (3, 2, 1, 7, 12),
  (3, 3, 1, 7, 6),
  (3, 4, 1, 7, 6),
  (3, 5, 1, 7, 6),
  (4, 1, 1, 2, 10),
  (4, 2, 1, 2, 10),
  (4, 3, 10, 9, 5),
  (4, 4, 5, 9, 5),
  (4, 5, 4, 9, 5),
  (5, 1, 4, 9, 2),
  (5, 2, 3, 9, 4),
  (5, 3, 3, 2, 2),
  (5, 4, 3, 2, 4),
  (5, 5, 3, 1, 2);
INSERT INTO "Inscripciones" ("Torneo_id", "Jugador_id", "fecha_inscricpion")
VALUES
  (1, 1, '2026-11-27'),
  (1, 2, '2026-11-20'),
  (1, 3, '2026-12-19'),
  (1, 7, '2026-11-30'),
  (1, 10, '2026-12-09'),
  (2, 1, '2025-06-30'),
  (2, 3, '2025-06-25'),
  (2, 7, '2025-06-25'),
  (2, 10, '2025-06-30'),
  (2, 5, '2025-07-10'),
  (3, 1, '2026-10-20'),
  (3, 2, '2026-10-23'),
  (3, 3, '2026-10-20'),
  (3, 4, '2026-10-27'),
  (3, 5, '2026-10-28'),
  (3, 6, '2026-11-06'),
  (3, 7, '2026-11-11'),
  (3, 8, '2026-11-13'),
  (3, 9, '2026-11-16'),
  (3, 10, '2026-10-20'),
  (3, 11, '2026-10-30'),
  (3, 12, '2026-10-23');
