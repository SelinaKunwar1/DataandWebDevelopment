set pages 200
set lines 200
select user from dual;
select table_name from user_tables order by table_name;
select owner, table_name from all_tables where table_name in ('SHOW','MOVIE','HALL','THEATER','USER_BOOKING','SEAT','TICKET','CANCELLATION','USER') order by owner, table_name;
exit;
