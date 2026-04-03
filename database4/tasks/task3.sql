WITH RECURSIVE SubordinateCount AS (
    SELECT
        EmployeeID,
        ManagerID,
        1 AS level
    FROM Employees

    UNION ALL

    SELECT
        e.EmployeeID,
        sc.ManagerID,
        sc.level + 1
    FROM Employees e
    INNER JOIN SubordinateCount sc ON e.ManagerID = sc.EmployeeID
),
AllSubordinates AS (
    SELECT
        ManagerID,
        COUNT(DISTINCT EmployeeID) AS TotalSubordinates
    FROM SubordinateCount
    WHERE ManagerID IS NOT NULL
    GROUP BY ManagerID
),
ProjectAgg AS (
    SELECT
        e.EmployeeID,
        STRING_AGG(DISTINCT p.ProjectName, ', ' ORDER BY p.ProjectName) AS ProjectNames
    FROM Employees e
    LEFT JOIN Projects p ON e.DepartmentID = p.DepartmentID
    GROUP BY e.EmployeeID
),
TaskAgg AS (
    SELECT
        AssignedTo AS EmployeeID,
        STRING_AGG(DISTINCT t.TaskName, ', ' ORDER BY t.TaskName) AS TaskNames
    FROM Tasks t
    GROUP BY AssignedTo
)
SELECT
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pa.ProjectNames,
    ta.TaskNames,
    COALESCE(ast.TotalSubordinates, 0) AS TotalSubordinates
FROM Employees e
JOIN Roles r ON e.RoleID = r.RoleID
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN ProjectAgg pa ON e.EmployeeID = pa.EmployeeID
LEFT JOIN TaskAgg ta ON e.EmployeeID = ta.EmployeeID
LEFT JOIN AllSubordinates ast ON e.EmployeeID = ast.ManagerID
WHERE r.RoleName = 'Менеджер'
    AND COALESCE(ast.TotalSubordinates, 0) > 0
ORDER BY e.EmployeeID;