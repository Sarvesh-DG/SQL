SELECT
    CASE
        WHEN MOD(id, 2) = 1 AND id = (SELECT MAX(id) FROM question4)
            THEN id
        WHEN MOD(id, 2) = 1
            THEN id + 1
        WHEN MOD(id, 2) = 0
            THEN id - 1
    END AS id,
    student
FROM question4 ORDER BY id;