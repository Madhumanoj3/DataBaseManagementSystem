1. Before Insert

SQL> insert into employee(emp_id,name,role_id) values(112,'nandish',3);
Employee table was accessed. Statement complete.

1 row created.

SQL> select emp_id,joindate from employee;

    EMP_ID JOINDATE
---------- ---------
       101 12-FEB-26
       102 12-FEB-26
       112

12 rows selected.

SQL> create or replace trigger trg_emp_joindate
  2  before insert on employee
  3  for each row
  4  begin
  5    :new.joindate := sysdate;
  6  end;
  7  /

Trigger created.

SQL> insert into employee(emp_id,name,role_id) values(113,'nandish',3);
Employee table was accessed. Statement complete.

1 row created.

SQL> select emp_id,joindate from employee;

    EMP_ID JOINDATE
---------- ---------
       101 12-FEB-26
       102 12-FEB-26
       112
       113 17-MAR-26

13 rows selected.

2. After Insert


SQL> insert into purchasedetails ( medicineid, quantity,unitprice) values (3,20,40);

1 row created.

SQL> select * from purchasedetails;

PURCHASEID    BATCHID MEDICINEID   QUANTITY  UNITPRICE   SUBTOTAL
---------- ---------- ---------- ---------- ---------- ----------
                               3         20         40

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         13          3         89         82            7 13-FEB-26
         14          5         30         21            9 15-FEB-26

6 rows selected.

SQL> create or replace trigger trg_inventory_add
  2  after insert on purchasedetails
  3  for each row
  4  begin
  5    update inventory
  6    set stockin = stockin + :new.quantity
  7    where medicineid = :new.medicineid;
  8  end;
  9  /

Trigger created.

SQL> insert into purchasedetails ( medicineid, quantity,unitprice) values (5,20,40);

1 row created.

PURCHASEID    BATCHID MEDICINEID   QUANTITY  UNITPRICE   SUBTOTAL
---------- ---------- ---------- ---------- ---------- ----------
                               3         20         40
                               5         20         40
6 rows selected.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         13          3         89         82            7 13-FEB-26
         14          5         50         21            9 15-FEB-26 

6 rows selected.

3. Before Update
SQL> update employee
  2  set salary=salary-25000 where salary<25000;
Employee table was accessed. Statement complete.

2 rows updated.

SQL> select emp_id,salary from employee where salary<0;

    EMP_ID     SALARY
---------- ----------
       103      -4000
       300      -4000

SQL> update employee
  2  set salary=salary+25000 where salary<25000;
Employee table was accessed. Statement complete.

2 rows updated.

SQL> select emp_id,salary from employee where salary<0;

no rows selected

SQL> create or replace trigger trg_salary_check
  2  before update of salary on employee
  3  for each row
  4  begin
  5    if :new.salary < :old.salary then
  6       raise_application_error(-20001,'salary cannot decrease');
  7    end if;
  8  end;
  9  /

Trigger created.

SQL> update employee
  2  set salary=salary-25000 where salary<25000;
update employee
       *
ERROR at line 1:
ORA-20001: salary cannot decrease
ORA-06512: at "SYSTEM.TRG_SALARY_CHECK", line 3
ORA-04088: error during execution of trigger 'SYSTEM.TRG_SALARY_CHECK'

4. After Update
SQL> select stockin,stockout,currentstock from inventory;

   STOCKIN   STOCKOUT CURRENTSTOCK
---------- ---------- ------------
       100         20           80
        67         32           35
        89         82            7
        50         21            9
        40          5           35
        40          5           35

6 rows selected.

SQL> update inventory
  2  set stockin=stockin+10;

6 rows updated.

SQL> select stockin,stockout,currentstock from inventory;

   STOCKIN   STOCKOUT CURRENTSTOCK
---------- ---------- ------------
       110         20           80
        77         32           35
        99         82            7
        60         21            9
        50          5           35
        50          5           35

SQL> create or replace trigger trg_inventory_log
  2  after update on inventory
  3  for each row
  4  begin
  5  dbms_output.put_line('inventory updated');
  6  dbms_output.put_line('id: ' || :old.inventoryid);
  7  dbms_output.put_line('old stock: ' || :old.currentstock);
  8  dbms_output.put_line('new stock: ' || :new.currentstock);
  9  end;
 10  /

Trigger created.

6 rows selected.
SQL> update inventory
  2  set stockin=stockin+10;
inventory updated
id: 11
old stock: 80
new stock: 90
inventory updated
id: 12
old stock: 35
new stock: 45
inventory updated
id: 13
old stock: 7
new stock: 17
inventory updated
id: 14
old stock: 29
new stock: 39
inventory updated
id: 15
old stock: 35
new stock: 45
inventory updated
id: 10
old stock: 35
new stock: 45

6 rows updated.

SQL> select stockin,stockout,currentstock from inventory;

   STOCKIN   STOCKOUT CURRENTSTOCK
---------- ---------- ------------
       110         20           90
        77         32           45
        99         82           17
        60         21           39
        50          5           45
        50          5           45

6 rows selected.
 
5. Before Delete

SQL> delete from employee where emp_id=103;
Employee table was accessed. Statement complete.

1 row deleted.

SQL> rollback;

Rollback complete.

SQL> select * from employee where managerid is null;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY SAL_LEVEL
-------------------- ---------- -------------------- ---------- ---------------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     45000 high salary

SQL> select * from employee where role_id=1;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY SAL_LEVEL
-------------------- ---------- -------------------- ---------- ---------------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     45000 high salary


SQL> delete from employee where role_id=1;
delete from employee where role_id=1
            *
ERROR at line 1:
ORA-20002: manager cannot be deleted
ORA-06512: at "SYSTEM.TRG_NO_DELETE_MANAGER", line 3
ORA-04088: error during execution of trigger 'SYSTEM.TRG_NO_DELETE_MANAGER'

6. After Delete

SQL> select * from purchasedetails;

PURCHASEID    BATCHID MEDICINEID   QUANTITY  UNITPRICE   SUBTOTAL
---------- ---------- ---------- ---------- ---------- ----------
         1          1          5         20         10        200
         2          2          3         30          8        240
         3          3          1         40         50       2000
         1          1          5         20         10
                               3         20         40
                               5         20         40
6 rows selected.

SQL> delete from purchasedetails
  2  where purchaseid=1;

2 rows deleted.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1        100         20           80 08-FEB-26
         12          2         57         32           35 11-FEB-26
         13          3         79         82            7 13-FEB-26
         14          5         40         21            9 15-FEB-26
         15          4         30          5           35 15-FEB-26
         10          4         30          5           35 15-FEB-26

6 rows selected.

SQL> create or replace trigger trg_inventory_reduce
  2  after delete on purchasedetails
  3  for each row
  4  begin
  5    update inventory
  6    set stockout = stockout + :old.quantity
  7    where medicineid = :old.medicineid;
  8  end;
  9  /

SQL> delete from purchasedetails
  2  where purchaseid=3;
inventory updated
id: 11
old stock: 80
new stock: 30

1 row deleted.

SQL> select * from inventory;

INVENTORYID MEDICINEID    STOCKIN   STOCKOUT CURRENTSTOCK UPDATEDDA
----------- ---------- ---------- ---------- ------------ ---------
         11          1         90         60           30 08-FEB-26
         12          2         57         32           35 11-FEB-26
         13          3         79        112          -33 13-FEB-26
         14          5         40         21            9 15-FEB-26
         15          4         30          5           35 15-FEB-26
         10          4         30          5           35 15-FEB-26

6 rows selected.

8. Compound trigger

SQL> create or replace trigger trg_emp_salary_monitor
  2  for update of salary on employee
  3  compound trigger
  4    v_count number := 0;
  5    before statement is
  6    begin
  7      dbms_output.put_line('Starting salary update batch...');
  8    end before statement;
  9    after each row is
 10    begin
 11      v_count := v_count + 1;
 12      dbms_output.put_line('Updated Employee ID: ' || :OLD.EMP_ID ||
 13                           ' from ' || :OLD.salary || ' to ' || :NEW.salary);
 14    end after each row;
 15    after statement is
 16    begin
 17      dbms_output.put_line('Finished. Total employees affected: ' || v_count);
 18    end after statement;
 19
 20  end trg_emp_salary_monitor;
 21  /

Trigger created.

SQL> update employee
  2  set salary=salary+1000;

Starting salary update batch...
Updated Employee ID: 101 from 45000 to 46000
Updated Employee ID: 102 from 34000 to 35000
Updated Employee ID: 103 from 21000 to 22000
Updated Employee ID: 105 from 30000 to 31000
Updated Employee ID: 106 from 33000 to 34000
Updated Employee ID: 107 from 30000 to 31000
Updated Employee ID: 108 from 39000 to 40000
Updated Employee ID: 110 from  to
Updated Employee ID: 111 from 36000 to 37000
Updated Employee ID: 104 from 51000 to 52000
Updated Employee ID: 112 from  to
Updated Employee ID: 300 from 21000 to 22000
Updated Employee ID: 113 from  to
Finished. Total employees affected: 13
Employee table was accessed. Statement complete.

