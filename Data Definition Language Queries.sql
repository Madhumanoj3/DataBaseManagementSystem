1. Create Table User

SYNTAX: CREATE TABLE tablename ( col1 domain, col2 domain, .. coln domain);

SQL> create table user(userid int primary key, user_name varchar(20), password varchar(10));
create table user(userid int primary key, user_name varchar(20), password varchar(10))
             *
ERROR at line 1:
ORA-00903: invalid table name

SQL> create table user1(userid int primary key, user_name varchar(20), password varchar(10));

Table created.

SQL> desc user1
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                    NOT NULL NUMBER(38)
 USER_NAME                                          VARCHAR2(20)
 PASSWORD                                           VARCHAR2(10)


2. Create Table Employee

SQL> create table employee ( userid int, role_id int, emp_email varchar(20), emp_status varchar(20), emp_address varchar(50), hiredate date not null, managerid int, foreign key(userid) references user1(userid), foreign key(role_id) references role(role_id));
create table employee ( userid int, role_id int, emp_email varchar(20), emp_status varchar(20), emp_address varchar(50), hiredate date not null, managerid int, foreign key(userid) references user1(userid), foreign key(role_id) references role(role_id))
--error because role table is not created.                                                                                                                                                                                                                                              *
ERROR at line 1:
ORA-00942: table or view does not exist

3. Create Table Role

SQL> create table role(role_id int primary key, role_name varchar(20), role_desc varchar(50));

Table created.

SQL> desc role
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 ROLE_ID                                   NOT NULL NUMBER(38)
 ROLE_NAME                                          VARCHAR2(20)
 ROLE_DESC                                          VARCHAR2(50)

4. Add constraint to table role

SQL> alter table role
  2  add constraint uqrole unique (role_name);

Table altered.

SQL> desc role
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 ROLE_ID                                   NOT NULL NUMBER(38)
 ROLE_NAME                                          VARCHAR2(20)
 ROLE_DESC                                          VARCHAR2(50)

5. Create table employee

SQL> create table employee ( userid int, role_id int, emp_email varchar(20), emp_status varchar(20), emp_address varchar(50), hiredate date not null, managerid int, foreign key(userid) references user1(userid), foreign key(role_id) references role(role_id));

Table created.

SQL> desc employee
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_STATUS                                         VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 HIREDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)

6. Create table Inventory

SQL> create table inventory(inventoryid int, medicineid int, stockin int, stockout int, currentstock int, primary key (inventoryid));

Table created.

SQL> desc inventory
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 INVENTORYID                               NOT NULL NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 STOCKIN                                            NUMBER(38)
 STOCKOUT                                           NUMBER(38)
 CURRENTSTOCK                                       NUMBER(38)

7. Modify the columns in table inventory

SQL> alter table inventory
  2  modify stockin int not null;

Table altered.

SQL> alter table inventory
  2  modify ( stockout int not null, currentstock int not null );

Table altered.

SQL> desc inventory
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 INVENTORYID                               NOT NULL NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 STOCKIN                                   NOT NULL NUMBER(38)
 STOCKOUT                                  NOT NULL NUMBER(38)
 CURRENTSTOCK                              NOT NULL NUMBER(38)

8. Create table Purchase

SQL> create table purchase( purchaseid int, supplierid int, userid int, purchasedate date, totalamount int, paystatus varchar(20), primary key (purchaseid), foreign key(userid) references user1(userid));

Table created.

SQL> desc purchase
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PURCHASEID                                NOT NULL NUMBER(38)
 SUPPLIERID                                         NUMBER(38)
 USERID                                             NUMBER(38)
 PURCHASEDATE                                       DATE
 TOTALAMOUNT                                        NUMBER(38)
 PAYSTATUS                                          VARCHAR2(20)

9. Add Constraints in Purchase

SQL> alter table purchase
  2  add constraint chkamt ( totalamount>0);
add constraint chkamt ( totalamount>0)

                      *
ERROR at line 2:
ORA-00904: : invalid identifier


SQL> alter table purchase
  2  add constraint chkamt check( totalamount>0);


Table altered.

SQL> desc purchase
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PURCHASEID                                NOT NULL NUMBER(38)
 SUPPLIERID                                         NUMBER(38)
 USERID                                             NUMBER(38)
 PURCHASEDATE                                       DATE
 TOTALAMOUNT                                        NUMBER(38)
 PAYSTATUS                                          VARCHAR2(20)

10. create table purchase details

SQL> create table purchasedetails(purchaseid int, batchid int, medicineid int, quantity int, unitprice int not null, subtotal int,check subtotal>0);
create table purchasedetails(purchaseid int, batchid int, medicineid int, quantity int, unitprice int not null, subtotal int,check subtotal>0)
                                                                                                                                   *
ERROR at line 1:
ORA-00906: missing left parenthesis


SQL> create table purchasedetails(purchaseid int, batchid int, medicineid int, quantity int, unitprice int not null, subtotal int,check (subtotal>0));


Table created.

SQL> desc purchasedetails
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PURCHASEID                                         NUMBER(38)
 BATCHID                                            NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 QUANTITY                                           NUMBER(38)
 UNITPRICE                                 NOT NULL NUMBER(38)
 SUBTOTAL                                           NUMBER(38)

11. Adding foreign keys in purchasedetails

SQL> alter table purchasedetails
  2  modify foreign key(purchaseid) references purchase(purchaseid);

Table altered.

SQL> desc purchasedetails;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PURCHASEID                                         NUMBER(38)
 BATCHID                                            NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 QUANTITY                                           NUMBER(38)
 UNITPRICE                                 NOT NULL NUMBER(38)
 SUBTOTAL                                           NUMBER(38)

12. Create table expense

SQL> create table expense(expenseid int, batchid int, expensetype varchar(50), expensedate varchar(10), amount int, description varchar(10), check(amount>0));

Table created.

SQL> desc expense
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 EXPENSEID                                          NUMBER(38)
 BATCHID                                            NUMBER(38)
 EXPENSETYPE                                        VARCHAR2(50)
 EXPENSEDATE                                        VARCHAR2(10)
 AMOUNT                                             NUMBER(38)
 DESCRIPTION                                        VARCHAR2(10)

13. Adding primary key in table expense

SQL> alter table expense
  2  modify primary key(expenseid);
modify primary key(expenseid)
                  *
ERROR at line 2:
ORA-00933: SQL command not properly ended


SQL> alter table expense
  2  modify expenseid int primary key;

Table altered.

14. changing the size of description in expense table

SQL> alter table expense
  2  modify description varchar(100);

Table altered.

SQL> desc expense
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 EXPENSEID                                 NOT NULL NUMBER(38)
 BATCHID                                            NUMBER(38)
 EXPENSETYPE                                        VARCHAR2(50)
 EXPENSEDATE                                        VARCHAR2(10)
 AMOUNT                                             NUMBER(38)
 DESCRIPTION                                        VARCHAR2(100)

15. Renaming Column hiredate to join date in employee table 

SYNTAX: Alter table tablename Rename Column old to new


SQL> desc employee
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_STATUS                                         VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 HIREDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)


SQL> alter table employee rename hiredate to joindate
  2  ;
alter table employee rename hiredate to joindate
                            *
ERROR at line 1:
ORA-14155: missing PARTITION, PARTITIONS, SUBPARTITION, or SUBPARTITIONS
keyword

SQL> alter table employee rename column hiredate to joindate;

Table altered.

SQL> desc employee
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_STATUS                                         VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 JOINDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)


16. Rename Table employee to worker

SQL> rename employee to worker
  2  ;

Table renamed.

SQL> desc employee
ERROR:
ORA-04043: object employee does not exist


SQL> desc worker
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_STATUS                                         VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 JOINDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)

17. Drop Constraint

SQL> alter table purchase drop constraint chkamt;

Table altered.

SQL> desc purchase
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PURCHASEID                                NOT NULL NUMBER(38)
 SUPPLIERID                                         NUMBER(38)
 USERID                                             NUMBER(38)
 PURCHASEDATE                                       DATE
 TOTALAMOUNT                                        NUMBER(38)
 PAYSTATUS                                          VARCHAR2(20)

SQL> desc worker
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_STATUS                                         VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 JOINDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)

18. Drop Column

SQL> alter table worker drop emp_status;
alter table worker drop emp_status
                        *
ERROR at line 1:
ORA-00905: missing keyword

SQL> alter table worker drop column emp_status;

Table altered.

SQL> desc worker
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 JOINDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)

19. Dropping primary key column

SQL> desc user1
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                    NOT NULL NUMBER(38)
 USER_NAME                                          VARCHAR2(20)
 PASSWORD                                           VARCHAR2(10)

SQL> alter table user1 drop column userid;
alter table user1 drop column userid
                              *
ERROR at line 1:
ORA-12992: cannot drop parent key column

20. drop table contains primary key that acts foreign key in other table

SQL> desc role
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 ROLE_ID                                   NOT NULL NUMBER(38)
 ROLE_NAME                                          VARCHAR2(20)
 ROLE_DESC                                          VARCHAR2(50)


SQL> drop table role
  2  ;
drop table role
           *
ERROR at line 1:
ORA-02449: unique/primary keys in table referenced by foreign keys

21. Drop Table 

SQL> desc purchasedetails;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PURCHASEID                                         NUMBER(38)
 BATCHID                                            NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 QUANTITY                                           NUMBER(38)
 UNITPRICE                                 NOT NULL NUMBER(38)
 SUBTOTAL                                           NUMBER(38)

SQL> drop table purchasedetails;

Table dropped.

SQL> desc purchasedetails
ERROR:
ORA-04043: object purchasedetails does not exist

22. Truncate table

SQL> desc expense
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 EXPENSEID                                 NOT NULL NUMBER(38)
 BATCHID                                            NUMBER(38)
 EXPENSETYPE                                        VARCHAR2(50)
 EXPENSEDATE                                        VARCHAR2(10)
 AMOUNT                                             NUMBER(38)
 DESCRIPTION                                        VARCHAR2(100)

SQL> select * from expense
  2  ;

no rows selected

SQL> insert into expense values(1,2,'sample','2-2-26',500,'description');

1 row created.

SQL> select * from expense;

 EXPENSEID    BATCHID EXPENSETYPE
---------- ---------- --------------------------------------------------
EXPENSEDAT     AMOUNT
---------- ----------
DESCRIPTION
--------------------------------------------------------------------------------
         1          2 sample
2-2-26            500
description


SQL> truncate table expense;

Table truncated.

SQL> select * from expense;

no rows selected

23. droping primary key

SQL> alter table user1
  2  drop primary key;
alter table user1
*
ERROR at line 1:
ORA-02273: this unique/primary key is referenced by some foreign keys


SQL> alter table expense
  2  drop primary key;

Table altered.

SQL> desc expense
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 EXPENSEID                                          NUMBER(38)
 BATCHID                                            NUMBER(38)
 EXPENSETYPE                                        VARCHAR2(50)
 EXPENSEDATE                                        VARCHAR2(10)
 AMOUNT                                             NUMBER(38)
 DESCRIPTION                      

24. Adding new column

SQL> desc worker
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 JOINDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)

SQL> alter table worker add status varchar(20);

Table altered.

SQL> desc worker;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 ROLE_ID                                            NUMBER(38)
 EMP_EMAIL                                          VARCHAR2(20)
 EMP_ADDRESS                                        VARCHAR2(50)
 JOINDATE                                  NOT NULL DATE
 MANAGERID                                          NUMBER(38)
 STATUS                                             VARCHAR2(20)

25. creating multivalued table

SQL> create table userphone( userid int, userphone, foreign key (userid) references user1(userid));
create table userphone( userid int, userphone, foreign key (userid) references user1(userid))
                                    *
ERROR at line 1:
ORA-02263: need to specify the datatype for this column


SQL> create table userphone( userid int, userphone int, foreign key (userid) references user1(userid));

Table created.

SQL> desc userphone
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 USERID                                             NUMBER(38)
 USERPHONE                                          NUMBER(38)

26. Creating many to many relationship table

SQL> create table inventoryupdatespurchase(inventoryid int, purchaseid int, foreign key(inventoryid) references inventory(inventoryid), foreign key(purchaseid) references purchase(purchaseid));

Table created.

SQL> desc inventoryupdatespurchase
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 INVENTORYID                                        NUMBER(38)
 PURCHASEID                                         NUMBER(38)

27. copy table with and without rows

SQL> desc inventory
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 INVENTORYID                               NOT NULL NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 STOCKIN                                   NOT NULL NUMBER(38)
 STOCKOUT                                  NOT NULL NUMBER(38)
 CURRENTSTOCK                              NOT NULL NUMBER(38)

SQL> create table inventorysecond as select * from inventory;

Table created.

SQL> desc inventorysecond
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 INVENTORYID                                        NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 STOCKIN                                   NOT NULL NUMBER(38)
 STOCKOUT                                  NOT NULL NUMBER(38)
 CURRENTSTOCK                              NOT NULL NUMBER(38)

SQL> create table inventorysecond2 as select * from inventory where 1=0;

Table created.

SQL> desc inventorysecond2;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 INVENTORYID                                        NUMBER(38)
 MEDICINEID                                         NUMBER(38)
 STOCKIN                                   NOT NULL NUMBER(38)
 STOCKOUT                                  NOT NULL NUMBER(38)
 CURRENTSTOCK                              NOT NULL NUMBER(38)



