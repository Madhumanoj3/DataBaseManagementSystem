1. Union
SQL> select emp_id from employee union select emp_id from purchase;

    EMP_ID
----------
       101
       102
       103
       105
2.Union All
SQL> select emp_id from employee union all select emp_id from purchase;

    EMP_ID
----------
       101
       102
       103
       105
       101
       102
       101

7 rows selected.
3. Intersect All
SQL> select role_id from role intersect all select role_id from employee;

   ROLE_ID
----------
         1
         2
         3
4. Intersect
SQL> select role_id from role intersect select role_id from employee;

   ROLE_ID
----------
         1
         2
         3
5. Minus
SQL> select role_id from role minus select role_id from employee;

   ROLE_ID
----------
         4
         5

6. Except

SQL> select emp_id from employee
  2  except
  3  select emp_id from purchase;

    EMP_ID
----------
       103
       105
       106
       107
7. Inner Join
SQL> select e.emp_id,e.name, r.role_name from employee e
  2  inner join role r
  3  on e.role_id = r.role_id;

    EMP_ID NAME                 ROLE_NAME
---------- -------------------- --------------------
       101 manoj                manager
       102 david                Cashier
       103 praveen              Seller
       105 madhu                Cashier

8. Join
SQL> select e.emp_id, e.name, r.role_name from employee e
  2  join role r
  3  on e.role_id = r.role_id;

    EMP_ID NAME                 ROLE_NAME
---------- -------------------- --------------------
       101 manoj                manager
       102 david                Cashier
       103 praveen              Seller
       105 madhu                Cashier

9. Left Outer Join
SQL> select e.emp_id, e.name, p.purchaseid from employee e
  2  LEFT OUTER JOIN purchase p
  3  ON e.emp_id = p.emp_id;

    EMP_ID NAME                 PURCHASEID
---------- -------------------- ----------
       101 manoj                         1
       102 david                         2
       101 manoj                         3
       105 madhu
       103 Praveen

10. SQL>  select e.emp_id,r.role_name
  2   from employee e
  3   RIGHT OUTER JOIN role r on e.role_id=r.role_id;

    EMP_ID ROLE_NAME
---------- --------------------
       101 manager
       102 Cashier
       103 Seller
       105 Cashier
           sweeper
           owner

6 rows selected.

11. Full Outer Join
SQL> select e.emp_id,e.name, r.role_id
  2  from employee e
  3  FULL OUTER JOIN role r
  4  on e.role_id = r.role_id;

    EMP_ID NAME                    ROLE_ID
---------- -------------------- ----------
       101 manoj                         1
       102 david                         2
       103 praveen                       3
       105 madhu                         2
       106 kabes
       107 hari
                                         4
                                         5

8 rows selected.

12. Natural Join with common attributes
SQL> select emp_id,name,purchaseid,totalamount
  2  from employee
  3  NATURAL JOIN purchase;

    EMP_ID NAME                 PURCHASEID TOTALAMOUNT
---------- -------------------- ---------- -----------
       101 manoj                         1         200
       101 manoj                         3        2000
       102 david                         2         240

13. Natural join without common attributes ( like cross join )
SQL> select * from role r
  2  natural join purchase p;

   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         1 manager              manages all employees              1          1
29-JAN-26         200 completed                   101 05-FEB-26

         2 Cashier              manages all accounts               1          1
29-JAN-26         200 completed                   101 05-FEB-26

         3 Seller               deals with customer                1          1
29-JAN-26         200 completed                   101 05-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         4 sweeper              cleans the medical                 1          1
29-JAN-26         200 completed                   101 05-FEB-26

         5 owner                owner of the medical               1          1
29-JAN-26         200 completed                   101 05-FEB-26

         1 manager              manages all employees              2          2
05-FEB-26         240 pending                     102 12-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         2 Cashier              manages all accounts               2          2
05-FEB-26         240 pending                     102 12-FEB-26

         3 Seller               deals with customer                2          2
05-FEB-26         240 pending                     102 12-FEB-26

         4 sweeper              cleans the medical                 2          2
05-FEB-26         240 pending                     102 12-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         5 owner                owner of the medical               2          2
05-FEB-26         240 pending                     102 12-FEB-26

         1 manager              manages all employees              3          1
12-FEB-26        2000 pending                     101 19-FEB-26

         2 Cashier              manages all accounts               3          1
12-FEB-26        2000 pending                     101 19-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         3 Seller               deals with customer                3          1
12-FEB-26        2000 pending                     101 19-FEB-26

         4 sweeper              cleans the medical                 3          1
12-FEB-26        2000 pending                     101 19-FEB-26

         5 owner                owner of the medical               3          1
12-FEB-26        2000 pending                     101 19-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         1 manager              manages all employees              4          3
11-FEB-26        4030 completed                   103 18-FEB-26

         2 Cashier              manages all accounts               4          3
11-FEB-26        4030 completed                   103 18-FEB-26

         3 Seller               deals with customer                4          3
11-FEB-26        4030 completed                   103 18-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         4 sweeper              cleans the medical                 4          3
11-FEB-26        4030 completed                   103 18-FEB-26

         5 owner                owner of the medical               4          3
11-FEB-26        4030 completed                   103 18-FEB-26

         1 manager              manages all employees              5          2
15-FEB-26        3300 completed                   102 22-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         2 Cashier              manages all accounts               5          2
15-FEB-26        3300 completed                   102 22-FEB-26

         3 Seller               deals with customer                5          2
15-FEB-26        3300 completed                   102 22-FEB-26

         4 sweeper              cleans the medical                 5          2
15-FEB-26        3300 completed                   102 22-FEB-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         5 owner                owner of the medical               5          2
15-FEB-26        3300 completed                   102 22-FEB-26

         1 manager              manages all employees              6          4
22-FEB-26        5400 pending                     104 01-MAR-26

         2 Cashier              manages all accounts               6          4
22-FEB-26        5400 pending                     104 01-MAR-26


   ROLE_ID ROLE_NAME            ROLE_DESC                 PURCHASEID SUPPLIERID
---------- -------------------- ------------------------- ---------- ----------
PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID DELIVERYD
--------- ----------- -------------------- ---------- ---------
         3 Seller               deals with customer                6          4
22-FEB-26        5400 pending                     104 01-MAR-26

         4 sweeper              cleans the medical                 6          4
22-FEB-26        5400 pending                     104 01-MAR-26

         5 owner                owner of the medical               6          4
22-FEB-26        5400 pending                     104 01-MAR-26


30 rows selected.

14. Self Join
SQL> select e1.name as employee_name,e2.name as manager from employee e1 join employee e2 on e1.managerid=e2.emp_id;

EMPLOYEE_NAME        MANAGER
-------------------- --------------------
david                manoj
praveen              manoj
madhu                manoj
kabes                manoj
hari                 manoj

15. Cross Join (using Key word)
SQL> select p.purchaseid,p.quantity,ps.paystatus from purchasedetails p
  2  cross join purchase ps order by p.purchaseid,ps.purchaseid;

PURCHASEID   QUANTITY PAYSTATUS
---------- ---------- --------------------
         1         20 completed
         1         20 completed
         1         20 pending
         1         20 pending
         1         20 pending
         1         20 pending
         2         30 completed
         2         30 pending
         2         30 pending
         3         40 completed
         3         40 pending

PURCHASEID   QUANTITY PAYSTATUS
---------- ---------- --------------------
         3         40 pending

12 rows selected.

16. Cross Join ( without using Key word).

SQL> select r.role_name,e.name,e.salary,e.status from role r,employee e;

ROLE_NAME            NAME                     SALARY STATUS
-------------------- -------------------- ---------- --------------------
manager              manoj                     44000 inactive
manager              david                     33000 active
manager              praveen                   22000 inactive
manager              madhu                     29000 active
manager              kabes                     32000 active
manager              hari                      20000 active
Cashier              manoj                     44000 inactive
Cashier              david                     33000 active
Cashier              praveen                   22000 inactive
Cashier              madhu                     29000 active
Cashier              kabes                     32000 active

ROLE_NAME            NAME                     SALARY STATUS
-------------------- -------------------- ---------- --------------------
Cashier              hari                      20000 active
Seller               manoj                     44000 inactive
Seller               david                     33000 active
Seller               praveen                   22000 inactive
Seller               madhu                     29000 active
Seller               kabes                     32000 active
Seller               hari                      20000 active
sweeper              manoj                     44000 inactive
sweeper              david                     33000 active
sweeper              praveen                   22000 inactive
sweeper              madhu                     29000 active

ROLE_NAME            NAME                     SALARY STATUS
-------------------- -------------------- ---------- --------------------
sweeper              kabes                     32000 active
sweeper              hari                      20000 active
owner                manoj                     44000 inactive
owner                david                     33000 active
owner                praveen                   22000 inactive
owner                madhu                     29000 active
owner                kabes                     32000 active
owner                hari                      20000 active

30 rows selected.

17. Cross Join with Where
SQL> select r.role_name,e.name,e.salary from role r,employee e where r.role_id=e.role_id;

ROLE_NAME            NAME                     SALARY
-------------------- -------------------- ----------
manager              manoj                     44000
Cashier              david                     33000
Seller               praveen                   22000
Cashier              madhu                     29000

18. Cross Join with Where
SQL> select p.purchaseid,ps.quantity,p.totalamount from purchase p,purchasedetails ps where p.purchaseid=ps.purchaseid;

PURCHASEID   QUANTITY TOTALAMOUNT
---------- ---------- -----------
         1         20         200
         2         30         240
         3         40        2000
         1         20         200

22. Non Equi join
SQL> select e.name, e.salary, p.totalamount
  2  from employee e
  3  join purchase p
  4  on e.salary between p.totalamount and p.totalamount + 50000;

NAME                     SALARY TOTALAMOUNT
-------------------- ---------- -----------
manoj                     44000        5400
manoj                     44000        4030
manoj                     44000        3300
manoj                     44000        2000
manoj                     44000         240
manoj                     44000         200
gobson                    38000        5400
gobson                    38000        4030
gobson                    38000        3300
gobson                    38000        2000
gobson                    38000         240

NAME                     SALARY TOTALAMOUNT
-------------------- ---------- -----------
gobson                    38000         200
david                     33000        5400
david                     33000        4030
david                     33000        3300
david                     33000        2000
david                     33000         240
david                     33000         200
kabes                     32000        5400
kabes                     32000        4030
kabes                     32000        3300
kabes                     32000        2000

NAME                     SALARY TOTALAMOUNT
-------------------- ---------- -----------
kabes                     32000         240
kabes                     32000         200
madhu                     29000        5400
madhu                     29000        4030
madhu                     29000        3300
madhu                     29000        2000
madhu                     29000         240
madhu                     29000         200
praveen                   22000        5400
praveen                   22000        4030
praveen                   22000        3300

NAME                     SALARY TOTALAMOUNT
-------------------- ---------- -----------
praveen                   22000        2000
praveen                   22000         240
praveen                   22000         200
hari                      20000        5400
hari                      20000        4030
hari                      20000        3300
hari                      20000        2000
hari                      20000         240
hari                      20000         200

42 rows selected.

19. Join More than 2 tables.
SQL> select e.name,r.role_name,p.purchaseid,p.totalamount from employee e
  2  JOIN role r ON r.role_id = r.role_id
  3  JOIN purchase p ON e.emp_id = p.emp_id;

NAME                 ROLE_NAME            PURCHASEID TOTALAMOUNT
-------------------- -------------------- ---------- -----------
manoj                manager                       1         200
manoj                manager                       3        2000
david                Cashier                       2         240
david                Cashier                       5        3300
praveen              Seller                        4        4030

20. Join with condition
SQL> select e.name, p.purchaseid, p.totalamount FROM employee e
  3  JOIN purchase p
  4  ON e.emp_id = p.emp_id
  5  WHERE p.totalamount > 3000;

NAME                 PURCHASEID TOTALAMOUNT
-------------------- ---------- -----------
praveen                       4        4030
david                         5        3300

21. More than 2 tables cross join
SQL> select e.name,r.role_name,e.emp_address,p.purchaseid,p.totalamount from employee e,role r, purchase p where r.role_id=e.role_id ;

NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
manoj                manager
madurai                                                     1         200

manoj                manager
madurai                                                     2         240

manoj                manager
madurai                                                     3        2000


NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
manoj                manager
madurai                                                     4        4030

manoj                manager
madurai                                                     5        3300

manoj                manager
madurai                                                     6        5400


NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
david                Cashier
madurai                                                     1         200

david                Cashier
madurai                                                     2         240

david                Cashier
madurai                                                     3        2000


NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
david                Cashier
madurai                                                     4        4030

david                Cashier
madurai                                                     5        3300

david                Cashier
madurai                                                     6        5400


NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
praveen              Seller
tirunelveli                                                 1         200

praveen              Seller
tirunelveli                                                 2         240

praveen              Seller
tirunelveli                                                 3        2000


NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
praveen              Seller
tirunelveli                                                 4        4030

praveen              Seller
tirunelveli                                                 5        3300

praveen              Seller
tirunelveli                                                 6        5400


NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
madhu                Cashier
madurai                                                     1         200

madhu                Cashier
madurai                                                     2         240

madhu                Cashier
madurai                                                     3        2000


NAME                 ROLE_NAME
-------------------- --------------------
EMP_ADDRESS                                        PURCHASEID TOTALAMOUNT
-------------------------------------------------- ---------- -----------
madhu                Cashier
madurai                                                     4        4030

madhu                Cashier
madurai                                                     5        3300

madhu                Cashier
madurai                                                     6        5400


24 rows selected.



