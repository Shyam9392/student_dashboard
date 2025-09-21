SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    AVG(m.marks_obtained) AS average_mark,
    CASE
        WHEN AVG(m.marks_obtained) >= 90 THEN 'A'
        WHEN AVG(m.marks_obtained) >= 80 THEN 'B'
        WHEN AVG(m.marks_obtained) >= 70 THEN 'C'
        WHEN AVG(m.marks_obtained) >= 60 THEN 'D'
        ELSE 'F'
    END AS grade
FROM
    students s
JOIN
    marks m ON s.student_id = m.student_id
GROUP BY
    s.student_id, s.first_name, s.last_name;