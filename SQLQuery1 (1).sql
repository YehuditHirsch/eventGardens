drop database Hall0fJoy
create database Hall0fJoy
create table City
(
c_code int identity (1,1) primary key,
c_name varchar (20) not null,
c_area varchar (20) not null,
)
insert into City values
('Rechassim','north'),
('Bnei Brak','center'),
('Jerusalem','center'),
('Beer Sheva','south'),
('Haifa','north'),
('Qiryat Ata','north'),
('Netantia','center'),
('Elad','center'),
('Qiryat sefer','center'),
('Petah Tikva','center')
create table Halls
(
h_code int identity (1,1) primary key,
h_name varchar (20) not null,
h_adress varchar (20) not null,
h_city int foreign key references City(c_code) not null,
h_pric int,
h_minimum_dishes int not null,
h_maximum_dishes int not null,
h_cost_dishes int not null,
h_amplification_shutdown_time time not null,
)
insert into Halls values
('Harmony','Oranim 23',3,15000,200,400,270,'23:30:00'),
('Kol Sason','Barel 15',6,20000,300,550,400,'01:00:00'),
('Maypel','Calaniot 2',2,12000,150,250,170,'01:00:00'),
('Label','Dekel 12',1,17000,250,500,300,'22:00:00'),
('Ganey Adekel','Elmond 2',2,10000,100,350,90,'23:00:00'),
('Malchia','Fation 12',1,5000,50,130,50,'22:00:00'),
('Orbani','Geshem 23',9,18000,250,500,300,'01:00:00'),
('Agadata','Hadas 5',4,11000,150,250,200,'23:00:00'),
('Artista','Irusim 23',9,8000,90,180,70,'22:00:00'),
('Voco','Juice 5',9,9000,100,280,150,'23:30:00')
create table Roles
(
r_code int identity (1,1) primary key,
r_name varchar (20) not null,
r_Hourly_salary int not null,
r_count_Staff_for_50_people int not null                                     
)
insert into Roles values
('principal',200,1),
('remind',45,1),
('Cleaner',35,2),
('waiter',38,3),
('Flower Designer',100,1),
('DJ',100,1)
create table Staff_Members
(
s_id varchar(9) primary key,
s_fname varchar (20) not null,
s_lname varchar (20) not null,
s_city int foreign key references City(c_code) not null,
s_phone varchar (10) not null,
s_working_days varchar (6) not null,
s_monthly_salary int not null,
s_rolse int foreign key references Roles(r_code) not null,
)
insert into Staff_Members values
('326198740','Aaron','Asher',3,'0533117623','135',0,2),
('172876495','Binyamin','Buganim',6,'0534123623','234',0,6),
('848359855','Cfir','Cohen',2,'0534122523','1256',0,4),
('568848319','Dvir','Dery',1,'0533155237','12345',0,3),
('967856356','Efrat','Egmon',2,'0527625235','1345',0,3),
('659799511','Feigy','Frank',1,'0556725236','245',0,4),
('874889525','Gavriela','Giat',8,'0534192563','45',0,1),
('986543286','Hodaya','Halel',9,'0556725313','235',0,4),
('016855595','Ilana','Iziks',4,'0526154523','1246',0,3),
('123058998','Jak','Jurney',9,'0556725453','136',0,4),
('599495969','Dan', 'Shefer',2,'0523613665','1235',0,3),
('978946999','Yael','Refel',1,'0533831104','2456',0,4),
('655656333','Rachel','Daniel',2,'0583214003','136',0,4),
('256265662','Miri','Hirsh',5,'0548502833','12456',0,4),
('461352225','Shmoolik','Yosef',2,'0548552253','235',0,4),
('065069091','Pinchas','Levin',1,'0534182577','3456',0,4),
('609449088','Yoni','Rasin',8,'0534166182','145',0,4),
('566545315','Efrat','Shmoely',4,'0504123173','23',0,4),
('777945664','Ayala','Zigler',7,'0504151713','123456',0,4),
('656568816','David','Ron',1,'0552768123','235',0,4),
('844899454','Nechamy','shoe',4,'0527111094','125',0,4),
('028659569','sari','Filmer',6,'0534611258','2456',0,4)
create table Clients
(
cl_id varchar (9) primary key,
cl_fname varchar(20) not null,
cl_lname varchar(20) not null,
cl_phone varchar(10) not null,
cl_city int foreign key references City(c_code) not null,
cl_club int not null
)
insert into Clients values
('228338383','Binyamin','Cohen','0527114073',6,0),
('282888383','David','Levi','0504123183',2,0),
('336962474','Jonathan','Yanai','0504151713',5,0),
('036883883','Yosef','Hirsh','0504128395',4,0),
('588993983','Lion','Kolp','0527196545',6,0),
('219655878','Gabi','Frid','0522465656',3,0),
('329655777','Yeuda','Zigler','0527102693',1,0),
('027109065','Dani','Stachi','0527182013',7,0),
('033807413','Ron','Gabai','0534132343',10,0),
('325855518','Moshe','Lev','0534155552',4,0),
('634962698','Dan','kolp', '0523698532',8,0),
('326106663','Yeudit','Liberman','0532677789',5,0)
create table Eventt 
(
e_code int identity (1,1) primary key,
e_hall int foreign key references Halls(h_code) not null,
e_client varchar(9) foreign key references Clients(cl_id) not null,
e_num_Participants int not null,
e_date date not null,
e_amplification int not null,
e_beginning_time time not null,
e_finish_time time not null,
)
insert into Eventt values
(4,'033807413',270,'2024-06-27',0,'17:00:00','01:30:00'),
(1,'027109065',220,'2024-07-05',1,'19:00:00','02:00:00'),
(8,'588993983',150,'2025-04-15',1,'10:00:00','14:00:00'),
(3,'033807413',160,'2023-02-12',1,'18:00:00','01:00:00'),
(7,'329655777',300,'2024-05-12',0,'16:30:00','00:00:30'),
(6,'219655878',50,'2025-01-02',0,'17:30:00','02:00:30'),
(4,'282888383',300,'2024-03-04',1,'09:30:00','13:00:30'),
(9,'325855518',100,'2023-10-08',1,'18:30:00','01:00:00'),
(8,'228338383',170,'2024-06-23',0,'09:00:00','12:30:00'),
(1,'634962698',300,'2024-07-01',1,'08:30:00','11:30:00'),
(8,'634962698',280,'2024-06-01',1,'07:30:00','11:30:00'),
(3,'326106663',160,'2024-08-19',1,'15:00:00','23:00:00')
create table servicess
(
se_code int identity (1,1) primary key,
se_name varchar(20) not null,
se_price int not null,
)
insert into servicess values
('photography',8000),
('Flower design',4000),
('Wedding accessories',500),
('Amplification system',7000)
create table Services_at_event
(
sv_code int identity (1,1) primary key,
sv_code_event int foreign key references Eventt(e_code) not null,
sv_code_servicess int foreign key references servicess(se_code) not null,
)
insert into Services_at_event values
(1,1),
(1,2),
(2,4),
(6,2),
(9,3),
(7,1),
(4,3),
(6,1),
(10,4),
(9,4)
create table worker_in_event
(
 w_code int identity (1,1) primary key,
 w_event int foreign key references Eventt(e_code),
 w_staff_members varchar(9) foreign key references Staff_Members(s_id)  
)
insert into worker_in_event values
(2,'326198740'),
(3,'172876495'),
(6,'848359855'),
(2,'568848319'),
(2,'967856356'),
(4,'659799511'),
(1,'874889525'),
(8,'986543286'),
(8,'016855595'),
(1,'123058998'),
(9,'599495969')
-----------------------------------------------------------------אילוצי נתונים----------------------------------------------------------------------
--בדיקת מס טלפון של העובדים שהמס מתחיל ב - 05 ושיש בו 10 מספרים
alter table [dbo].[Staff_Members] add constraint s_phone check ([s_phone]
like '05[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
--בדיקת מספר טלפון של הלקוחות שכל מס מתחיל  ב -05 ושיש בו 10 ספרות
alter table [dbo].[Clients] add constraint cl_phone check ([cl_phone] like
'05[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
--בדיקת מועדון כאשר 1 מייצג את קיומו של הלקוח במאגר המועדון שלנו ו - 0 אחרת
alter table [dbo].[Clients] add constraint cl_club check 
([cl_club] = 0 or [cl_club] = 1)
--בדיקה האם מס המנות המינימלי קטן ממס במנות המקסימלי
alter table [dbo].[Halls] add constraint h_minimum_dishes check
([h_minimum_dishes] < [h_maximum_dishes])
--בדיקה האם רוצה הגברה כאשר 1 מייצג רוצה ו-0 לא רוצה
alter table [dbo].[Eventt] add constraint e_amplification check
([e_amplification] = 0 or [e_amplification] = 1)
---------------------------------------------------------------------שאילתות------------------------------------------------------------------------
--1  
--שאילתה המציגה את כל האולמות שלא הוזמנו בחצי שנה האחרונה
   select b.h_name
   from 
   (select h_name, max(e_date) as datee 
   from Halls inner join Eventt 
   on e_hall = h_code
   where e_date < getdate()
   group by h_name, h_code) as b
   where b.datee < dateadd(month, -6, getdate())
   union all
   select h_name from Halls where h_code not in (select e_hall from Eventt)
--2
--שאילתה שמציגה את שמות העובדים ששובצו לפחות 3 פעמים בחודש האחרון לעבודה
   select name_worker 
   from (select s_fname +  ' ' + s_lname as name_worker, 
   count(w_event) as work 
   from Staff_Members
   inner join worker_in_event on w_staff_members = s_id
   inner join Eventt on w_event = e_code 
   where e_date between dateAdd(month, -1, GetDate()) and GetDate() 
   group by w_staff_members, s_fname +  ' ' + s_lname) 
   as b 
   where b.work >= 3
--3
--שאילתה המציגה עבור כל אולם את התאריך האחרון שבו הוא הוזמן וממינת בסדר עולה
   select h_name, max_date 
   from Halls 
   left join 
   (select e_hall, max(e_date) as max_date 
   from Eventt 
   group by e_hall) 
   as c on c.e_hall = h_code 
   order by max_date
--4
--שאילתה המציגה עבור כל אזור בארץ את כמות העובדים שגרים בו 
   select c_area, count(s_id) as count_worker 
   from City 
   inner join Staff_Members on c_code = s_city 
   group by c_area
--5
--שאילתה המציגה זוגות של אולמות שהוזמנו על ידי אותו לקוח 
  select distinct 
         case when chart1.h_code < chart2.h_code then chart1.h_name
              else chart2.h_name end as name_hall1,
         case when chart1.h_code < chart2.h_code then chart2.h_name
              else chart1.h_name end as name_hall2
  from Halls chart1 
  inner join Halls chart2 on chart1.h_code != chart2.h_code
  inner join Eventt char1 on chart1.h_code = char1.e_hall
  inner join Eventt char2 on chart2.h_code = char2.e_hall
  where char1.e_client = char2.e_client
--6
--שאילתה המציגה את התפקיד של העובדים שביצעו עבודות באירועים שהתקימו במרכז הארץ
  
  select distinct r_name, s_fname + ' ' + s_lname as name_worker 
  from Roles 
  inner join Staff_Members on s_rolse = r_code
  inner join worker_in_event on w_staff_members = s_id
  inner join Eventt on e_code = w_event
  inner join Halls on e_hall = h_code
  inner join City on h_city = c_code
  where c_area = 'center'
--------------------------------------------------------------------טריגרים-------------------------------------------------------------------------
--1
--טריגר המעדכן את המשכורת החודשית של עובד בכל פעם שהוא שובץ
  go
  alter trigger alter_monthly_salary
  on [dbo].worker_in_event
  for insert
  as begin
       declare @count_work float, @Hourly_salary int, 
       @id_Staff_Members varchar(9), @code_event int
       set @code_event = (
           select e_code 
           from inserted 
           inner join Eventt on inserted.w_event = e_code
       )
       set @id_Staff_Members = (
           select s_id 
           from inserted 
           inner join Staff_Members on inserted.w_staff_members = s_id
       )
       set @count_work =  [dbo].times_difference (
           (select e_beginning_time from Eventt where e_code = @code_event), 
           (select e_finish_time from Eventt where e_code = @code_event)
       )
       set @Hourly_salary = (
           select r_Hourly_salary 
           from Roles
           where r_code = (
                 select s_rolse 
                 from inserted 
                 inner join Staff_Members on inserted.w_staff_members = s_id
            ))
        update Staff_Members
        set [s_monthly_salary] = @Hourly_salary * @count_work 
        where s_id = @id_Staff_Members 
  end
--2
--טריגר המדפיס בעת הקצאת אולם את מספר הפעמים שהתקיים אירוע באולם הזה
  go
  create trigger count_event_in_halls
  on [dbo].Eventt
  for insert
  as begin
  select count(e_hall)
  as count_event_in_hall 
  from Eventt 
  where e_hall = 
  (select e_hall from inserted)
  end
  insert into Eventt
  values (2,'033807413',370,'2025-02-15',0,'10:00:00','14:00:00')
--3   
--2-טריגר שסופר בכל פעם שנוסף הזמנה כמה אירועים כבר קיים הלקוח שביצע את ההזמנה החדשה ומעדכן את המועדון שלו אם הכמות גדולה מ 
  go
  create trigger count_event_for_client
  on [dbo].eventt
  for insert
  as 
  begin
       declare @code_client int = (select e_client from inserted)
       update Clients 
       set [cl_club] = 1 
       where cl_id = @code_client 
       and (
           select count(e_client) as count_event_for_client
           from Eventt
           where e_client = @code_client
       ) > 2
  end
-----------------------------------------------------------------------VIEW-------------------------------------------------------------------------
--המציג את פרטי האירוע היקר ביותר בחודש האחרון view
  create view most_expensive_event
  as
  select top 1 e_code, cl_fname + ' ' + cl_lname 
  as 'name', 
  sum_se_price + h_pric + (h_cost_dishes * e_num_Participants) 
  as Total_amount_for_event  
  from  Eventt 
  inner join Halls on e_hall = h_code
  inner join Clients on e_client = cl_id
  inner join [dbo].
  Amount_payable_for_services(
  (select s_id 
  from Staff_Members 
  inner join Roles on s_rolse = r_code 
  where r_name = 'principal')) 
  on e_code = code_event
  group by e_code, cl_fname + ' ' + cl_lname, h_pric, h_cost_dishes,
  e_num_Participants, sum_se_price
  order by Total_amount_for_event desc
  select * from most_expensive_event
---------------------------------------------------------------------פרוצדורה-----------------------------------------------------------------------
--1
--פרוצדורה המתאימה אולם ללקוח
 go
create procedure Match_hall_to_client
 @date date, @city varchar(20), @beginning_time time, @finish_time time, @s_id int, @amount_portions int
 as
 begin
      if ((select s_id from Staff_Members inner join Roles on s_rolse = r_code where r_name = 'principal') = @s_id  
 	  or (select s_id from Staff_Members inner join Roles on s_rolse = r_code where r_name = 'remind') = @s_id )
      begin
           if ((select top 1 h_code from [dbo].[Hall_inquiries] (@date, @beginning_time, @finish_time)) is null)
               print 'No vacant hall found'
           else
           if ((select top 1 h_code
                  from [dbo].Hall_inquiries (@date, @beginning_time, @finish_time)as d
                  inner join City on d.h_city = c_code
                  where 'Bnei Brak' = c_name) is null)
                  print 'There is no hall in the city'
           else
               if ((select top 1 g.h_code
                   from (select d.* 
                   from [dbo].[Hall_inquiries ](@date, @beginning_time, @finish_time)as d
                   inner join City on d.h_city = c_code
                   where @city = c_name) as g
                   where  @amount_portions
                   between g.h_minimum_dishes 
                   and g.h_maximum_dishes) is null)
                   print 'No hall was found with the requested amount of dishes'
              else 
                   select g.h_name
                   from (select d.* 
                   from [dbo].[Hall_inquiries ](@date, @beginning_time, @finish_time)as d
                   inner join City on d.h_city = c_code
                   where @city= c_name) as g
                   where @amount_portions  
                   between g.h_minimum_dishes 
                   and g.h_maximum_dishes
       end
       else
           print 'You do not have access permission'
 end 
 exec Match_hall_to_client '2024-10-14', 'Bnei Brak', '08:00:00', '02:00:00', '326198740', 100 
--פרוצדורה המקבלת שם לקוח ומדפיסה עבורו כמה הוא צריך לשלם עבור האירוע שהזמין
  go  
  create procedure Amount_pay
  @id_client varchar(9), @s_id int
  as
  begin
      if ((select s_id from Staff_Members inner join Roles
	  on s_rolse = r_code where r_name = 'principal') = @s_id  
 	  or (select s_id from Staff_Members inner join Roles 
	  on s_rolse = r_code where r_name = 'remind') = @s_id )
      begin
  	         declare @sum_services int 
  	         declare @code_event int = 
  		     (select max(e_code) from Eventt where e_client = @id_client) 
  	         if((select sum_se_price 
  		     from [dbo].Amount_payable_for_services(@s_id) 
  		     where code_event = @code_event)is null)
  		           set @sum_services = 0
  		     else
             begin
  		         set @sum_services =
  		  	     (select sum_se_price 
  		  	     from [dbo].Amount_payable_for_services(@s_id) 
  		  	     where code_event = @code_event)
                 select distinct cl_fname + ' ' + cl_lname as 'name', 
  		         @sum_services + h_pric + (h_cost_dishes * e_num_Participants) 
                 as Total_amount_for_event  
                 from  Eventt 
                 inner join Halls on e_hall = h_code
                 inner join Clients on e_client = cl_id
  		         where e_client = @id_client
             end
       end
       else
            print 'You do not have access permission'
  end
  exec Amount_pay '588993983',1
----3
--פרוצדוררה המשבצת עובדים לאירוע	
	create procedure insert_worker
    @code_event int, @code_rolse int, @s_id int
    as
    begin
         if ((select s_id from Staff_Members inner join Roles
	     on s_rolse = r_code where r_name = 'principal') = @s_id  
 	     or (select s_id from Staff_Members inner join Roles 
	     on s_rolse = r_code where r_name = 'remind') = @s_id )
         begin
              declare @count_worker int = [dbo].num_worker(@code_event, @code_rolse)
              declare @num_worker int = 
			  (select count(code_worker) 
			  from [dbo].Employee_inquiries(@code_event, @code_rolse))
              declare @num_worker1 int = @num_worker           
              declare @worker_id int
              declare worker_cursor cursor for
              select code_worker
              from [dbo].Employee_inquiries(@code_event, @code_rolse)
              order by countt,
              case when c_name = 
              (select c_name from City
              inner join Halls on c_code = h_city
              inner join Eventt on e_hall = h_code
              where e_code = @code_event)
              then 0 else 1
              end, c_name
              begin try
                        open worker_cursor
                        fetch next from worker_cursor into @worker_id
                        while @@fetch_status = 0 and @num_worker > 0
                        begin
                              insert into worker_in_event
                              values (@code_event, @worker_id)
                              fetch next from worker_cursor into @worker_id
                              set @num_worker = @num_worker - 1
                        end
              end try
              begin catch
                         print error_message()
              end catch
              begin try
                         close worker_cursor
                         deallocate worker_cursor
              end try
              begin catch
                         print error_message()
              end catch
              end
              if @num_worker1 < @count_worker
                 print 'מתוך ' + cast(@count_worker as varchar(9)) +
				 ' עובדים שצריך לאירוע שובצו רק ' + 
			     cast(@num_worker1 as varchar (9)) + ' עובדים'
         else
             print 'You do not have access permission'
    end
    exec insert_worker 12,4,1
    select * from worker_in_event
 --4
-- פרוצדורה המוסיפה אירוע לכלל האירועים הקיימים
 create procedure add_event
 @name_hall varchar(20), @fname_client varchar(20), @lname_client varchar(20),
 @num_Participants int, @date date, @amplification int, @beginning_time time,
 @finish_time time
 as begin
      insert into Eventt
      values((select h_code from Halls where h_name = @name_hall), 
      (select cl_id from Clients where cl_fname = @fname_client and cl_lname = @lname_client), 
      @num_Participants, @date, @amplification, @beginning_time, @finish_time)
 end
 exec add_event 'Ganey Adekel', 'Binyamin', 'Cohen' ,100, '2024-10-14', 1, '08:00:00', '12:00:00'
 select * from Eventt
--5
--פרוצדורה המציגה יומן אירועים לפי חודשים
   create procedure yoman
   @month varchar(20)
   as
   begin
   select e_code, cl_fname + ' ' + cl_lname as 'name', h_name, e_date, 
   count(w_code) as count_worker 
   from Eventt
   inner join Halls on h_code = e_hall
   inner join Clients on e_client = cl_id
   left join worker_in_event on e_code = w_event
   where datename(month,e_date) = @month
   group by e_code, cl_fname + ' ' + cl_lname, h_name, e_date
   end
   exec yoman 'July'
--6
--שאלת מבחן
--פרוצדורה המציגה עבור כל האולמות את שם האולם שם העיר שבה הם נמצאים וכמה אירועים מתקיימים בחודש מסוים באולם
   create procedure details_hall 
   @month varchar(20)
   as begin
   select h_name, c_name, count(e_code) as count_event
   from Eventt
   inner join Halls on e_hall = h_code
   inner join City on c_code = h_city
   where datename(month,e_date) = @month
   group by h_name, c_name  
   end
   exec details_hall 'july'
--------------------------------------------------------------------------------------פונקציה-------------------------------------------------------------------------------------------------
--1
--פונקציה המחזירה הפרש בין שעות
  create function times_difference(@start_time time, @end_time time)

  returns float
  as
  begin
      declare @total_diff int
      declare @result float
      declare @start_datetime datetime = cast(@start_time as datetime)
      declare @end_datetime datetime = cast(@end_time as datetime)
      if @end_datetime < @start_datetime
          set @end_datetime = dateadd(day, 1, @end_datetime)
      set @total_diff = datediff(minute, @start_datetime, @end_datetime)
      set @result = @total_diff / 60.0
      return @result
  end
  print [dbo].times_difference('16:00:00','01:30:00')
--2
--פונקציה המקבלת תאריך ושעה ומחזירה את האולמות הפנויים
  create function Hall_inquiries (@date date, @time_beginning time, @time_finish time)
  returns table
  return 
  (select * from Halls
  where h_code not in
  (select e_hall 
  from Eventt 
  where e_date = @date 
  and (@time_beginning <= e_finish_time and @time_finish >= e_beginning_time)))
  select * from [dbo].Hall_inquiries  ('2024-10-14', '08:00:00', '12:30:00')
--3--
--פונקציה המחזירה את הסכום לתשלום בישביל כל אירוע עבור כל השירותים שהוזמנו לאירוע תוך התיחסות לקיום מועדון ללקוח 
  create function Amount_payable_for_services(@s_id int)
  returns table
  return (select sum(se_price - se_price * 10/100) 
  as sum_se_price, sv_code_event as code_event, cl_fname + ' ' + cl_lname 
  as 'name' 
  from servicess 
  inner join Services_at_event on sv_code_servicess = se_code
  inner join Eventt on sv_code_event = e_code
  inner join Clients on e_client = cl_id 
  where cl_club = 1 and 
  (select s_id from Staff_Members inner join Roles
  on s_rolse = r_code where r_name = 'principal') = @s_id  
  group by sv_code_event, cl_fname + ' ' + cl_lname
  union all
  select sum(se_price)  as se_price, sv_code_event, cl_fname + ' ' + cl_lname 
  as 'name' 
  from Clients inner join (Eventt 
  inner join (servicess 
  inner join Services_at_event on sv_code_servicess = se_code)
  on sv_code_event = e_code)
  on e_client = cl_id 
  where cl_club = 0 
  group by sv_code_event, cl_fname + ' ' + cl_lname)
  select * from [dbo].Amount_payable_for_services(7)
--4
--פונקציה המקבלת קוד אירוע וקוד תפקיד ומחזירה כמה עובדים צריך מהסוג הזה 
  create function num_worker(@code_event int, @code_role int)
  returns int
  as
  begin
      if (@code_role = (select r_code from Roles where r_name = 'Cleaner')
  	  or @code_role = (select r_code from Roles where r_name = 'waiter'))
      begin
          declare @num_Participants int, @count int
          set @num_Participants = (select e_num_Participants 
  		from Eventt 
  		where e_code = @code_event)
          set @count = 
  		(select r_count_Staff_for_50_people 
  		from Roles 
  		where r_code = @code_role)
          return (@num_Participants / 50) * @count
      end
  	  else
  	     if (@code_role = (select r_code from Roles where r_name = 'principal')
  	     or @code_role = (select r_code from Roles where r_name = 'remind'))
            return 0
  	 return 1
  end
  print [dbo].num_worker(2,4)
--5
--פונקציה המקבלת קוד אירוע ומחזירה אלו עובדים שובצו לאירוע ואת התפקיד שלהם
  create function names_worker (@code_event int)
  returns table
  return(select s_fname + ' ' + s_lname as 'name' , r_name
        from Roles
        inner join Staff_Members on s_rolse = r_code
        inner join worker_in_event on w_staff_members = s_id
        where @code_event = w_event)
  select * from [dbo].names_worker(2)
--6
-- פונקציה המחזירה את העובדים הפנויים בתאריך מסויים והם עובדים ביום הזה בשבוע ואת כמות הארועים שיש לכל עובד
  create function Employee_inquiries (@code_event int, @code_rolse int)
  returns table
  return
  (select s_id as code_worker, s_fname + ' ' + s_lname as 'name'
  ,count(w_event) as countt, c_name, c_area
   from
   (select * 
   from Staff_Members
   inner join City on c_code = s_city   
   left join worker_in_event on s_id = w_staff_members   
   where s_rolse = @code_rolse 
   and 
   (c_name =
   (select c_name from Eventt 
   inner join Halls on e_hall = h_code
   inner join City on c_code = h_city 
   where @code_event = e_code)
   or
   c_area = 
   (select c_area from Eventt 
   inner join Halls on e_hall = h_code
   inner join City on c_code = h_city 
   where @code_event = e_code))
   and s_id not in
   (
       select s_id
       from worker_in_event
       inner join Eventt on w_event = e_code
       where e_date = (select e_date from Eventt where e_code = @code_event)
       and (e_beginning_time <= (select e_finish_time from Eventt where e_code = @code_event)
       and e_finish_time >= (select e_beginning_time from Eventt where e_code = @code_event))
   )
   and s_working_days like ('%' + '' + cast (datepart(dw, (select e_date 
   from Eventt where e_code = @code_event)) as varchar(5)) + '' + '%')) as b
   group by s_id, s_fname + ' ' + s_lname, c_name, c_area 
  )
  select * from [dbo].Employee_inquiries(12,4) 
