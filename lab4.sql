select * from EMPLOYEES where salary>8000;

select * from employees where hire_date > DATE '2005-01-01';

select * from employees where DEPARTMENT_ID = 50 or  DEPARTMENT_ID = 80;

select * from employees where salary BETWEEN 5000 and 12000;

select * from employees where COMMISSION_PCT is null;

select * from employees where FIRST_NAME like 'S%';

select * from employees where FIRST_NAME like '%n';

select * from employees where FIRST_NAME like '%ar%';

select * from employees where length(first_name) = 5;

select * from employees where first_name like 'A%' and first_name like '%a';

select * from employees where salary >10000 and DEPARTMENT_ID = 90;

select * from employees where salary > 10000 or department_id = 90;

select * from employees where salary > 7000;

select * from employees where department_id in (50,80) and salary >6000;

select * from employees where salary <15000 and department_id != 100;

select first_name,last_name, Date '2026-2-13' - hire_date as working_days from employees;

select first_name,last_name,hire_date, add_months(hire_date,3) as probation_date from employees;

SELECT TRUNC(SYSDATE) AS today_date
FROM dual;

SELECT first_name, last_name, hire_date,
       EXTRACT(YEAR FROM hire_date)  AS hire_year,
       EXTRACT(MONTH FROM hire_date) AS hire_month,
       EXTRACT(DAY FROM hire_date)   AS hire_day
FROM employees;

select Date '2026-02-10' - date '2026-02-01' as days from dual;

SELECT NULLIF(50, 50) AS result
FROM dual;

SELECT COALESCE(NULL, NULL, 100, 200) AS result
FROM dual;

select first_name, last_name , nvl(COMMISSION_PCT,0) as COMMISSION_PCT from employees;

SELECT NVL(NULL, 500) AS result
FROM dual;

SELECT first_name, TO_CHAR(salary, '$999,999,999') AS salary FROM employees;