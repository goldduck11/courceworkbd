with recursive employeehierarchy as (
    select e.employeeid, e.name, e.managerid, e.departmentid, e.roleid
    from employees as e
    where roleid = 1

    union

    select e.employeeid, e.name, e.managerid, e.departmentid, e.roleid
    from employees as e
             INNER JOIN employeehierarchy eh ON e.managerid = eh.employeeid
),

SubordinatesCount AS (
   SELECT
       managerid,
       COUNT(*) AS TotalSubordinates
   FROM employeehierarchy
   GROUP BY managerid
)

select eh.employeeid as EmployeeID,
       eh.name as EmployeeName,
       eh.managerid as ManagerID,
       d.departmentname as DepartmentName,
       r.rolename as RoleName,
       string_agg(DISTINCT p.projectname, ', ') AS ProjectNames,
       string_agg(DISTINCT t.taskname, ', ') AS TaskNames,
       sc.TotalSubordinates
from employeehierarchy eh
         LEFT JOIN departments d ON eh.departmentid = d.departmentid
         LEFT JOIN roles r ON eh.roleid = r.roleid
         LEFT JOIN projects p ON d.departmentid = p.departmentid
         LEFT JOIN tasks t ON eh.employeeid = t.assignedto
         LEFT JOIN SubordinatesCount sc on sc.managerid = eh.employeeid
GROUP BY eh.employeeid, eh.name, eh.managerid, d.departmentname, r.rolename, sc.TotalSubordinates
HAVING sc.TotalSubordinates > 0;