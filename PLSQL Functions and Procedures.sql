Procedures
1.

SQL> create or replace procedure add_role
  2  is
  3  begin
  4  insert into role values(&rid,&rname,&rdesc);
  5  end;
  6  /
Enter value for rid: 11
Enter value for rname: 'attender'
Enter value for rdesc: 'attend the customers'
old   4: insert into role values(&rid,&rname,&rdesc);
new   4: insert into role values(11,'attender','attend the customers');

Procedure created.

SQL> exec add_role;

PL/SQL procedure successfully completed.

SQL> select * from role;

   ROLE_ID ROLE_NAME            ROLE_DESC
---------- -------------------- -------------------------
         1 manager              manages all employees
         2 Cashier              manages all accounts
         3 Seller               deals with customer
         4 sweeper              cleans the medical
         5 owner                owner of the medical
         6 temporary            works temporary
        11 attender             attend the customers

7 rows selected.

2.

SQL> create or replace procedure add_emp(p_id number,p_name varchar2)
  2  is
  3  begin
  4  insert into employee(emp_id,name)
  5  values(p_id,p_name);
  6  end;
  7  /

Procedure created.

SQL> exec add_emp(&id,&name,&role_id);
Enter value for id: 201
Enter value for name: 'staff 12'
Enter value for role_id: 5

PL/SQL procedure successfully completed.

3.

SQL> create or replace procedure get_purchase(p_id number,p_amt out number)
  2  is
  3  begin
  4  select totalamount into p_amt
  5  from purchase
  6  where purchaseid=p_id;
  7  end;
  8  /

Procedure created.

SQL> execute
Usage: EXEC[UTE] statement
SQL> declare
  2  v_amt number;
  3  begin
  4  get_purchase(&pid,v_amt);
  5  dbms_output.put_line(v_amt);
  6  end;
  7  /
Enter value for pid: 3
old   4: get_purchase(&pid,v_amt);
new   4: get_purchase(3,v_amt);
2000

Enter value for pid: 0
old   4: get_purchase(&pid,v_amt);
new   4: get_purchase(0,v_amt);
declare
*
ERROR at line 1:
ORA-01403: no data found
ORA-06512: at "SYSTEM.GET_PURCHASE", line 4
ORA-06512: at line 4

PL/SQL procedure successfully completed.

4.

SQL> create or replace procedure inc_salary(p_id in number,p_sal in out number)
  2  is
  3  begin
  4  update employee
  5  set salary=salary+p_sal
  6  where emp_id=p_id;
  7  select salary into p_sal
  8  from employee where emp_id=p_id;
  9  end;
 10  /

Procedure created.

SQL> declare
  2  v_sal number:=1000;
  3  begin
  4  inc_salary(&eid,v_sal);
  5  dbms_output.put_line(v_sal);
  6  end;
  7  /
Enter value for eid: 101
old   4: inc_salary(&eid,v_sal);
new   4: inc_salary(101,v_sal);
Starting salary update batch...
Updated Employee ID: 101 from 48010 to 49010
Finished. Total employees affected: 1
Employee table was accessed. Statement complete.
49010

PL/SQL procedure successfully completed.

5.
SQL> create or replace procedure show_emp(p_cur out sys_refcursor)
  2  is
  3  begin
  4  open p_cur for
  5  select emp_id from employee;
  6  end;
  7  /

Procedure created.

SQL> declare
  2  c sys_refcursor;
  3  v_id employee.emp_id%type;
  4  begin
  5  show_emp(c);
  6  loop
  7  fetch c into v_id;
  8  exit when c%notfound;
  9  dbms_output.put_line(v_id);
 10  end loop;
 11  close c;
 12  end;
 13  /

101
102
103
104
105
106
107
108
110
111
112
113
201
300

PL/SQL procedure successfully completed.

6.
SQL> create or replace procedure add_role_safe(p_id number)
  2  is
  3  begin
  4  insert into role(role_id) values(p_id);
  5  exception
  6  when dup_val_on_index then
  7  dbms_output.put_line('duplicate role');
  8  end;
  9  /

Procedure created.

SQL> exec add_role_safe(&rid);
Enter value for rid: 98

PL/SQL procedure successfully completed.

SQL> exec add_role_safe(&rid);
Enter value for rid: 2
duplicate role

PL/SQL procedure successfully completed.

7.
SQL> create or replace procedure update_status(p_id number)
  2  is
  3  begin
  4  update employee
  5  set status='active'
  6  where emp_id=p_id;
  7  end;
  8  /

Procedure created.

SQL> select emp_id,status from employee fetch first 4 rows only;

    EMP_ID STATUS
---------- --------------------
       101 active
       102 active
       103 inactive
       105 active

SQL> exec update_status(&eid);
Enter value for eid: 103
Employee table was accessed. Statement complete.

PL/SQL procedure successfully completed.

SQL> select emp_id,status from employee fetch first 4 rows only;

    EMP_ID STATUS
---------- --------------------
       101 active
       102 active
       103 active
       105 active

8.

SQL> create or replace procedure delete_exp(p_id number)
  2  is
  3  begin
  4  delete from expense
  5  where expenseid=p_id;
  6  end;
  7  /

Procedure created.


SQL> select expenseid from expense;

 EXPENSEID
----------
         1 
         2
         3

SQL> exec delete_exp(&id);
Enter value for id: 1

PL/SQL procedure successfully completed.


SQL> select expenseid from expense;

 EXPENSEID
----------
         2
         3

9.

SQL> create or replace procedure show_purchase
  2  is
  3  cursor c1 is select purchaseid from purchase;
  4  begin
  5  for r in c1 loop
  6  dbms_output.put_line(r.purchaseid);
  7  end loop;
  8  end;
  9  /

Procedure created.

SQL> exec show_purchase;
1
2
3
4
5
6

PL/SQL procedure successfully completed.

10.
SQL> create or replace procedure low_stock
  2  is
  3  begin
  4  for r in (select inventoryid from inventory where currentstock<10)
  5  loop
  6  dbms_output.put_line(r.inventoryid);
  7  end loop;
  8  end;
  9  /

Procedure created.

SQL> exec low_stock;
14

PL/SQL procedure successfully completed.


Functions
1.
SQL> set serveroutput on;
SQL> create or replace function total_emp
  2  return number
  3  is
  4  v_count number;
  5  begin
  6  select count(*) into v_count from employee;
  7  return v_count;
  8  end;
  9  /

Function created.

SQL> begin
  2  dbms_output.put_line(total_emp);
  3  end;
  4  /
13

PL/SQL procedure successfully completed.

SQL> create or replace function get_salary(p_id number)
  2  return number
  3  is
  4  v_sal number;
  5  begin
  6  select salary into v_sal
  7  from employee
  8  where emp_id=p_id;
  9  return v_sal;
 10  end;
 11  /

Function created.
2.
SQL> select get_salary(&p_id) from dual;
Enter value for p_id: 101
old   1: select get_salary(&p_id) from dual
new   1: select get_salary(101) from dual

GET_SALARY(101)
---------------
          46010

SQL> /
Enter value for p_id: 105
old   1: select get_salary(&p_id) from dual
new   1: select get_salary(105) from dual

GET_SALARY(105)
---------------
          31010

3.

SQL> create or replace function emp_count(p_sal number,p_status varchar2)
  2  return number
  3  is
  4  v_count number;
  5  begin
  6  select count(*) into v_count
  7  from employee
  8  where salary>p_sal and status=p_status;
  9  return v_count;
 10  end;
 11  /

Function created.

SQL> select salary,status from employee;

    SALARY STATUS
---------- --------------------
     46010 inactive
     35010 active
     22010 inactive
     31010 active
     34010 active
     31010 active
     40010 active
           active
     37010 active
     52010 junior
           active

    SALARY STATUS
---------- --------------------
     22010 active
           active

13 rows selected.

SQL> select emp_count(&sal,&status) from dual;
Enter value for sal: 30000
Enter value for status: 'active'
old   1: select emp_count(&sal,&status) from dual
new   1: select emp_count(30000,'active') from dual

EMP_COUNT(30000,'ACTIVE')
-------------------------
                        6

SQL> /
Enter value for sal: 25000
Enter value for status: 'inactive'
old   1: select emp_count(&sal,&status) from dual
new   1: select emp_count(25000,'inactive') from dual

EMP_COUNT(25000,'INACTIVE')
---------------------------
                          1

4.
SQL> create or replace procedure inc_salary(p_id in number,p_sal in out number)
  2  is
  3  begin
  4  update employee
  5  set salary=salary+p_sal
  6  where emp_id=p_id;
  7  select salary into p_sal
  8  from employee where emp_id=p_id;
  9  end;
 10  /

Procedure created.

SQL> /

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY SAL_LEVEL
-------------------- ---------- -------------------- ---------- ---------------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     47010 high salary


SQL> declare
  2  v_sal number:=1000;
  3  begin
  4  inc_salary(&eid,v_sal);
  5  dbms_output.put_line(v_sal);
  6  end;
  7  /
Enter value for eid: 101
old   4: inc_salary(&eid,v_sal);
new   4: inc_salary(101,v_sal);

PL/SQL procedure successfully completed.

SQL> select * from employee where emp_id=101;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY SAL_LEVEL
-------------------- ---------- -------------------- ---------- ---------------
         1 manoj@gmail.com
madurai                                            12-FEB-26
inactive                    101 manoj                     48010 high salary


SQL> create or replace function get_emp(p_id number)
  2  return employee%rowtype
  3  is
  4  v_emp employee%rowtype;
  5  begin
  6  select * into v_emp
  7  from employee
  8  where emp_id=p_id;
  9  return v_emp;
 10  end;
 11  /

Function created.

SQL> declare
  2  v_emp employee%rowtype;
  3  begin
  4  v_emp := get_emp(&pid);
  5  dbms_output.put_line(v_emp.name);
  6  end;
  7  /
Enter value for pid: 101
old   4: v_emp := get_emp(&pid);
new   4: v_emp := get_emp(101);
manoj

PL/SQL procedure successfully completed.

SQL> /
Enter value for pid: 108
old   4: v_emp := get_emp(&pid);
new   4: v_emp := get_emp(108);
gobson

PL/SQL procedure successfully completed.

SQL>
SQL> /
Enter value for pid: 211
old   4: v_emp := get_emp(&pid);
new   4: v_emp := get_emp(211);
declare
*
ERROR at line 1:
ORA-01403: no data found
ORA-06512: at "SYSTEM.GET_EMP", line 6
ORA-06512: at line 4

5.
SQL> create or replace function show_inventory
  2  return sys_refcursor
  3  is
  4  v_cur sys_refcursor;
  5  begin
  6  open v_cur for
  7  select * from inventory;
  8  return v_cur;
  9  end;
 10  /

Function created.

SQL> declare
  2  c sys_refcursor;
  3  v_rec inventory%rowtype;
  4  begin
  5  c := show_inventory;
  6  loop
  7  fetch c into v_rec;
  8  exit when c%notfound;
  9  dbms_output.put_line(v_rec.inventoryid );
 10  dbms_output.put_line(v_rec.updateddate );
 11  end loop;
 12  close c;
 13  end;
 14  /
11
08-FEB-26
12
26-MAR-26
13
13-FEB-26
14
15-FEB-26999
15
26-MAR-26
10
26-MAR-26

PL/SQL procedure successfully completed.

6.
SQL> create or replace function get_role(p_id number)
  2  return varchar2 is v_name varchar2(20);
  3  begin
  4  select role_name into v_name from role where role_id=p_id;
  5  return v_name;
  6  exception
  7  when no_data_found then
  8  return 'not found';
  9  end;
 10  /

Function created.

SQL> select get_role(&id) from dual;
Enter value for id: 1
old   1: select get_role(&id) from dual
new   1: select get_role(1) from dual

GET_ROLE(1)
--------------------------------------------------------------------------------
manager

SQL> /
Enter value for id: 4
old   1: select get_role(&id) from dual
new   1: select get_role(4) from dual

GET_ROLE(4)
--------------------------------------------------------------------------------
sweeper

SQL> /
Enter value for id: 11
old   1: select get_role(&id) from dual
new   1: select get_role(11) from dual

GET_ROLE(11)
--------------------------------------------------------------------------------
not found

7.

SQL> create or replace function total_purchase
  2  return number
  3  is
  4  v_amt number;
  5  begin
  6  select sum(totalamount) into v_amt
  7  from purchase;
  8  return v_amt;
  9  end;
 10  /

Function created.

SQL> begin
  2  dbms_output.put_line('Total Purchase : '||total_purchase);
  3  end;
  4  /
Total Purchase : 15170

PL/SQL procedure successfully completed.

8.

SQL> create or replace function emp_category(p_sal number)
  2  return varchar2
  3  is
  4  begin
  5  if p_sal>30000 then
  6  return 'high';
  7  else
  8  return 'low';
  9  end if;
 10  end;
 11  /

Function created.

SQL> select emp_category(&sal) from dual;
Enter value for sal: 40000
old   1: select emp_category(&sal) from dual
new   1: select emp_category(40000) from dual

EMP_CATEGORY(40000)
--------------------------------------------------------------------------------
high

SQL> /
Enter value for sal: 23000
old   1: select emp_category(&sal) from dual
new   1: select emp_category(23000) from dual

EMP_CATEGORY(23000)
--------------------------------------------------------------------------------
low

9.
SQL> create or replace function total_expense
  2  return number
  3  is
  4  v_amt number:=0;
  5  begin
  6  for r in (select amount from expense)
  7  loop
  8  v_amt:=v_amt+r.amount;
  9  end loop;
 10  return v_amt;
 11  end;
 12  /

Function created.

SQL> select total_expense from dual;

TOTAL_EXPENSE
-------------
         7400

SQL> begin
  2  dbms_output.put_line('Total Expense : '||total_expense);
  3  end;
  4  /
Total Expense : 7400

PL/SQL procedure successfully completed.

10.

SQL>  create or replace function sum_recur(n in number) return number
  2   is
  3   begin
  4   if n <= 0 then
  5   	return 0;
  6   else
  7   	return n + sum_recur(n-1);
  8   end if;
  9   end sum_recur;
 10   /

Function created.

SQL>
SQL>  declare
  2   n number;
  3   begin
  4   n :=&n;
  5   dbms_output.put_line('SUM OF N NUMBER:'||sum_recur(n));
  6   end;
  7   /
Enter value for n: 10
old   4:     n :=&n;
new   4:     n :=10;
SUM OF N NUMBER:55

PL/SQL procedure successfully completed.