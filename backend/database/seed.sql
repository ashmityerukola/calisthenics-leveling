-- Skills
-- XP: reps = difficulty^2, seconds = ceil(difficulty^2 / 5)
INSERT INTO skills (name, category, difficulty, xp_value, measure) VALUES
    -- Pull
    ('Dead Hang',                      'pull',    1,  1, 'seconds'),
    ('Scapular Pull-up',               'pull',    1,  1, 'reps'),
    ('Negative Pull-up',               'pull',    2,  4, 'reps'),
    ('Pull-up',                        'pull',    3,  9, 'reps'),
    ('Chest-to-Bar Pull-up',           'pull',    5, 25, 'reps'),
    ('Muscle-up',                      'pull',    8, 64, 'reps'),
    -- Push
    ('Push-up',                        'push',    1,  1, 'reps'),
    ('Dip',                            'push',    3,  9, 'reps'),
    ('Straight Bar Dip',               'push',    4, 16, 'reps'),
    ('Pike Push-up',                   'push',    3,  9, 'reps'),
    ('Elevated Pike Push-up',          'push',    4, 16, 'reps'),
    ('Wall Handstand Push-up',         'push',    6, 36, 'reps'),
    ('Freestanding Handstand Push-up', 'push',    9, 81, 'reps'),
    -- Balance
    ('Frog Stand',                     'balance', 2,  1, 'seconds'),
    ('Wall Handstand',                 'balance', 3,  2, 'seconds'),
    ('Freestanding Handstand',         'balance', 7, 10, 'seconds'),
    -- Core
    ('Plank',                          'core',    1,  1, 'seconds'),
    ('Hanging Knee Raise',             'core',    2,  4, 'reps'),
    ('Tuck L-sit',                     'core',    3,  2, 'seconds'),
    ('L-sit',                          'core',    5,  5, 'seconds'),
    -- Flag
    ('Side Plank',                     'flag',    2,  1, 'seconds'),
    ('Tuck Flag',                      'flag',    6,  8, 'seconds'),
    ('Straddle Flag',                  'flag',    8, 13, 'seconds'),
    ('Human Flag',                     'flag',   10, 20, 'seconds');

-- Prerequisites: (skill, requires)
INSERT INTO skill_prerequisites (skill_id, prerequisite_id)
SELECT s.id, p.id
FROM (VALUES
    ('Scapular Pull-up',               'Dead Hang'),
    ('Negative Pull-up',               'Scapular Pull-up'),
    ('Pull-up',                        'Negative Pull-up'),
    ('Chest-to-Bar Pull-up',           'Pull-up'),
    ('Muscle-up',                      'Chest-to-Bar Pull-up'),
    ('Muscle-up',                      'Straight Bar Dip'),
    ('Dip',                            'Push-up'),
    ('Straight Bar Dip',               'Dip'),
    ('Pike Push-up',                   'Push-up'),
    ('Elevated Pike Push-up',          'Pike Push-up'),
    ('Wall Handstand Push-up',         'Elevated Pike Push-up'),
    ('Wall Handstand Push-up',         'Wall Handstand'),
    ('Freestanding Handstand Push-up', 'Wall Handstand Push-up'),
    ('Freestanding Handstand Push-up', 'Freestanding Handstand'),
    ('Frog Stand',                     'Push-up'),
    ('Wall Handstand',                 'Pike Push-up'),
    ('Freestanding Handstand',         'Wall Handstand'),
    ('Freestanding Handstand',         'Frog Stand'),
    ('Hanging Knee Raise',             'Dead Hang'),
    ('Tuck L-sit',                     'Plank'),
    ('Tuck L-sit',                     'Dip'),
    ('L-sit',                          'Tuck L-sit'),
    ('L-sit',                          'Hanging Knee Raise'),
    ('Side Plank',                     'Plank'),
    ('Tuck Flag',                      'Side Plank'),
    ('Tuck Flag',                      'Pull-up'),
    ('Tuck Flag',                      'Wall Handstand'),
    ('Straddle Flag',                  'Tuck Flag'),
    ('Human Flag',                     'Straddle Flag')
) AS pairs(skill_name, prereq_name)
JOIN skills s ON s.name = pairs.skill_name
JOIN skills p ON p.name = pairs.prereq_name;