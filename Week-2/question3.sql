/*
---------------------------------------------------------
Q3. CREATING A STORED PROCEDURE TO CALCULATE
EMPLOYEE SALARY HISTORY
---------------------------------------------------------

In an organization, employee salaries may change several
times because of promotions, annual increments, role
changes, or performance-based revisions.


The salary history table could contain:

    - Change ID
    - Employee ID
    - Previous Salary
    - New Salary
    - Effective Date

I would create a STORED PROCEDURE that retrieves the
salary history of employees from this table.

The procedure can accept an employee ID as an input
parameter when we need to view the salary history of
a particular employee.


*/
delimiter //
create PROCEDURE emp_history(IN id int)
BEGIN
        SELECT
        e.employee_id,
        e.name,
        e.department,
        s.effective_date,
        s.salary,
        s.reason
        from q3_employees e 
        join 
        q3_salary_changes s   
        on 
        e.employee_id=s.employee_id
        where e.employee_id=id
        order by s.effective_date asc;
END //

delimiter ;

call emp_history(1);