
HACKERANK QUESTIONS

1)a). Fibonacci Series
SQL> declare
  2  a number := 0;
  3  b number := 1;
  4  c number;
  5  i number := 1;
  6  n number := 10;
  7  begin
  8  dbms_output.put_line(a);
  9  dbms_output.put_line(b);
 10  while i <= n loop
 11  c := a + b;
 12  dbms_output.put_line(c);
 13  a := b;
 14  b := c;
 15  i := i + 1;
 16  end loop;
 17  end;
 18  /
0
1
1
2
3
5
8
13
21
34
55
89

PL/SQL procedure successfully completed.

1)b). odd or even or positive or negative
SQL> declare
  2  n number := &n;
  3  temp number;
  4  rem number;
  5  sum1 number := 0;
  6  begin
  7  if n > 0 then
  8  dbms_output.put_line('positive number');
  9  else
 10  dbms_output.put_line('negative number');
 11  end if;
 12  if mod(n,2)=0 then
 13  dbms_output.put_line('even number');
 14  else
 15  dbms_output.put_line('odd number');
 16  end if;
 17  temp := n;
 18  while temp > 0 loop
 19  rem := mod(temp,10);
 20  sum1 := sum1 + rem*rem*rem;
 21  temp := trunc(temp/10);
 22  end loop;
 23  if sum1 = n then
 24  dbms_output.put_line('armstrong number');
 25  else
 26  dbms_output.put_line('not armstrong');
 27  end if;
 28  end;
 29  /
Enter value for n: 153
old   2: n number := &n;
new   2: n number := 153;
positive number
odd number
armstrong number

PL/SQL procedure successfully completed.

SQL> /
Enter value for n: 222
old   2: n number := &n;
new   2: n number := 222;
positive number
even number
not armstrong

PL/SQL procedure successfully completed.

SQL> /
Enter value for n: -1
old   2: n number := &n;
new   2: n number := -1;
negative number

PL/SQL procedure successfully completed.

SQL> declare
  2    n number := &num;
  3    counter number := 0;
  4  begin
  5    if n <= 1 then
  6      dbms_output.put_line(n || ' is not prime');
  7    else
  8      for i in 2..n/2 loop
  9        if mod(n, i) = 0 then
 10          counter := counter + 1;
 11          exit;
 12        end if;
 13      end loop;
 14
 15      if counter = 0 then
 16        dbms_output.put_line(n || ' is prime');
 17      else
 18        dbms_output.put_line(n || ' is not prime');
 19      end if;
 20    end if;
 21  end;
 22  /
Enter value for num: 32
old   2:   n number := &num;
new   2:   n number := 32;
32 is not prime

PL/SQL procedure successfully completed.

SQL> /
Enter value for num: 43
old   2:   n number := &num;
new   2:   n number := 43;
43 is prime

PL/SQL procedure successfully completed.

SQL> /
Enter value for num: 1
old   2:   n number := &num;
new   2:   n number := 1;
1 is not prime

PL/SQL procedure successfully completed.


2.Declare cursor to count number of employees residing in ‘sivakasi’ and earning salary higher than average salary of their departments wit necessary exception handling.
PL/SQL procedure successfully completed.
SQL> declare
  2  cursor c1 is
  3  select emp_id from employee
  4  where lower(emp_address)='sivakasi'
  5  and salary > (select avg(salary) from employee);
  6  v_id employee.emp_id%type;
  7  v_count number := 0;
  8  begin
  9  open c1;
 10  loop
 11  fetch c1 into v_id;
 12  exit when c1%notfound;
 13  v_count := v_count + 1;
 14  end loop;
 15  dbms_output.put_line('total employees: '||v_count);
 16  close c1;
 17  exception
 18  when others then
 19  dbms_output.put_line('error occurred');
 20  end;
 21  /
total employees: 3

PL/SQL procedure successfully completed.

3.Declare cursor to retrieve employee whose name starts with ‘a’ and display the values of  cursor attributes 
SQL> declare
  2  cursor c1 is
  3  select * from employee where lower(name) like 'a%';
  4  v_emp employee%rowtype;
  5  begin
  6  open c1;
  7  if c1%isopen then
  8  dbms_output.put_line('cursor is open');
  9  end if;
 10  loop
 11  fetch c1 into v_emp;
 12  exit when c1%notfound;
 13  dbms_output.put_line(v_emp.name);
 14  dbms_output.put_line('rowcount: '||c1%rowcount);
 15  if c1%found then
 16  dbms_output.put_line('record found');
 17  end if;
 18  end loop;
 19  close c1;
 20  end;
 21  /
cursor is open
arikaran
rowcount: 1
record found
arun
rowcount: 2
record found

PL/SQL procedure successfully completed.
