drop PROCEDURE IF EXISTS getNthHighestSalary
DELIMITER //
Create PROCEDURE getNthHighestSalary(IN N INT)
BEGIN
    DECLARE offset_val INT;
    SET offset_val=n-1;
    SELECT(
        Select distinct(salary) from question2 ORDER BY salary limit 1 OFFSET offset_val
    )as nth_highest_salary;
END//
DELIMITER ;
CALL getNthHighestSalary(2);