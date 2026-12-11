--1)HOW MANY EMPLOYEES IN EACH DEPARTMENT ?

SELECT 
d.departmentname AS department, 
COUNT('employeeid') AS employee_count
FROM departments d 
LEFT JOIN employees e
          ON d.departmentid=e.departmentid
GROUP BY d.departmentid,d.departmentname
ORDER BY employee_count;


--2)SALARY ALLOCATED TO EACH DEPARTMENT?

SELECT 
d.departmentname AS department_name,
SUM(e.salary) AS total_salary
FROM departments d 
LEFT JOIN employees e
           ON d.departmentid=e.departmentid
GROUP BY d.departmentname
ORDER BY total_salary DESC;


--3)HOW MANY PRESENT AND ABSENT OF EACH EMPLOYEE?

SELECT 
CONCAT(e.firstname,' ',e.lastname) as employee_name,
SUM(CASE WHEN a.status='Present' THEN 1 ELSE 0 END  ) AS present_days,
SUM(CASE WHEN a.status='Absent' THEN 1 ELSE 0 END  ) AS absent_days
FROM employees e
LEFT JOIN attendance a
           ON e.employeeid=a.employeeid 
GROUP BY e.employeeid
ORDER BY e.employeeid; 


--4)DEPARTMENT WISE PRESENT AND ABSENTEES

SELECT
d.departmentname,
SUM(CASE WHEN a.status='Present' THEN 1 ELSE 0 END  ) AS present_days,
SUM(CASE WHEN a.status='Absent' THEN 1 ELSE 0 END  ) AS absent_days
FROM departments d  
LEFT JOIN  employees e 
      ON d.departmentid=e.departmentid 
left join attendance a
      ON e.employeeid=a.employeeid
GROUP BY d.departmentid,d.departmentname
ORDER BY d.departmentid;


--5)EMPLOYEE WHO HAS HIGHEST PAY

SELECT 
CONCAT(firstname, ' ',lastname) AS employee_name ,
SUM(salary) AS employee_salary
FROM employees 
GROUP BY employeeid
ORDER BY employee_salary DESC LIMIT 1;


--6)FINDING ABSENT ON PARTICULAR DATE

SELECT 
e.employeeid,
e.firstname,
a.attendancedate,
a.status
FROM attendance a 
LEFT JOIN employees e
          ON a.employeeid=e.employeeid
WHERE  a.attendancedate='2026-12-09'::date 
AND status='Absent'


















