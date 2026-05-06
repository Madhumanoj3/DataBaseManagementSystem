
SQL> create view esalv as select emp_id,name,salary from employee;

View created.

SQL> select * from esalv;

    EMP_ID NAME                     SALARY
---------- -------------------- ----------
       101 manoj                     44000
       102 david                     33000
       103 praveen                   22000
       105 madhu                     29000
       106 kabes                     32000
       107 hari                      20000

6 rows selected.
2.
SQL> CREATE VIEW active_employee_view AS
  2  SELECT EMP_ID, NAME, STATUS
  3  FROM employee
  4  WHERE STATUS = 'active';

View created.

SQL> SELECT * FROM active_employee_view;

    EMP_ID NAME                 STATUS
---------- -------------------- --------------------
       102 david                active
       105 madhu                active
       106 kabes                active
       107 hari                 active

3.
SQL> CREATE VIEW emp_role_view AS
  2  SELECT e.NAME, r.ROLE_NAME
  3  FROM employee e
  4  JOIN role r+
  5  ON e.ROLE_ID = r.ROLE_ID;

View created.

SQL> SELECT * FROM emp_role_view;

NAME                 ROLE_NAME
-------------------- --------------------
manoj                manager
david                Cashier
madhu                Cashier
praveen              Seller
hari                 sweeper
gobson               owner
kabes                temporary

7 rows selected.

4.
SQL> CREATE VIEW purchase_employee_view AS
  2  SELECT p.PURCHASEID,
  3         e.NAME,
  4         p.TOTALAMOUNT,
  5         p.PURCHASEDATE
  6  FROM purchase p
  7  JOIN employee e
  8  ON p.EMP_ID = e.EMP_ID;

View created.

SQL> SELECT * FROM purchase_employee_view;

PURCHASEID NAME                 TOTALAMOUNT PURCHASED
---------- -------------------- ----------- ---------
         1 manoj                        200 29-JAN-26
         3 manoj                       2000 12-FEB-26
         2 david                        240 05-FEB-26
         5 david                       3300 15-FEB-26
         4 praveen                     4030 11-FEB-26

5.
SQL> CREATE VIEW emp_total_purchase AS
  2  SELECT EMP_ID,
  3         SUM(TOTALAMOUNT) AS TOTAL_PURCHASE
  4  FROM purchase
  5  GROUP BY EMP_ID;

View created.

SQL> SELECT * FROM emp_total_purchase;

    EMP_ID TOTAL_PURCHASE
---------- --------------
       101           2200
       102           3540
       103           4030
       104           5400
6.

SQL> CREATE VIEW emp_purchase_above_1000 AS
  2  SELECT EMP_ID, TOTAL_PURCHASE
  3  FROM emp_total_purchase
  4  WHERE TOTAL_PURCHASE > 1000;

View created.

SQL> SELECT * FROM emp_purchase_above_1000;

    EMP_ID TOTAL_PURCHASE
---------- --------------
       101           2200
       102           3540
       103           4030
       104           5400

7.
SQL> insert into esalv values(108,'gobson',38000);
insert into esalv values(108,'gobson',38000)
*
ERROR at line 1:
ORA-01400: cannot insert NULL into ("SYSTEM"."EMPLOYEE"."JOINDATE")


SQL> desc employee;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 JOINDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)
 STATUS                                             VARCHAR2(20)
 EMP_ID                                    NOT NULL NUMBER(38)
 NAME                                               VARCHAR2(20)
 SALARY                                             NUMBER(38)
8.
SQL> create view esalv1 as select emp_id,name,salary,joindate from employee;

View created.

SQL> insert into esalv1 values(108,'gobson',38000,sysdate);

1 row created.

SQL> select * from employee;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     44000

         2 david@gmail.com
madurai                                            12-FEB-26        101
active                      102 david                     33000

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------

         3 praveen@gmail.com
tirunelveli                                        12-FEB-26        101
inactive                    103 praveen                   22000

         2 madhu@gmail.com
madurai                                            20-FEB-26        101

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
active                      105 madhu                     29000


                                                   22-FEB-26        101
active                      106 kabes                     32000



   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
                                                   23-FEB-26        101
active                      107 hari                      20000


                                                   26-FEB-26
                            108 gobson                    38000


7 rows selected.
9.
SQL> CREATE INDEX idx_emp_salary
  2  ON employee(SALARY);

Index created.

10.
SQL> CREATE INDEX idx_emp_address
  2  ON employee(emp_address);

Index created.

SQL> select emp_address,count(*) from employee group by emp_address;

EMP_ADDRESS                                          COUNT(*)
-------------------------------------------------- ----------
madurai                                                     3
tirunelveli                                                 1
                                                            3
11.
SQL> SELECT *
  2  FROM employee
  3  WHERE ROLE_ID = 1
  4  AND STATUS = 'inactive';

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     44000

12.
SQL> CREATE INDEX idx_role_status
  2  ON employee(ROLE_ID, STATUS);

Index created.

SQL> SELECT *
  2  FROM employee
  3  WHERE ROLE_ID = 1
  4  AND STATUS = 'inactive';

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     44000
13.
SQL> CREATE INDEX idx_emp_salary
  2  ON employee(SALARY);
CREATE INDEX idx_emp_salary
             *
ERROR at line 1:
ORA-00955: name is already used by an existing object

14.
SQL> drop index idx_emp_salary;

Index dropped.
15.
SQL> CREATE INDEX idx_emp_salary
  2  ON employee(SALARY);

Index created.

SQL> set timing on;
SQL> select * from employee
  2  ;
16.
   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     44000

         2 david@gmail.com
madurai                                            12-FEB-26        101
active                      102 david                     33000

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------

         3 praveen@gmail.com
tirunelveli                                        12-FEB-26        101
inactive                    103 praveen                   22000

         2 madhu@gmail.com
madurai                                            20-FEB-26        101

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
active                      105 madhu                     29000

         6
                                                   22-FEB-26        101
active                      106 kabes                     32000

         4

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
                                                   23-FEB-26        101
active                      107 hari                      20000

         5
                                                   26-FEB-26
                            108 gobson                    38000


7 rows selected.

Elapsed: 00:00:00.01
17.
SQL> select salary from employee
  2  ;

    SALARY
----------
     44000
     33000
     22000
     29000
     32000
     20000
     38000

7 rows selected.

Elapsed: 00:00:00.00

19.
SQL> CREATE UNIQUE INDEX idx_emp_email
  2  ON employee(EMP_EMAIL);

Index created.

Elapsed: 00:00:00.01
SQL> select emp_email from employee;

EMP_EMAIL
--------------------
manoj@gmail.com
david@gmail.com
praveen@gmail.com
madhu@gmail.com

7 rows selected.

Elapsed: 00:00:00.00

20.
SQL> CREATE BITMAP INDEX idx_emp_status
  2  ON employee(STATUS);

Index created.

Elapsed: 00:00:00.02
SQL> select status from employee;

STATUS
--------------------
active
active
active
active
inactive
inactive


7 rows selected.

Elapsed: 00:00:00.01

21.
SQL> select role_id,status from employee;

   ROLE_ID STATUS
---------- --------------------
         1 inactive
         2 active
         3 inactive
         2 active
         6 active
         4 active
         5

7 rows selected.

Elapsed: 00:00:00.00

22.
SQL> SELECT *
  2  FROM employee
  3  WHERE ROLE_ID = 2
  4  AND STATUS = 'active';

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         2 david@gmail.com
madurai                                            12-FEB-26        101
active                      102 david                     33000

         2 madhu@gmail.com
madurai                                            20-FEB-26        101
active                      105 madhu                     29000

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------


Elapsed: 00:00:00.02
22.
SQL> CREATE INDEX idx_lower_email
  2  ON employee(LOWER(EMP_EMAIL));

Index created.

Elapsed: 00:00:00.04

23.
SQL> SELECT *
  2  FROM employee
  3  WHERE LOWER(EMP_EMAIL) = 'manoj@gmail.com';

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     44000


Elapsed: 00:00:00.00

SQL> insert into esalv (emp_id,name) values(111,'nandish');

1 row created.

SQL> select * from esalv ;

    EMP_ID NAME                     SALARY
---------- -------------------- ----------
       101 manoj                     44000
       102 david                     33000
       103 praveen                   22000
       105 madhu                     29000
       106 kabes                     32000
       107 hari                      20000
       108 gobson                    38000
       110 prince
       111 nandish

9 rows selected.

SQL> update esalv
  2  set salary=35000 where emp_id=111;

1 row updated.

SQL> select * from esalv ;

    EMP_ID NAME                     SALARY
---------- -------------------- ----------
       101 manoj                     44000
       102 david                     33000
       103 praveen                   22000
       105 madhu                     29000
       106 kabes                     32000
       107 hari                      20000
       108 gobson                    38000
       110 prince
       111 nandish                   35000

9 rows selected.

SQL> delete from employee where salary is null;

1 row deleted.

SQL> select * from esalv ;

    EMP_ID NAME                     SALARY
---------- -------------------- ----------
       101 manoj                     44000
       102 david                     33000
       103 praveen                   22000
       105 madhu                     29000
       106 kabes                     32000
       107 hari                      20000
       108 gobson                    38000
       111 nandish                   35000

8 rows selected.

SURPEISE !!!
SQL>
Case When
1 . case when using select
SQL> select emp_id,name,
  2         salary,
  3         case
  4             when salary >= 39000 then 'high salary'
  5             when salary between 25000 and 38999 then 'medium salary'
  6             else 'low salary'
  7         end as salary_category
  8  from employee;

    EMP_ID NAME                     SALARY SALARY_CATEGO
---------- -------------------- ---------- -------------
       101 manoj                     44000 high salary
       102 david                     33000 medium salary
       103 praveen                   22000 low salary
       105 madhu                     29000 medium salary
       106 kabes                     32000 medium salary
       107 hari                      20000 low salary
       108 gobson                    38000 medium salary
       110 prince                          low salary

2. case when using select
SQL> select purchaseid,
  2         totalamount,
  3         case
  4             when totalamount > 4000 then 'large purchase'
  5             else 'small purchase'
  6         end as purchase_type
  7  from purchase
  8 order by totalamount desc;

PURCHASEID TOTALAMOUNT PURCHASE_TYPE
---------- ----------- ---------------
         6        5400 large purchase
         4        4030 large purchase
         5        3300 small purchase
         3        2000 small purchase
         2         240 small purchase
         1         200 small purchase


NAME                 TOTALAMOUNT DEAL_TYPE
-------------------- ----------- -----------
praveen                     4030 big deal
david                       3300 big deal
manoj                       2000 normal deal
david                        240 normal deal
manoj                        200 normal deal

3. case when with insert
SQL> insert into employee (emp_id, name, salary, status)
  2  select 301,
  3         'arun',
  4         50000,
  5         case
  6             when 50000 >= 60000 then 'senior'
  7             else 'junior'5
  8         end
  9  from dual;

1 row created.

SQL> select emp_id,name from employee;

    EMP_ID NAME
---------- --------------------
       101 manoj
       102 david
       103 praveen
       105 madhu
       106 kabes
       107 hari
       108 gobson
       111 nandish
       301 arun

4 . case when with delete
SQL> delete from employee
  2  where
  3      case
  4          when salary < 30000 then 1
  5          else 0
  6      end = 1;

3 rows deleted.

SQL> select emp_id, name from employee;

    EMP_ID NAME
---------- --------------------
       101 manoj
       102 david
       106 kabes
       108 gobson
       111 nandish
       301 arun

6 rows selected.
5. case when with update

SQL> update employee
  2  set sal_level =
  3      case
  4          when salary >= 35000 then 'high salary'
  5          when salary between 20000 and 29999 then 'medium salary'
  6          else 'low salary'
  7      end;

6 rows updated.

SQL> select emp_id,sal_level from employee;

    EMP_ID SAL_LEVEL
---------- ---------------
       101 high salary
       102 low salary
       106 low salary
       108 high salary
       111 high salary
       301 high salary

6 rows selected.

6. Limit
SQL> select *
  2  from employee
  3  fetch first 3 rows only;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     44000

         2 david@gmail.com
madurai                                            12-FEB-26        101
active                      102 david                     33000

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------

         3 praveen@gmail.com
tirunelveli                                        12-FEB-26        101
inactive                    103 praveen                   22000

7. Limit
SQL> select emp_id,name from employee where status='active'
  2  fetch first 2 rows only;

    EMP_ID NAME
---------- --------------------
       102 david
       105 madhu

8. row_number
SQL> select emp_id,
  2         name,
  3         salary,
  4         row_number() over (order by salary desc) as salary_rank
  5  from employee;

    EMP_ID NAME                     SALARY SALARY_RANK
---------- -------------------- ---------- -----------
       301 arun                      50000           1
       101 manoj                     44000           2
       108 gobson                    38000           3
       111 nandish                   35000           4
       102 david                     33000           5
       106 kabes                     32000           6

6 rows selected.
