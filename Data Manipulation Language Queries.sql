1. Insert One row   Foreign Key Violation
SQL> insert into employee values(1,1,'manoj@gmail.com','madurai',sysdate,null,'active');
insert into employee values(1,1,'manoj@gmail.com','madurai',sysdate,null,'active')
*
ERROR at line 1:
ORA-02291: integrity constraint (SYSTEM.SYS_C008319) violated - parent key not
found

2.Insert one row to role
SQL> insert into role values(1,'manager','manages all employees');

1 row created.

SQL> select * from role;

   ROLE_ID ROLE_NAME
---------- --------------------
ROLE_DESC
--------------------------------------------------
         1 manager
manages all employees
3.insert one row
SQL> insert into employee values(101,1,'manoj@gmail.com','madurai',sysdate,null,'active');

1 row created.

SQL> select * from employee;

    USERID    ROLE_ID EMP_EMAIL
---------- ---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS
--------------------
       101          1 manoj@gmail.com
madurai                                            12-FEB-26
active
4. Insert one row
SQL> insert into inventory values (11,1,100,20,0);

1 row created.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK
----------- ---------- ---------- ---------- ------------
         11          1        100         20            0
5. Update current stock column with stockin and stockout
SQL> update inventory
  2  set currentstock=stockin-stockout;

1 row updated.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK
----------- ---------- ---------- ---------- ------------
         11          1        100         20           80
6.Add new column in inventory
SQL> alter table inventory
  2  add updateddate date;

Table altered.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1        100         20           80
7.Update inventory date
SQL> update inventory
  2  set updateddate=sysdate;

1 row updated.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1        100         20           80 12-FEB-26
dec
8.Insert one row
SQL> insert all
  2  into purchasedetails(purchaseid,batchid,medicineid,quantity,unitprice) values(1,1,11,20,10)
  3  into purchasedetails(purchaseid,batchid,medicineid,quantity,unitprice) values(2,2,23,30,8)
  4  into purchasedetails(purchaseid,batchid,medicineid,quantity,unitprice) values(3,3,43,40,50) select * from dual;

3 rows created.
9.
SQL> select * from purchasedetails
  2  ;

PURCHASEID    BATCHID MEDICINEID   QUANTITY  UNITPRICE   SUBTOTAL
---------- ---------- ---------- ---------- ---------- ----------
         1          1         11         20         10
         2          2         23         30          8
         3          3         43         40         50
10.
SQL> update purchasedetails
  2  set subtotal=quantity*unitprice;

3 rows updated.

SQL> select * from purchasedetails
  2  ;
11.
PUR1CHASEID    BATCHID MEDICINEID   QUANTITY  UNITPRICE   SUBTOTAL
---------- ---------- ---------- ---------- ---------- ----------
         1          1         11         20         10        200
         2          2         23         30          8        240
         3          3         43         40         50       2000
12.
SQL> update role
  2  set role_name=upper(role_name);

3 rows updated.

SQL> select * from role;

   ROLE_ID ROLE_NAME
---------- --------------------
ROLE_DESC
--------------------------------------------------
         1 MANAGER
manages all employees

         2 CASHIER
manages all accounts

         3 SELLER
deals with customer
 EMP_ID                                             NUMBER(38)
13.
SQL> insert all
  2  into purchase values(1,1,sysdate-14,200,'completed',101)
  3  into purchase values(2,2,sysdate-7,240,'pending',102)
  4  into purchase values(3,1,sysdate,2000,'pending',101) select * from dual;

3 rows created.

SQL> select * from purchase;

PURCHASEID SUPPLIERID PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID
---------- ---------- --------- ----------- -------------------- ----------
         1          1 29-JAN-26         200 completed                   101
         2          2 05-FEB-26         240 pending                     102
         3          1 12-FEB-26        2000 pending                     101

14. Update salary for employees 10% increment
SQL> update employee
  2  set salary=salary*0.10+salary;

3 rows updated.

SQL> select salary from employee;

    SALARY
----------
     44000
     33000
     22000
15. Insert one row Primary Key Violation

SQL> insert into purchase values(1,1,sysdate,1000,'pending',101);
insert into purchase values(1,1,sysdate,1000,'pending',101)
*
ERROR at line 1:
ORA-00001: unique constraint (SYSTEM.SYS_C008325) violated

16. Insert one Row Check Constraint Violation ( Total Amount >= 0 ) 

SQL> insert into purchase values(4,3,sysdate-3,-3,'pending',1);
insert into purchase values(4,3,sysdate-3,-3,'pending',1)
*
ERROR at line 1:
ORA-02290: check constraint (SYSTEM.CHKAMT) violated

17. Insert one Row Unique Constraint Violation Role name must be unique

SQL> insert into role values (4,'manager','manager');
insert into role values (4,'manager','manager')
*
ERROR at line 1:
ORA-00001: unique constraint (SYSTEM.UQROLE) violated

18. Insert one row with not null column with null values

SQL> insert into inventory values (5,2,4,2,null,sysdate);
insert into inventory values (5,2,4,2,null,sysdate)
                                      *
ERROR at line 1:
ORA-01400: cannot insert NULL into ("SYSTEM"."INVENTORY"."CURRENTSTOCK")

19. update payment status
SQL> update purchase set paystatus='completed';

3 rows updated.

SQL> select paystatus from purchase;

PAYSTATUS
--------------------
completed
completed
completed

20. set employee status to inactive if salary less than 25K
SQL> update employee
  2  set status='inactive' where salary<25000;

1 row updated.

21. Show Updated Status
SQL> select salary, status from employee;

    SALARY STATUS
---------- --------------------
     44000 active
     33000 active
     22000 inactive

22. delete the purchasedetails of first purchase


SQL> delete from purchasedetails where purchaseid=1
  2  ;

2 rows deleted.

SQL> select * from purchasedetails;

PURCHASEID    BATCHID MEDICINEID   QUANTITY  UNITPRICE   SUBTOTAL
---------- ---------- ---------- ---------- ---------- ----------
         2          2         23         30          8        240
         3          3         43         40         50       2000

23. Retrieve the deleted values

SQL> rollback;

Rollback complete.

24. Insert one row with future hire date 

SQL> insert into employee (joindate, emp_id) values(sysdate+5,11);

1 row created.

SQL> select emp_id,joindate from employee;

    EMP_ID JOINDATE
---------- ---------
       101 12-FEB-26
       102 12-FEB-26
       103 12-FEB-26
        11 17-FEB-26

SQL> select sysdate from dual;

SYSDATE
---------
12-FEB-26

25. Delete the employee with future join date

SQL> delete from employee where joindate>sysdate;

1 row deleted.

SQL> select emp_id,joindate from employee;

    EMP_ID JOINDATE
---------- ---------
       101 12-FEB-26
       102 12-FEB-26
       103 12-FEB-26

26. Insert one row in role for temporary job

SQL> insert into role values(111,'Temporary','do some small works temporary');

1 row created.

SQL> select role_name from role;

ROLE_NAME
--------------------
manager
Cashier
Seller
Temporary

27. Delete Temporary role in role

SQL> delete from role where role_name like 'Temp_%';

1 row deleted.

SQL> select role_name from role;

ROLE_NAME
--------------------
manager
Cashier
Seller

SQL> rollback
  2  ;

Rollback complete.
 
28. Delete the pending purchase 
SQL> delete from purchase where paystatus='PENDING';

0 rows deleted.

SQL> delete from purchase where paystatus='pending';
delete from purchase where paystatus='pending'
*
--The deleted purchaseid act as a foreign in other table
ERROR at line 1:
ORA-02292: integrity constraint (SYSTEM.SYS_C008335) violated - child record
found

29. set employee from Tirunelveli status inactive

SQL> update employee
  2  set status='inactive' where emp_address='tirunelveli';

1 row updated.

SQL> select emp_id,status from employee;

    EMP_ID STATUS
---------- --------------------
       101 active
       102 active
       103 inactive
30. Delete inactive employees

SQL> delete from employee where status='inactive';

1 row deleted.

SQL> select emp_id,status from employee;

    EMP_ID STATUS
---------- --------------------
       101 active
       102 active

SQL> rollback;

Rollback complete.
-------------------------------------------------------------------------------------

31. all details from employee
SQL> select * from employee
  2  ;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
active                      101 manoj                     44000

         2 david@gmail.com
madurai                                            12-FEB-26
active                      102 david                     33000

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------

         3 praveen@gmail.com
tirunelveli                                        12-FEB-26
active                      103 praveen                   22000

32. To get inventoryid and currentstock from inventory
SQL> select inventoryid,currentstock from inventory;

INVENTORYID CURRENTSTOCK
----------- ------------
         11           80

33. To get the details of payment status in pending
SQL> select * from purchase where paystatus='pending';

PURCHASEID SUPPLIERID PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID
---------- ---------- --------- ----------- -------------------- ----------
         2          2 05-FEB-26         240 pending                     102
         3          1 12-FEB-26        2000 pending                     101

34. To get employees who are not working

SQL> select * from employee where status='inactive'
  2  ;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         3 praveen@gmail.com
tirunelveli                                        12-FEB-26
inactive                    103 praveen                   22000

35. To get the details of employee who are getting salary more than 40000

SQL> select * from employee where salary>40000;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
active                      101 manoj                     44000

36. show expense types

EXPENSETYPE
--------------------------------------------------
utilities
purchase
utilities

36. show Unique expense types

SQL> select distinct expensetype from expense;

EXPENSETYPE
--------------------------------------------------
utilities
purchase

37.show payment status not in pending

SQL> select * from purchase where paystatus not in('pending','cancelled');

PURCHASEID SUPPLIERID PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID
---------- ---------- --------- ----------- -------------------- ----------
         1          1 29-JAN-26         200 completed                   101

38. show expenses not between 2000 and 2999

SQL> select expenseid,amount from expense where amount not between 2000 and 2999;

 EXPENSEID     AMOUNT
---------- ----------
         3       3000
39. show details of available stock in range of 1 to 10

SQL> select * from inventory where currentstock between 1 and 10;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         13          3         89         82            7 13-FEB-26
         14          1         30         21            9 15-FEB-26

40. show manager details in medical

SQL> select * from employee where managerid is null;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         1 manoj@gmail.com
madurai                                            12-FEB-26
active                      101 manoj                     44000

41. select details from lastupdated date from inventory 
SQL> select inventoryid, updateddate from inventory where updateddate is not null;

INVENTORYID UPDATEDDA
----------- ---------
         12 11-FEB-26
         13 13-FEB-26
         14 15-FEB-26

42. show inventory order by currentstock.

SQL> select inventoryid,currentstock from inventory order by currentstock;

INVENTORYID CURRENTSTOCK
----------- ------------
         13            7
         14            9
         12           35
         10           35
         15           35
         11           80

6 rows selected.

43. show inventory order by currentstock and inventoryid;

SQL> select inventoryid,currentstock from inventory order by currentstock,inventoryid;

INVENTORYID CURRENTSTOCK
----------- ------------
         13            7
         14            9
         10           35
         12           35
         15           35
         11           80

6 rows selected.

44. Show Current Stock in Descending Order.

SQL>  select inventoryid,currentstock from inventory order by currentstock desc;

INVENTORYID CURRENTSTOCK
----------- ------------
         11           80
         12           35
         10           35
         15           35
         14            9
         13            7

6 rows selected.

45. Show Unique Expense Types

SQL> select distinct expensetype from expense;

EXPENSETYPE
--------------------------------------------------
utilities
purchase

46. Count Total Employees

SQL> select count(*) from employee;

  COUNT(*)
----------
         3

47. Show Average Employee Salary.
SQL> select avg(salary) from employee;

AVG(SALARY)
-----------
      33000

48. Show highest purchase amount.

SQL> select max(totalamount) as highestpurchase from purchase;

HIGHESTPURCHASE
---------------
           2000
49. Show Lowest Purchase amount.

SQL> select min(totalamount) as lowestpurchase from purchase;

LOWESTPURCHASE
--------------
           200
50. Count the unpaid purchases.

SQL> select count(paystatus) from purchase where paystatus='pending';

  COUNT(*)
----------
         2
51. Count Distinct Paystatus from Purchase Table

SQL> select count(paystatus) from purchase;

COUNT(PAYSTATUS)
----------------
               3

SQL> select count(distinct(paystatus)) from purchase;

COUNT(DISTINCT(PAYSTATUS))
--------------------------
                         2
52. Show Total Stocks available in Inventory.
 
SQL> select sum(currentstock) as totalstock from inventory;

TOTALSTOCK
----------
       201
53. Count Employee by status and salary
SQL> select status,count(*) from employee group by status,salary;

STATUS                 COUNT(*)
-------------------- ----------
active                        1
active                        1
inactive                      1

54. Count Purchases by payment status.
SQL> select paystatus,count(*) from purchase group by paystatus;

PAYSTATUS              COUNT(*)
-------------------- ----------
completed                     1
pending                       2

55. Show roles with average salary above 30000.
SQL> select role_id,salary from employee;

   ROLE_ID     SALARY
---------- ----------
         1      44000
         2      33000
         3      22000
         2      29000

SQL> select role_id,avg(salary) from employee group by role_id having avg(salary)>30000;

   ROLE_ID AVG(SALARY)
---------- -----------
         1       44000
         2       31000
56. Show employee statuses with more than 2 employees
SQL> select status,count(*) from employee group by status having count(*)>2;

STATUS                 COUNT(*)
-------------------- ----------
active                        3

57. Show Standard Deviation of Employee Salary.

SQL> select stddev(salary) as standarddeviation from employee;

STANDARDDEVIATION
-----------------
       9201.44916
58. Show Variance of total purchase amount.

SQL> select variance(totalamount) from purchase;

VARIANCE(TOTALAMOUNT)
---------------------
           1056533.33
59. Show Median Salary by role
SQL> select role_id,median(salary) as role_median from employee group by role_id order by role_median;

   ROLE_ID ROLE_MEDIAN
---------- -----------
         3       22000
         2       31000
         1       44000
60.show all salary statistics by employee.
SQL> select avg(salary),stddev(salary),variance(salary),median(salary) from employee;

AVG(SALARY) STDDEV(SALARY) VARIANCE(SALARY) MEDIAN(SALARY)
----------- -------------- ---------------- --------------
      32000     9201.44916       84666666.7          31000
61. Show Role names in Lower case
SQL> select lower(role_name) from role;

LOWER(ROLE_NAME)
--------------------
manager
cashier
seller

62.Show Role names in Upper Case
SQL> select upper(role_name) from role;

UPPER(ROLE_NAME)
--------------------
MANAGER
CASHIER
SELLER

63. Show role names in initcap
SQL> select initcap(role_name) from role;

INITCAP(ROLE_NAME)
--------------------
Manager
Cashier
Seller

64. Concatenate employee with id.
SQL> select concat(name,'(ID:'||emp_id||')') as emplabel from employee;

EMPLABEL
-----------------------------------------------------------------
manoj(ID:101)
david(ID:102)
praveen(ID:103)
madhu(ID:105)

65. Show first 3 characters of employee name.
SQL> select name,substr(name,1,3) as shortnames from employee;

NAME                 SHORTNAMES
-------------------- ------------
manoj                man
david                dav
praveen              pra
madhu                mad

66.show length of role names.
SQL> select role_name,length(role_name) as rolelength from role;

ROLE_NAME            ROLELENGTH
-------------------- ----------
manager                       7
Cashier                       7
Seller                        6

67. Show position of e in payment status.
SQL> select paystatus,instr(paystatus,'e') as pos_a from purchase;

PAYSTATUS                 POS_A
-------------------- ----------
completed                     6
pending                       2
pending                       2

68. Trim the employee Address.
SQL> select trim(emp_address) as add_trim from employee;

ADD_TRIM
--------------------------------------------------
madurai
madurai
tirunelveli
madurai

69. Left Trim the employee address.
SQL> select ltrim(emp_address) as add_trim from employee;

ADD_TRIM
--------------------------------------------------
madurai
madurai
tirunelveli
madurai

70. Right Trim the employee address.
SQL> select rtrim(emp_address) as add_trim from employee;

ADD_TRIM
--------------------------------------------------
madurai
madurai
tirunelveli
madurai

71. Replace a with @ in employee names.

SQL> select replace(name,'a','@') as namewith from employee;

NAMEWITH
--------------------
m@noj
d@vid
pr@veen
m@dhu
72. Reverse the Role Names.

SQL> select reverse(role_name) as role_reverse from role;

ROLE_REVERSE
--------------------
reganam
reihsaC
relleS
73. Show the Ascii values of first character in employee name
SQL> select name,ascii(substr(name,1,1)) as firstascii from employee;

NAME                 FIRSTASCII
-------------------- ----------
manoj                       109
david                       100
praveen                     112
madhu                       109

74. pad employee id with trailing zeros.
SQL> select lpad(emp_id,5,'0') as padid from employee;

PADID
--------------------
00101
00102
00103
00105
75. pad employee id with leading zeros.
SQL> select rpad(emp_id,5,'0') as padid from employee;

PADID
--------------------
10100
10200
10300
10500
76. Display salary in thousands
SQL> select salary,round(salary/1000,2) as salaryinthousands from employee;

    SALARY SALARYINTHOUSANDS
---------- -----------------
     44000                44
     33000                33
     22000                22
     29000                29
77. Truncate purchase total amount to whole amount.
SQL> select totalamount,trunc(totalamount) as trunctotal from purchase;

TOTALAMOUNT TRUNCTOTAL
----------- ----------
        201        200
        243        240
       2000       2000
78. show odd/even of employee id using mod
SQL> select emp_id,mod(emp_id,2) as oddeven from employee;

    EMP_ID    ODDEVEN
---------- ----------
       101          1
       102          0
       103          1
       105          1
79. Show absolute difference of salary minus 30000
SQL> select salary,abs(salary-30000) from employee;

    SALARY ABS(SALARY-30000)
---------- -----------------
     44000             14000
     33000              3000
     22000              8000
     29000              1000
80. Show ceiling of salary i thousands
SQL> select salary,ceil(salary/1000) as ceilsalary from employee;

    SALARY CEILSALARY
---------- ----------
     44000         44
     33000         33
     22000         22
     29000         29
81. show flooring of purchase amount ins 10's
SQL> select totalamount,floor(totalamount/100) as flooramount from purchase;

TOTALAMOUNT FLOORAMOUNT
----------- -----------
        200           2
        240           2
       2000          20
82. Show square root of purchase id.
SQL> select purchaseid,sqrt(purchaseid) from purchase
  2  ;

PURCHASEID SQRT(PURCHASEID)
---------- ----------------
         1                1
         2       1.41421356
         3       1.73205081
83. Show square of employee id.

SQL> select emp_id, power(emp_id,2) as idsqr from employee;

    EMP_ID      IDSQR
---------- ----------
       101      10201
       102      10404
       103      10609
       105      11025
84. show sign of salary relative to 30000.

SQL> select name,sign(salary-30000) from employee;

NAME                 SIGN(SALARY-30000)
-------------------- ------------------
manoj                                 1
david                                 1
praveen                              -1
madhu                                -1

85. Show natural log of employee salary

SQL> select name,ln(salary) from employee;

NAME                 LN(SALARY)
-------------------- ----------
manoj                10.6919449
david                10.4042628
praveen              9.99879773
madhu                10.2750511
86. Show base 10 log of expense amount.
SQL> select totalamount,log(10,totalamount) from purchase;

TOTALAMOUNT LOG(10,TOTALAMOUNT)
----------- -------------------
        200             2.30103
        240          2.38021124
       2000             3.30103
87. Exponent value of employee id.
SQL> select emp_id,exp(emp_id/1000) as expvalue from employee;

    EMP_ID   EXPVALUE
---------- ----------
       101 1.10627664
       102 1.10738347
       103 1.10849141
       105 1.11071061
88. Show maximum salary.
SQL> select name,greatest(salary,40000,60000) as maxsalary from employee;

NAME                  MAXSALARY
-------------------- ----------
manoj                     60000
david                     60000
praveen                   60000
madhu                     60000

89. Show minimum purchase amount.
SQL> select purchaseid,least(totalamount,1000,5000) as minamount from purchase;

PURCHASEID  MINAMOUNT
---------- ----------
         1        200
         2        240
         3       1000

90.Show random factor form purchase id.

SQL> select purchaseid,DBMS_RANDOM.VALUE as randomfactor from purchase;

PURCHASEID RANDOMFACTOR
---------- ------------
         1   .393484386
         2   .811714684
         3   .754767466
91. Show employee hiredate+12 months.

SQL> select name,add_months(joindate,12) as oneyearlater from employee;

NAME                 ONEYEARLA
-------------------- ---------
manoj                12-FEB-27
david                12-FEB-27
praveen              12-FEB-27
madhu                20-FEB-27

92. Show Purchase date after 3 months.
SQL> select purchaseid,add_months(purchasedate,3) as quaterlater from purchase;

PURCHASEID QUATERLAT
---------- ---------
         1 29-APR-26
         2 05-MAY-26
         3 12-MAY-26
93. No.of months since date of joining.
SQL> select name,months_between(sysdate,joindate) as nodays from employee;

NAME                     NOMONS
-------------------- ----------
manoj                .301549432
david                .301508363
praveen              .301493802
madhu                .026876867

94.Last day of ExpenseMonth.
SQL> select expenseid,last_day(expensedate) from expense;

 EXPENSEID LAST_DAY(
---------- ---------
         1 28-FEB-26
         2 28-FEB-26
         3 28-FEB-26
95. Show nex Friday from purchasedate
SQL> select purchaseid,next_day(purchasedate,'friday') from purchase;

PURCHASEID NEXT_DAY(
---------- ---------
         1 30-JAN-26
         2 06-FEB-26
         3 13-FEB-26
96. show purchase date + 7 Days.
SQL> select purchasedate,purchasedate+7 as deliverydate from purchase;
PURCHASED DELIVERYD
--------- ---------
29-JAN-26 05-FEB-26
05-FEB-26 12-FEB-26
12-FEB-26 19-FEB-26
97. Show days between purchasedate and delivery date.
SQL> select purchaseid,deliverydate-purchasedate from purchase;

PURCHASEID DELIVERYDATE-PURCHASEDATE
---------- -------------------------
         1                         7
         2                         7
         3                         7
95. show delivery date - 3 days.
SQL> select purchaseid,deliverydate-3 from purchase;

PURCHASEID DELIVERYD
---------- ---------
         1 02-FEB-26
         2 09-FEB-26
         3 16-FEB-26
96. String to Date.
SQL> select to_date('2026-03-03','yyyy-mm-dd') from dual;

TO_DATE('
---------
03-MAR-26
97. Date to String.
SQL> select purchaseid,to_char(purchasedate,'dd-mon-yyyy') from purchase;

PURCHASEID TO_CHAR(PURCHASEDATE
---------- --------------------
         1 29-jan-2026
         2 05-feb-2026
         3 12-feb-2026

98. Show Join month of Employee.
SQL> select name,trunc(joindate,'mon') as joinmonth from employee;

NAME                 JOINMONTH
-------------------- ---------
manoj                01-FEB-26
david                01-FEB-26
praveen              01-FEB-26
madhu                01-FEB-26

99.Show purchase day's firsy day in the year.
SQL> select purchaseid,trunc(purchasedate,'yyyy') from purchase;

PURCHASEID TRUNC(PUR
---------- ---------
         1 01-JAN-26
         2 01-JAN-26
         3 01-JAN-26
100.Show join year of employee
SQL> select name,extract(year from joindate) as hireyear from employee;

NAME                   HIREYEAR
-------------------- ----------
manoj                      2026
david                      2026
praveen                    2026
madhu                      2026
101. extract month from join date
SQL> select name,extract(month from joindate) as hireyear from employee;

NAME                  HIREMONTH
-------------------- ----------
manoj                         2
david                         2
praveen                       2
madhu                         2

102. extract day of purchasedate.
SQL> select purchaseid,extract(day from purchasedate) as purchasedate from purchase;

PURCHASEID PURCHASEDATE
---------- ------------
         1           29
         2            5
         3           12

103. round year
SQL> select name,round(joindate,'yyyy') as roundyear from employee;

NAME                 ROUNDYEAR
-------------------- ---------
manoj                01-JAN-26
david                01-JAN-26
praveen              01-JAN-26
madhu                01-JAN-26

104. Round Month
SQL> select purchaseid,round(purchasedate,'mon') as roundmonth from purchase;

PURCHASEID ROUNDMONT
---------- ---------
         1 01-FEB-26
         2 01-FEB-26
         3 01-FEB-26

105. Round Day
SQL> select purchaseid,round(purchasedate,'dd') as rounday from purchase;

PURCHASEID  ROUNDDAY
---------- ---------
         1 29-JAN-26
         2 05-FEB-26
         3 12-FEB-26

106.Format Salary of Employee.
SQL> select name,to_char(salary,'99,999') as formatedsalary from employee;

NAME                 FORMATE
-------------------- -------
manoj                 44,000
david                 33,000
praveen               22,000
madhu                 29,000 
107. Decode employee status to descriptive text.
SQL> select status,decode(status,'active','working','inactive','onleave') as status_desc from employee;

STATUS               STATUS_
-------------------- -------
active               working
active               working
inactive             onleave
active               working
108. Show no.of weeks have been employee working.
SQL> select trunc(sysdate-joindate)/7 as weekdiff from employee;

  WEEKDIFF
----------
1.57142857
1.57142857
1.57142857
.285714286
109. show no.of months have been employee working.
SQL> select trunc(sysdate-joindate)/30 as monthdiff from employee;

 MONTHDIFF
----------
.366666667
.366666667
.366666667
.066666667
110. Decode purchase status to descriptive text.
PAYSTATUS            STATUS
-------------------- ------
completed            paid
pending              unpaid
pending              unpaid
111. show purchase status contains p
SQL> select purchaseid,paystatus from purchase where paystatus like '%p%';

PURCHASEID PAYSTATUS
---------- --------------------
         1 completed
         2 pending
         3 pending
112. show purchase status ends with p
SQL> select purchaseid,paystatus from purchase where paystatus like '%p';

no rows selected

113. show purchase status starts with p
SQL> select purchaseid,paystatus from purchase where paystatus like 'p%';

PURCHASEID PAYSTATUS
---------- --------------------
         2 pending
         3 pending
114. show purchase status ends with d.
SQL> select purchaseid,paystatus from purchase where paystatus like '%d';

PURCHASEID PAYSTATUS
---------- --------------------
         1 completed
115. Show expense description contains bill.
SQL> select expenseid,description from expense where description like '%bill%';

 EXPENSEID
----------
DESCRIPTION
--------------------------------------------------------------------------------
         1
current bill

         2
medicine bill
116. Show expense description not contains bill.
SQL> select expenseid,description from expense where description not 'like '%bill%';
ERROR:
ORA-01756: quoted string not properly terminated


SQL> select expenseid,description from expense where description not like '%bill%';

 EXPENSEID
----------
DESCRIPTION
--------------------------------------------------------------------------------
         3
fridge repair
117.Show employee name where second letter is a .
SQL> select name from employee where name like '_a%';

NAME
--------------------
manoj
david
madhu
118. Show employee name where thir
SQL> select name from employee where name like '__n%';

NAME
--------------------
manoj
119.
SQL> select name from employee where name like '%o_';

NAME
--------------------
manoj
120. To_Number
SQL> select to_number(12345) from dual;

TO_NUMBER('12345')
----------------
           12345

SQL> select to_number('manoj') from dual;
select to_number('manoj') from dual
                 *
ERROR at line 1:
ORA-01722: invalid number

121. Merge 
SQL> create table employee1 as select * from employee where 1=0;

Table created.
SQL>
SQL> MERGE INTO EMPLOYEE1 e
  2  USING EMPLOYEE t
  3  ON (e.emp_id = t.emp_id)
  4  WHEN MATCHED THEN
  5      UPDATE SET e.salary = t.salary, e.status = t.status, e.joindate = t.joindate
  6  WHEN NOT MATCHED THEN
  7      INSERT (emp_id,name,salary, emp_email, status, joindate, managerid)
  8      VALUES (t.emp_id,t.name,t.salary, t.emp_email, t.status, t.joindate, t.managerid);

4 rows merged.
SQL> select emp_id, name from employee1;

    EMP_ID NAME
---------- --------------------
       105 madhu
       101 manoj
       103 praveen
       102 david
122. Prompt

SQL> accept emp_id number prompt"Enter Employee id : ";
Enter Employee id : 105
SQL> select * from employee where emp_id=&emp_id;
old   1: select * from employee where emp_id=&emp_id
new   1: select * from employee where emp_id=       105

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY
-------------------- ---------- -------------------- ----------
         2 madhu@gmail.com
madurai                                            20-FEB-26        101
active                      105 madhu                     29000


SQL> accept role char prompt"Enter Role: ";
Enter Role: manager
SQL> select * from role where role_name=&role;
old   1: select * from role where role_name=&role
new   1: select * from role where role_name=manager
select * from role where role_name=manager
                                   *
ERROR at line 1:
ORA-00904: "MANAGER": invalid identifier
SQL> select * from role where role_name='&role';
old   1: select * from role where role_name='&role'
new   1: select * from role where role_name='manager'

   ROLE_ID ROLE_NAME
---------- --------------------
ROLE_DESC
--------------------------------------------------
         1 manager
manages all employees


SQL> select to_char(joindate,'day-month-year') from employee;

TO_CHAR(JOINDATE,'DAY-MONTH-YEAR')
--------------------------------------------------------------------------------
thursday -february -twenty twenty-six
thursday -february -twenty twenty-six
thursday -february -twenty twenty-six
friday   -february -twenty twenty-six

SQL> select to_char(joindate,'dd-day-month-year') from employee;

TO_CHAR(JOINDATE,'DD-DAY-MONTH-YEAR')
--------------------------------------------------------------------------------
12-thursday -february -twenty twenty-six
12-thursday -february -twenty twenty-six
12-thursday -february -twenty twenty-six
20-friday   -february -twenty twenty-six

SQL> select emp_address from employee;

EMP_ADDRESS
--------------------------------------------------
madurai
madurai
tirunelveli
madurai

SQL> select emp_address,count(*) from employee group by emp_address;

EMP_ADDRESS                                          COUNT(*)
-------------------------------------------------- ----------
madurai                                                     3
tirunelveli                                                 1



