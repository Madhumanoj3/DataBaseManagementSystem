SQL> set serveroutput on;

1. Simple PLSQL block
SQL> declare
  2    v_name employee.name%type;
  3    v_sal employee.salary%type;
  4  begin
  5    select name,salary
  6    into v_name,v_sal
  7    from employee
  8    where emp_id=101;
  9
 10    dbms_output.put_line('employee: '||v_name);
 11    dbms_output.put_line('salary: '||v_sal);
 12  end;
 13  /
employee: manoj
salary: 44000

PL/SQL procedure successfully completed.

2.if-else
SQL> declare
  2    v_status employee.status%type;
  3  begin
  4    select status
  5    into v_status
  6    from employee
  7    where emp_id=103;
  8
  9    if v_status='active' then
 10      dbms_output.put_line('employee active');
 11    else
 12      dbms_output.put_line('employee inactive');
 13    end if;
 14  end;
 15  /
employee inactive

PL/SQL procedure successfully completed.

SQL> declare
  2    v_status employee.status%type;
  3  begin
  4    select status
  5    into v_status
  6    from employee
  7    where emp_id=102;
  8
  9    if v_status='active' then
 10      dbms_output.put_line('employee active');
 11    else
 12      dbms_output.put_line('employee inactive');
 13    end if;
 14  end;
 15  /
employee active

PL/SQL procedure successfully completed.

3.nested if
SQL> declare
  2    v_sal employee.salary%type;
  3  begin
  4    select salary into v_sal
  5    from employee where emp_id=101;
  6
  7    if v_sal>20000 then
  8      if v_sal>35000 then
  9        dbms_output.put_line('high salary');
 10      else
 11        dbms_output.put_line('normal salary');
 12      end if;
 13    else
 14      dbms_output.put_line('low salary');
 15    end if;
 16  end;
 17  /
high salary

PL/SQL procedure successfully completed.

SQL> declare
  2    v_sal employee.salary%type;
  3  begin
  4    select salary into v_sal
  5    from employee where emp_id=105;
  6
  7    if v_sal>20000 then
  8      if v_sal>35000 then
  9        dbms_output.put_line('high salary');
 10      else
 11        dbms_output.put_line('normal salary');
 12      end if;
 13    else
 14      dbms_output.put_line('low salary');
 15    end if;
 16  end;
 17  /
normal salary

PL/SQL procedure successfully completed.

4. Basic for loop to print 1 to 5
SQL> declare
  2    v_num number:=1;
  3  begin
  4    loop
  5      dbms_output.put_line(v_num);
  6      v_num:=v_num+1;
  7      exit when v_num>5;
  8    end loop;
  9  end;
 10  /
1
2
3
4
5

PL/SQL procedure successfully completed.

5. while loop to print employee names.
SQL> declare
  2    v_id number:=101;
  3    v_name employee.name%type;
  4  begin
  5    while v_id<=105 loop
  6      select name into v_name
  7      from employee where emp_id=v_id;
  8
  9      dbms_output.put_line('employee:'||v_name);
 10      v_id:=v_id+1;
 11    end loop;
 12  end;
 13  /
employee:manoj
employee:david
employee:praveen
employee:arun
employee:madhu

PL/SQL procedure successfully completed.

6. For loop to print employee id.
SQL> begin
  2    for i in 101..105 loop
  3      dbms_output.put_line('employee id:'||i);
  4    end loop;
  5  end;
  6  /
employee id:101
employee id:102
employee id:103
employee id:104
employee id:105

PL/SQL procedure successfully completed.

7.explicit cursor to display employee name and salary
SQL> declare
  2    cursor emp_cur is
  3    select name,salary from employee;
  4
  5    v_name employee.name%type;
  6    v_sal employee.salary%type;
  7  begin
  8    open emp_cur;
  9    loop
 10      fetch emp_cur into v_name,v_sal;
 11      exit when emp_cur%notfound;
 12      dbms_output.put_line(v_name||' '||v_sal);
 13    end loop;
 14    close emp_cur;
 15  end;
 16  /
manoj 44000
david 33000
praveen 20000
madhu 29000
kabes 32000
hari 29000
gobson 38000
arikaran
nandish 35000
arun 50000

PL/SQL procedure successfully completed.

8. Cursor in for loop to display purchase details.
SQL> declare
  2    cursor p_cur is
  3    select purchaseid,totalamount from purchase;
  4  begin
  5    for rec in p_cur loop
  6      dbms_output.put_line('purchase:'||rec.purchaseid||
  7                           ' amount:'||rec.totalamount);
  8    end loop;
  9  end;
 10  /
purchase:1 amount:200
purchase:2 amount:240
purchase:3 amount:2000
purchase:4 amount:4030
purchase:5 amount:3300
purchase:6 amount:5400

PL/SQL procedure successfully completed.

9.Cursor to display payment status of purchases.
SQL> declare
  2    cursor p_cur is
  3    select purchaseid,paystatus from purchase;
  4  begin
  5    for rec in p_cur loop
  6      if rec.paystatus='completed' then
  7        dbms_output.put_line('purchase '||rec.purchaseid||' paid');
  8      else
  9        dbms_output.put_line('purchase '||rec.purchaseid||' pending');
 10      end if;
 11    end loop;
 12  end;
 13  /
purchase 1 paid
purchase 2 pending
purchase 3 pending
purchase 4 paid
purchase 5 paid
purchase 6 pending

PL/SQL procedure successfully completed.

10.aggregate function to calculate total , paid and unpaid amount form purchase.
SQL> declare
  2    v_total number;
  3    v_tot number;
  4    total number;
  5  begin
  6    select sum(totalamount) into total from purchase;
  7    select sum(totalamount)
  8    into v_total
  9    from purchase
 10    where paystatus='completed';
 11    select sum(totalamount) into v_tot from purchase
 12    where paystatus='pending';
 13    dbms_output.put_line('Total Purhcase Amount:'||total);
 14    dbms_output.put_line('total paid amount:'||v_total);
 15    dbms_output.put_line('amount pending:'||v_tot);
 16  end;
 17  /
Total Purhcase Amount:15170
total paid amount:7530
amount pending:7640

PL/SQL procedure successfully completed.

11.joins ( employee who made purchases).
SQL> declare
  2    cursor c1 is
  3    select e.name,p.totalamount
  4    from employee e
  5    join purchase p
  6    on e.emp_id=p.emp_id;
  7  begin
  8    for rec in c1 loop
  9      dbms_output.put_line(rec.name||
 10                           ' amount:'||rec.totalamount);
 11    end loop;
 12  end;
 13  /
manoj amount:200
manoj amount:2000
david amount:240
david amount:3300
praveen amount:4030
arun amount:5400

PL/SQL procedure successfully completed.

12. subquery ( employee who made highest purchase)
SQL> declare
  2    v_name employee.name%type;
  3   amt number;
  4  begin
  5  select max(totalamount) into amt from purchase;
  6    select name
  7    into v_name
  8    from employee
  9    where emp_id=
 10    (select emp_id from purchase
 11     where totalamount=
 12     (select max(totalamount) from purchase));
 13   dbms_output.put_line('highest purchase amount:'||amt);
 14    dbms_output.put_line('highest purchase employee:'||v_name);
 15  end;
 16  /
highest purchase amount:5400
highest purchase employee:arun

PL/SQL procedure successfully completed.

13.add new row in employee table.
SQL> declare
  2    v_id employee.emp_id%type := 200;
  3    v_name employee.name%type := 'rahul';
  4    v_sal employee.salary%type := 40000;
  5  begin
  6    insert into employee(emp_id,name,salary)
  7    values(v_id,v_name,v_sal);
  8
  9    dbms_output.put_line('employee inserted');
 10    commit;
 11  end;
 12  /
Employee table was accessed. Statement complete.
employee inserted

PL/SQL procedure successfully completed.

SQL> select * from employee where emp_id=200;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY SAL_LEVEL
-------------------- ---------- -------------------- ---------- ---------------


active                      200 rahul                     40000

14.add rows in purchase table
SQL> declare
  2    v_id purchase.purchaseid%type := 900;
  3    v_amt purchase.totalamount%type := 5000;
  4   eid purchase.emp_id%type:=200;
  5  begin
  6    insert into purchase(purchaseid,totalamount,emp_id,purchasedate,deliverydate)
  7    values(v_id,v_amt,eid,sysdate,sysdate+7);
  8
  9    dbms_output.put_line('purchase inserted');
 10    commit;
 11  end;
 12  /
purchase inserted

PL/SQL procedure successfully completed.

SQL> select * from purchase where emp_id=200;

PURCHASEID SUPPLIERID PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID
---------- ---------- --------- ----------- -------------------- ----------
DELIVERYD
---------
       900            16-MAR-26        5000                             200
23-MAR-26

15. update employee address
SQL> select emp_address from employee where emp_id=200;

EMP_ADDRESS
--------------------------------------------------


SQL>
SQL> declare
  2    v_id employee.emp_id%type := 200;
  3    v_addr employee.emp_address%type := 'chennai';
  4  begin
  5    update employee
  6    set emp_address=v_addr
  7    where emp_id=v_id;
  8
  9    dbms_output.put_line('address updated');
 10    commit;
 11  end;
 12  /
Employee table was accessed. Statement complete.
address updated

PL/SQL procedure successfully completed.

SQL> select emp_address from employee where emp_id=200;

EMP_ADDRESS
--------------------------------------------------
chennai

16. delete employee
SQL> declare
  2    v_id employee.emp_id%type := 200;
  3  begin
  4    delete from employee
  5    where emp_id=v_id;
  6
  7    dbms_output.put_line('employee deleted');
  8    commit;
  9  end;
 10  /
Employee table was accessed. Statement complete.
employee deleted

PL/SQL procedure successfully completed.

SQL> select emp_address from employee where emp_id=200;

no rows selected

17.Insert using if condition
SQL>    declare
  2    v_sal employee.salary%type := 20000;
  3  begin
  4    if v_sal>30000 then
  5      insert into employee(emp_id,name,salary)
  6      values(300,'raja',v_sal);
  7
  8      dbms_output.put_line('employee inserted');
  9    else
 10      dbms_output.put_line('salary too low');
 11    end if;
 12
 13    commit;
 14  end;
 15  /
salary too low

PL/SQL procedure successfully completed.

SQL> declare
  2    v_sal employee.salary%type := 20000;
  3  begin
  4    if v_sal>10000 then
  5      insert into employee(emp_id,name,salary)
  6      values(300,'raja',v_sal);
  7
  8      dbms_output.put_line('employee inserted');
  9    else
 10      dbms_output.put_line('salary too low');
 11    end if;
 12
 13    commit;
 14  end;
 15  /
Employee table was accessed. Statement complete.
employee inserted

PL/SQL procedure successfully completed.

SQL> select * from employee where emp_id=300;

   ROLE_ID EMP_EMAIL
---------- --------------------
EMP_ADDRESS                                        JOINDATE   MANAGERID
-------------------------------------------------- --------- ----------
STATUS                   EMP_ID NAME                     SALARY SAL_LEVEL
-------------------- ---------- -------------------- ---------- ---------------


active                      300 raja                      20000

18.update employee salaries using cursor
SQL> declare
  2    cursor c1 is
  3    select emp_id,salary from employee;
  4  begin
  5    for rec in c1 loop
  6      update employee
  7      set salary=rec.salary+1000
  8      where emp_id=rec.emp_id;
  9    end loop;
 10
 11    dbms_output.put_line('salaries updated');
 12    commit;
 13  end;
 14  /
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
Employee table was accessed. Statement complete.
salaries updated

PL/SQL procedure successfully completed.

SQL> select salary from employee;

    SALARY
----------
     45000
     34000
     21000
     30000
     33000
     30000
     39000

     36000
     51000
     21000

11 rows selected.

19. delete cancelled purchases
SQL> select * from purchase where paystatus='cancelled';

PURCHASEID SUPPLIERID PURCHASED TOTALAMOUNT PAYSTATUS                EMP_ID
---------- ---------- --------- ----------- -------------------- ----------
DELIVERYD
---------
       900            16-MAR-26        5000 cancelled                   200
23-MAR-26


SQL> declare
  2  begin
  3    delete from purchase
  4    where paystatus='cancelled';
  5
  6    dbms_output.put_line('cancelled purchases deleted');
  7    commit;
  8  end;
  9  /
cancelled purchases deleted

PL/SQL procedure successfully completed.

SQL> select * from purchase where paystatus='cancelled';

no rows selected

20. record to store employee details
SQL> declare
  2    type emp_rec is record(
  3      v_name employee.name%type,
  4      v_sal employee.salary%type
  5    );
  6    rec emp_rec;
  7  begin
  8    select name,salary into rec
  9    from employee where emp_id=101;
 10
 11    dbms_output.put_line(rec.v_name||' '||rec.v_sal);
 12  end;
 13  /
manoj 45000

PL/SQL procedure successfully completed.

21.Exceptions 
SQL> declare
  2    v_sal employee.salary%type;
  3  begin
  4    select salary into v_sal
  5    from employee where emp_id=9999;
  6
  7    dbms_output.put_line(v_sal);
  8  exception
  9    when no_data_found then
 10      dbms_output.put_line('no employee found');
 11    when too_many_rows then
 12      dbms_output.put_line('multiple rows found');
 13  end;
 14  /
no employee found

PL/SQL procedure successfully completed.

SQL> set serveroutput on;
SQL> declare
  2    v_sal employee.salary%type;
  3  begin
  4    select salary into v_sal
  5    from employee where managerid=101;
  6
  7    dbms_output.put_line(v_sal);
  8  exception
  9    when no_data_found then
 10      dbms_output.put_line('no employee found');
 11    when too_many_rows then
 12      dbms_output.put_line('multiple rows found');
 13  end;
 14  /
multiple rows found

PL/SQL procedure successfully completed.

SQL>
SQL> declare
  2    v_sal employee.salary%type;
  3  begin
  4    select salary into v_sal
  5    from employee where emp_id=103;
  6
  7    dbms_output.put_line(v_sal);
  8  exception
  9    when no_data_found then
 10      dbms_output.put_line('no employee found');
 11    when too_many_rows then
 12      dbms_output.put_line('multiple rows found');
 13  end;
 14  /
21000

PL/SQL procedure successfully completed.

SQL> declare
  2     e_low_sal exception;
  3     v_sal employee.salary%type;
  4  begin
  5     select salary into v_sal from employee where emp_id = &id;
  6     if v_sal < 25000 then raise e_low_sal; end if;
  7  exception
  8     when e_low_sal then dbms_output.put_line('salary too low!');
  9     when no_data_found then dbms_output.put_line('no such id');
 10  end;
 11  /
Enter value for id: 300
old   5:    select salary into v_sal from employee where emp_id = &id;
new   5:    select salary into v_sal from employee where emp_id = 300;
salary too low!

PL/SQL procedure successfully completed.

22.Division by zero exception.
SQL> declare
  2    a number:=100;
  3    b number:=0;
  4    c number;
  5  begin
  6    c:=a/b;
  7    dbms_output.put_line(c);
  8  exception
  9    when zero_divide then
 10      dbms_output.put_line('division by zero');
 11    when others then
 12      dbms_output.put_line('some error');
 13  end;
 14  /
division by zero

PL/SQL procedure successfully completed.

23.Cursor with %FOUND, %NOTFOUND, %ISOPEN

SQL> declare
  2    cursor c1 is select name from employee;
  3    v_name employee.name%type;
  4  begin
  5    open c1;
  6    if c1%isopen then
  7      fetch c1 into v_name;
  8      if c1%found then
  9        dbms_output.put_line('employee:'||v_name);
 10      end if;
 11    end if;
 12    close c1;
 13  end;
 14  /
employee:manoj

PL/SQL procedure successfully completed.

24. cursor with %ROWCOUNT and %ROWTYPE
SQL> declare
  2    cursor c1 is select * from employee;
  3    rec employee%rowtype;
  4  begin
  5    open c1;
  6    loop
  7      fetch c1 into rec;
  8      exit when c1%notfound;
  9      dbms_output.put_line(rec.name||' rows:'||c1%rowcount);
 10    end loop;
 11    close c1;
 12  end;
 13  /
manoj rows:1
david rows:2
praveen rows:3
madhu rows:4
kabes rows:5
hari rows:6
gobson rows:7
arikaran rows:8
nandish rows:9
arun rows:10
raja rows:11

25. If Else with User Input
SQL> declare
  2    v_status employee.status%type;
  3  begin
  4    select status
  5    into v_status
  6    from employee
  7    where emp_id=&eid;
  8
  9    if v_status='active' then
 10      dbms_output.put_line('employee active');
 11    else
 12      dbms_output.put_line('employee inactive');
 13    end if;
 14  end;
 15  /

Enter value for eid: 101
old   7:   where emp_id=&eid;
new   7:   where emp_id=101;
employee inactive

PL/SQL procedure successfully completed.

SQL> /
Enter value for eid: 102
old   7:   where emp_id=&eid;
new   7:   where emp_id=102;
employee active

PL/SQL procedure successfully completed.

SQL> declare
  2    v_sal employee.salary%type;
  3  begin
  4    select salary into v_sal
  5    from employee where emp_id=&eid;
  6
  7    if v_sal>22000 then
  8      if v_sal>35000 then
  9        dbms_output.put_line('high salary');
 10      else
 11        dbms_output.put_line('normal salary');
 12      end if;
 13    else
 14      dbms_output.put_line('low salary');
 15    end if;
 16  end;
 17  /
Enter value for eid: 101
old   5:   from employee where emp_id=&eid;
new   5:   from employee where emp_id=101;
high salary

PL/SQL procedure successfully completed.

SQL> /
Enter value for eid: 102
old   5:   from employee where emp_id=&eid;
new   5:   from employee where emp_id=102;
normal salary

PL/SQL procedure successfully completed.

SQL> /
Enter value for eid: 103
old   5:   from employee where emp_id=&eid;
new   5:   from employee where emp_id=103;
low salary

PL/SQL procedure successfully completed.

26. Loop increment by 2
SQL> declare
  2     n number;
  3     begin
  4     n :=&n;
  5     dbms_output.put('even no between 0 and '||n||' are:');
  6     for i in 0..n by 2 loop
  7         dbms_output.put(i||' ');
  8     end loop;
  9      dbms_output.new_line;
 10     end;
 11     /
Enter value for n: 10
old   4:    n :=&n;
new   4:    n :=10;
even no between 0 and 10 are:0 2 4 6 8 10

PL/SQL procedure successfully completed.
27. Reverse Loop
SQL>  declare
  2     n number;e
  3      begin
  4      n :=&n;
  5      for i in reverse 0..n loop
  6         if mod(i,2)!=0 then
  7                 dbms_output.put(i||' ');
  8                 continue;
  9         end if;
 10        if i=0 then
 11                dbms_output.new_line;
 12                dbms_output.put_line('came to zero');
 13                exit;
 14        end if;
 15     end loop;
 16     end;
 17     /
Enter value for n: 5
old   4:     n :=&n;
new   4:     n :=5;
5 3 1
came to zero

PL/SQL procedure successfully completed.

SQL> /
Enter value for n: 10
old   4:     n :=&n;
new   4:     n :=10;
9 7 5 3 1
came to zero

PL/SQL procedure successfully completed.

