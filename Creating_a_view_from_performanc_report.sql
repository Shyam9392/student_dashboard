CREATE VIEW student_performance_report AS
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    AVG(m.marks_obtained) AS average_mark,
    (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.attendance_id)) AS attendance_percentage
FROM
    students s
LEFT JOIN
    marks m ON s.student_id = m.student_id
LEFT JOIN
    attendance a ON s.student_id = a.student_id 
GROUP BY
    s.student_id, s.first_name, s.last_name;