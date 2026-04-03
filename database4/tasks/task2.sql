WITH RECURSIVE EmployeeHierarchy AS (
    SELECT
        EmployeeID,
        Name,
        ManagerID,
        DepartmentID,
        RoleID
    FROM Employees
    WHERE EmployeeID = 1

    UNION ALL

    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    INNER JOIN EmployeeHierarchy eh ON e.ManagerID = eh.EmployeeID
),
DirectSubordinates AS (
    SELECT
        ManagerID,
        COUNT(*) AS TotalSubordinates
    FROM Employees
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
        STRING_AGG(DISTINCT t.TaskName, ', ' ORDER BY t.TaskName) AS TaskNames,
        COUNT(DISTINCT t.TaskID) AS TotalTasks
    FROM Tasks t
    GROUP BY AssignedTo
)
SELECT
    eh.EmployeeID,
    eh.Name AS EmployeeName,
    eh.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pa.ProjectNames,
    ta.TaskNames,
    COALESCE(ta.TotalTasks, 0) AS TotalTasks,
    COALESCE(ds.TotalSubordinates, 0) AS TotalSubordinates
FROM EmployeeHierarchy eh
LEFT JOIN Departments d ON eh.DepartmentID = d.DepartmentID
LEFT JOIN Roles r ON eh.RoleID = r.RoleID
LEFT JOIN ProjectAgg pa ON eh.EmployeeID = pa.EmployeeID
LEFT JOIN TaskAgg ta ON eh.EmployeeID = ta.EmployeeID
LEFT JOIN DirectSubordinates ds ON eh.EmployeeID = ds.ManagerID
ORDER BY eh.Name;