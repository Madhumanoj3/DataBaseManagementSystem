1.
SQL> select name, salary
  2  from employee
  3  where salary = (select max(salary) from employee);

NAME                     SALARY
-------------------- ----------
manoj                     44000

2. 
SQL> select name, salary
  2  from employee
  3  where salary > (select avg(salary) from employee);

NAME                     SALARY
-------------------- ----------
manoj                     44000
david                     33000
kabes                     32000

3.
SQL> select name, emp_id
  2  from employee
  3  where emp_id in (select emp_id from purchase);

NAME                     EMP_ID
-------------------- ----------
manoj                       101
david                       102
praveen                     103

4.
SQL> select name, emp_id
  2  from employee
  3  where emp_id not in (select emp_id from purchase);

NAME                     EMP_ID
-------------------- ----------
hari                        107
madhu                       105
kabes                       106

5.
SQL> select name, salary
  2  from employee
  3  where salary > any (select salary from employee where salary > 30000);

NAME                     SALARY
-------------------- ----------
manoj                     44000
david                     33000

6.
SQL> select name, salary
  2  from employee
  3  where salary > all (select salary from employee where salary < 30000);

NAME                     SALARY
-------------------- ----------
kabes                     32000
david                     33000
manoj                     44000

7.
SQL> select purchaseid, totalamount
  2  from purchase
  3  where totalamount < all (select totalamount from purchase where totalamount > 1000);

PURCHASEID TOTALAMOUNT
---------- -----------
         2         240
         1         200

8.
SQL> select purchaseid, totalamount
  2  from purchase
  3  where totalamount < any (select totalamount from purchase where totalamount > 1000);

PURCHASEID TOTALAMOUNT
---------- -----------
         1         200
         2         240
         3        2000
         4        4030
         5        3300

9.
SQL> select name, role_id, status from employee e1
  2  where (role_id, status) in (select role_id, status
  3  from employee e2 where e1.emp_id != e2.emp_id);

NAME                    ROLE_ID STATUS
-------------------- ---------- --------------------
madhu                         2 active
david                         2 active

10.
SQL> select purchaseid, totalamount from purchase p1
  2  where totalamount > (select avg(totalamount) from purchase p2
  3  where p1.emp_id = p2.emp_id);

PURCHASEID TOTALAMOUNT
---------- -----------
         3        2000
         5        3300

11.
SQL> select emp_id, sum(totalamount) as total_purchase
  2  from (select emp_id, totalamount from purchase)
  3  group by emp_id;

    EMP_ID TOTAL_PURCHASE
---------- --------------
       101           2200
       102           3540
       103           4030
       104           5400
12.
SQL> select name,(select count(*) from purchase p
  2  where p.emp_id = e.emp_id) as total_purchases from employee e;

NAME                 TOTAL_PURCHASES
-------------------- ---------------
manoj                              2
david                              2
praveen                            1
madhu                              0
kabes                              0
hari                               0
gobson                             0

7 rows selected.

13.
SQL> select emp_id, sum(totalamount) from purchase group by emp_id
  2  having sum(totalamount) > (select avg(totalamount) from purchase);

    EMP_ID SUM(TOTALAMOUNT)
---------- ----------------
       102             3540
       103             4030
       104             5400

14.
SQL> select name, emp_id from employee e
  2  where exists (select 1 from purchase p where e.emp_id = p.emp_id);

NAME                     EMP_ID
-------------------- ----------
manoj                       101
david                       102
praveen                     103

15.
SQL> select name, emp_id from employee e
  2  where not exists(select 1 from purchase p where e.emp_id = p.emp_id);

NAME                     EMP_ID
-------------------- ----------
hari                        107
gobson                      108
madhu                       105
kabes                       106

16.
SQL> with avgsalary as (select avg(salary) as avg_sal from employee)
  2  select name, salary from employee
  3  where salary > (select avg_sal from avgsalary);

NAME                     SALARY
-------------------- ----------
kabes                     32000
david                     33000
gobson                    38000
manoj                     44000

17.

SQL> select name, (select role_name from role r
  2  where r.role_id = e.role_id) as role_name from employee e;

NAME                 ROLE_NAME
-------------------- --------------------
manoj                manager
david                Cashier
praveen              Seller
madhu                Cashier
kabes                temporary
hari                 sweeper
gobson               owner

7 rows selected.

18.
SQL> select name, salary
  2  from employee
  3  where salary > (select avg(salary) from employee);

NAME                     SALARY
-------------------- ----------
kabes                     32000
david                     33000
gobson                    38000
manoj                     44000

19.
SQL> with total_purchase as (
  2      select emp_id, sum(totalamount) as total_amt from purchase
  4      group by emp_id),
  5  avg_purchase as (
  6      select avg(totalamount) as avg_amt from purchase)
  7  select t.emp_id, t.total_amt from total_purchase t
  8  where t.total_amt > (select avg_amt from avg_purchase);

    EMP_ID  TOTAL_AMT
---------- ----------
       102       3540
       103       4030
       104       5400

 select name, salary
 from employee
 where salary = (select max(salary) from employee);

20.
SQL> select purchaseid,totalamount
  2  from purchase
  3  where totalamount = any (select min(totalamount) from purchase);

PURCHASEID TOTALAMOUNT
---------- -----------
         1         200
21.
SQL>  select name, salary
  2   from employee
  3   where salary = all (select max(salary) from employee);

NAME                     SALARY
-------------------- ----------
manoj                     44000


 select purchaseid, totalamount
 from purchase
 where totalamount < any (select totalamount from purchase where totalamount > 1000);


