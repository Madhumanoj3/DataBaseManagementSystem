HACKER RANK QUESTIONS

Self - 1
A) Write a code in PL/SQL TO create a trigger that automatically updates a 'last_modified' timestamp whenever a row in a specific table is updated.

SQL> update inventory
  2  set stockout=stockout-50 where currentstock<0;

1 row updated.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1         90         60           30 08-FEB-26
         12          2         57         32           35 11-FEB-26
         13          3         79         62           17 13-FEB-26
         14          5         40         21            9 15-FEB-26
         15          4         30          5           35 15-FEB-26
         10          4         30          5           35 15-FEB-26

6 rows selected.

SQL> create or replace trigger trg_inventory_timestamp
  2  before update on inventory
  3  for each row
  4  begin
  5  :new.updateddate := sysdate;
  6  end;
  7  /

Trigger created.

SQL> update inventory
  2  set stockout=stockout-10 where currentstock>30;

3 rows updated.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1         90         60           30 08-FEB-26
         12          2         57         22           35 26-MAR-26
         13          3         79         62           17 13-FEB-26
         14          5         40         21            9 15-FEB-26
         15          4         30         -5           35 26-MAR-26
         10          4         30         -5           35 26-MAR-26

6 rows selected.

B)	Write a code in PL/SQL to create a trigger that prevents updates on a certain column during specific hours of the day.

SQL> select systimestamp from dual;

SYSTIMESTAMP
---------------------------------------------------------------------------
26-MAR-26 10.27.17.633000 PM +05:30

SQL> update employee
  2  set salary=salary+10;

13 rows updated.

SQL> create or replace trigger trg_restrict_update
  2  before update of salary on employee
  3  for each row
  4  begin
  5  if to_char(sysdate,'hh24') between 18 and 23
  6  or to_char(sysdate,'hh24') between 0 and 9 then
  7  raise_application_error(-20001,'updates not allowed now');
  8  end if;
  9  end;
 10  /

Trigger created.

SQL> update employee
  2  set salary=salary+10;
update employee
       *
ERROR at line 1:
ORA-20001: updates not allowed now
ORA-06512: at "SYSTEM.TRG_RESTRICT_UPDATE", line 4
ORA-04088: error during execution of trigger 'SYSTEM.TRG_RESTRICT_UPDATE'

Self - 2
A)	Write a code in PL/SQL to develop a trigger that enforces referential integrity by preventing the deletion of a parent record if child records exist.

SQL> create or replace trigger trg_no_delete_role
  2  before delete on role
  3  for each row
  4  declare
  5  v_count number;
  6  begin
  7  select count(*) into v_count
  8  from employee
  9  where role_id = :old.role_id;
 10
 11  if v_count > 0 then
 12  raise_application_error(-20002,'cannot delete role, employees exist');
 13  end if;
 14  end;
 15  /

Trigger created.

SQL> delete from role where role_id=1;
delete from role where role_id=1
            *
ERROR at line 1:
ORA-20002: cannot delete role, employees exist
ORA-06512: at "SYSTEM.TRG_NO_DELETE_ROLE", line 9
ORA-04088: error during execution of trigger 'SYSTEM.TRG_NO_DELETE_ROLE'

B)	Write a code in PL/SQL to create a trigger that checks for duplicate values in a specific column and raises an exception if found.

SQL> create or replace trigger trg_no_duplicate_email
  2  before insert or update on employee
  3  for each row
  4  declare
  5  v_count number;
  6  begin
  7  select count(*) into v_count
  8  from employee
  9  where emp_email = :new.emp_email;
 10
 11  if v_count > 0 then
 12  raise_application_error(-20003,'duplicate email not allowed');
 13  end if;
 14  end;
 15  /

Trigger created.

SQL> update employee'
  2
SQL> update employee
  2  set emp_email='manoj@gmail.com' where emp_email is null;
update employee
       *
ERROR at line 1:
ORA-04091: table SYSTEM.EMPLOYEE is mutating, trigger/function may not see it
ORA-06512: at "SYSTEM.TRG_NO_DUPLICATE_EMAIL", line 4
ORA-04088: error during execution of trigger 'SYSTEM.TRG_NO_DUPLICATE_EMAIL'

Self - 3

A)	Write a code in PL/SQL to create a trigger that validates the availability of items before allowing an order to be placed, considering stock levels and pending orders.

SQL> select * from purchasedetails;

PURCHASEID    BATCHID MEDICINEID   QUANTITY  UNITPRICE   SUBTOTAL
---------- ---------- ---------- ---------- ---------- ----------
                               3         20         40
                               5         20         40

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1         90         60           30 08-FEB-26
         12          2         57         22           35 26-MAR-26
         13          3         79         62           17 13-FEB-26
         14          5         40         21            9 15-FEB-26
         15          4         30          5           35 26-MAR-26
         10          4         30          5           35 26-MAR-26

6 rows selected.

SQL> create or replace trigger trg_check_stock
  2  before insert on purchasedetails
  3  for each row
  4  declare
  5  v_stock number;
  6  begin
  7  select currentstock into v_stock
  8  from inventory
  9  where medicineid = :new.medicineid;
 10
 11  if v_stock < :new.quantity then
 12  raise_application_error(-20004,'insufficient stock');
 13  end if;
 14  end;
 15  /

Trigger created.

SQL> insert into purchasedetails values(4,4,2,10,30,300)
  2  ;

1 row created.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1         90         60           30 08-FEB-26
         12          2         67         22           45 26-MAR-26
         13          3         79         62           17 13-FEB-26
         14          5         40         21            9 15-FEB-26
         15          4         30          5           35 26-MAR-26
         10          4         30          5           35 26-MAR-26

6 rows selected.

B)	Design a trigger that sends an email notification to a predefined address whenever an error occurs during a specific operation.

SQL> create or replace trigger trg_salary_alert
  2  before insert or update on employee
  3  for each row
  4  begin
  5  if :new.salary < 0 then
  6  dbms_output.put_line(
  7  'user ' || user || ' tried invalid salary update on employee');
  8  raise_application_error(-20005,'operation not allowed');
  9  end if;
 10  end;
 11  /

Trigger created.

SQL> update employee
  2  set salary=salary-50000 where emp_id=101;
Starting salary update batch...
user SYSTEM tried invalid salary update on employee
update employee
       *
ERROR at line 1:
ORA-20005: operation not allowed
ORA-06512: at "SYSTEM.TRG_SALARY_ALERT", line 8
ORA-04088: error during execution of trigger 'SYSTEM.TRG_SALARY_ALERT'

Question Paper

7)a)

SQL> create table student (student_id int primary key, student_name varchar2(25),city varchar2(25));

Table created.

SQL> create table course (course_id int primary key, course_name varchar2(25),department varchar2(25));

Table created.

SQL> create table enroll (student_id int, course_id int, marks int,
  2  primary key (student_id, course_id),
  3  foreign key (student_id) references student(student_id),
  4  foreign key (course_id) references course(course_id));

Table created.

SQL> create table teaches (instructor_name varchar2(25),course_id int,foreign key (course_id) references course(course_id));

Table created.

SQL> insert all
  2  into student values (1,'praveen','chennai')
  3  into student values (2,'david','madurai')
  4  into student values (3,'manoj','trichy')
  5  into student values (4,'prince','chennai')
  6  select * from dual;

4 rows created.

SQL> insert all
  2  into course values (101,'dbms','cse')
  3  into course values (102,'os','cse')
  4  into course values (103,'networks','ece')
  5  into course values (104,'ai','cse')
  6  select * from dual;

4 rows created.

SQL> insert all
  2  into teaches values ('dr. kumar',101)
  3  into teaches values ('dr. kumar',102)
  4  into teaches values ('dr. raj',103)
  5  into teaches values ('dr. mala',104)
  6  select * from dual;

4 rows created.

SQL> insert all
  2  into enroll values (1,101,80)
  3  into enroll values (1,102,90)
  4  into enroll values (2,101,70)
  5  into enroll values (3,102,95)
  6  select * from dual;

4 rows created.

a)
SQL> update enroll
  2 set marks = marks * 1.10 where course_id in (
  3 select course_id from teaches where instructor_name='dr. kumar');

4 rows updated.

SQL> select * from enroll;

STUDENT_ID  COURSE_ID      MARKS
---------- ---------- ----------
         1        101         88
         1        102         99
         2        101         77
         3        102        105

b)
SQL> select s.student_name,e.marks from student s
  2  join enroll e on s.student_id=e.student_id
  3  where e.marks = (select max(marks) from enroll
  4  where marks < (select max(marks) from enroll)
  5  )and rownum=1;

STUDENT_NAME                   MARKS
------------------------- ----------
praveen                           99

c)
SQL> select c.course_name
  2  from course c
  3  join enroll e on c.course_id=e.course_id
  4  where e.marks > (
  5  select avg(marks) from enroll
  6  )
  7  group by c.course_name;

COURSE_NAME
-------------------------
os

d)
SQL> select s.student_name,s.city
  2  from student s
  3  where s.student_id in (
  4  select student_id
  5  from enroll
  6  group by student_id
  7  having count(course_id)>1
  8  );

STUDENT_NAME              CITY
------------------------- -------------------------
praveen                   chennai

e)
SQL> create or replace function get_most
  2  return varchar2
  3  as
  4  v_course varchar2(25);
  5  begin
  6
  7  select course_name into v_course
  8  from (
  9  select c.course_name
 10  from course c
 11  join enroll e on c.course_id=e.course_id
 12  group by c.course_name
 13  order by count(*) desc
 14  )
 15  where rownum=1;
 16
 17  return v_course;
 18
 19  end;
 20  /

Function created.

SQL> select get_most from dual;

GET_MOST
--------------------------------------------------------------------------------
dbms