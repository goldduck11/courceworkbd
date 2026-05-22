WITH RECURSIVE employeehierarchy AS (

    SELECT e.employeeid, e.name, e.managerid, e.departmentid, e.roleid
    FROM employees e
    WHERE employeeid = 1

    UNION

    SELECT e.employeeid, e.name, e.managerid, e.departmentid, e.roleid
    FROM employees e
        INNER JOIN employeehierarchy eh ON e.managerid = eh.employeeid
)


SELECT 
    eh.employeeid as EmployeeID, 
    eh.name as EmployeeName, 
	eh.managerid as ManagerID,
    d.departmentname as DepartmentName, 
    r.rolename as RoleName,
    string_agg(DISTINCT p.projectname, ', ') AS ProjectNames,
    string_agg(DISTINCT t.taskname, ', ') AS TaskNames,
	count(t.taskname) as TotalTasks,
	(
        SELECT count(*)
        FROM employees sub
        WHERE sub.ManagerID = eh.EmployeeID
    ) AS TotalSubordinates
FROM employeehierarchy eh
	LEFT JOIN departments d ON eh.departmentid = d.departmentid
	LEFT JOIN roles r       ON eh.roleid = r.roleid
	LEFT JOIN projects p    ON d.departmentid = p.departmentid
	LEFT JOIN tasks t       ON eh.employeeid = t.assignedto
GROUP BY eh.employeeid, eh.name, eh.managerid, d.departmentname, r.rolename;