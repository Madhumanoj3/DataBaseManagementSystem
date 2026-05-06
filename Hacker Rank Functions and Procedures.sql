HackerRank

1.

SQL> create or replace procedure show_employee_details
  2  is
  3  begin
  4  for r in (select emp_id,name,role_id,joindate,salary from employee)
  5  loop
  6  dbms_output.put_line(r.emp_id||' '||r.name||' '||
  7                       r.role_id||' '||r.joindate||' '||r.salary);
  8  end loop;
  9  end;
 10  /

Procedure created.

SQL> exec show_employee_details;
101 manoj 1 12-FEB-26 49010
102 david 2 12-FEB-26 35010
103 praveen 3 14-FEB-26 22010
105 madhu 2 20-FEB-26 31010
106 kabes 6 22-FEB-26 34010
107 hari 4 26-FEB-26 31010
108 gobson 5 26-FEB-26 40010
110 arikaran 2
111 nandish   37010
104 arun   52010
112 nandish 3
300 raja   22010
113 nandish 3 17-MAR-26
201 staff 12 5 01-APR-26

PL/SQL procedure successfully completed.

2.
SQL> create or replace function show_job_titles
  2  return sys_refcursor
  3  is
  4  c sys_refcursor;
  5  begin
  6  open c for
  7  select distinct role_name from role;
  8
  9  return c;
 10  end;
 11  /

Function created.

SQL> declare
  2  c sys_refcursor;
  3  v_role role.role_name%type;
  4  begin
  5  c := show_job_titles;
  6
  7  dbms_output.put_line('job titles:');
  8
  9  loop
 10  fetch c into v_role;
 11  exit when c%notfound;
 12  dbms_output.put_line(v_role);
 13  end loop;
 14
 15  close c;
 16  end;
 17  /
job titles:
manager
Cashier
Seller
sweeper
owner
temporary
attender

PL/SQL procedure successfully completed.

3.
SQL> create or replace procedure highest_salary
  2  is
  3  cursor c1 is select distinct role_id from employee;
  4  v_role employee.role_id%type;
  5  v_max number;
  6  begin
  7  open c1;
  8  loop
  9  fetch c1 into v_role;
 10  exit when c1%notfound;
 11  select max(salary) into v_max
 12  from employee where role_id=v_role;
 13  dbms_output.put_line('role:'||v_role||' max:'||v_max);
 14  end loop;
 15  close c1;
 16  end;
 17  /

Procedure created.

SQL> exec highest_salary;
role:1 max:49010
role:2 max:35010
role:3 max:22010
role:6 max:34010
role:4 max:31010
role:5 max:40010

PL/SQL procedure successfully completed.

4.
SQL> create or replace function avg_salary_job
  2  return sys_refcursor
  3  is
  4  c sys_refcursor;
  5  begin
  6  open c for
  7  select role_id,avg(salary) from employee
  8  group by role_id;
  9
 10  return c;
 11  end;
 12  /

Function created.

SQL> declare
  2  c sys_refcursor;
  3  v_role number;
  4  v_avg number;
  5  begin
  6  c := avg_salary_job;
  7
  8  loop
  9  fetch c into v_role,v_avg;
 10  exit when c%notfound;
 11  dbms_output.put_line(v_role||' '||v_avg);
 12  end loop;
 13
 14  close c;
 15  end;
 16  /
1 49010
2 33010
3 22010
6 34010
4 31010
5 40010

PL/SQL procedure successfully completed.

5.
SQL> create or replace procedure max_emp_dept
  2  is
  3  v_role number;
  4  begin
  5  select role_id into v_role
  6  from (
  7  select role_id,count(*) c
  8  from employee
  9  group by role_id
 10  order by c desc
 11  )
 12  where rownum=1;
 13
 14  dbms_output.put_line('max dept:'||v_role);
 15  end;
 16  /

Procedure created.

SQL> exec max_emp_dept;
max dept:2

PL/SQL procedure successfully completed.

6.

SQL> create or replace function below_avg_arun
  2  return sys_refcursor
  3  is
  4  c sys_refcursor;
  5  begin
  6
  7  open c for
  8  select *
  9  from employee
 10  where salary is not null
 11  and salary <
 12  (
 13  select avg(salary)
 14  from employee
 15  where role_id =
 16  (
 17  select role_id
 18  from employee
 19  where name='arun'
 20  and rownum=1
 21  )
 22  );
 23
 24  return c;
 25  end;
 26  /

Function created.

SQL> declare
  2  c sys_refcursor;
  3  v_rec employee%rowtype;
  4  begin
  5
  6  c := below_avg_arun;
  7
  8  loop
  9  fetch c into v_rec;
 10  exit when c%notfound;
 11
 12  dbms_output.put_line(v_rec.name||' '||v_rec.salary);
 13
 14  end loop;
 15
 16  close c;
 17
 18  end;
 19  /
praveen 22010
raja 22010
madhu 31010
hari 31010
kabes 34010
david 35010

PL/SQL procedure successfully completed.
