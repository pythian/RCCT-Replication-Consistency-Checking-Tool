alter session set current_schema =system;
alter session set nls_language ='american';
alter session set nls_territory ='america';
declare
  l_dbtz varchar2(10);
begin
	select
			substr(tzdiff,1,1)||ltrim(regexp_substr(tzdiff,' [0-9]{2}:[0-9]{2}')) dbtz
		into l_dbtz
		from
	(select to_char(to_timestamp(dtnowltz, 'yyyy-mm-dd HH24:MI') - to_timestamp(dtnowutc, 'yyyy-mm-dd HH24:MI'),
									'HH24:MI') tzdiff
	 from
		 (select to_char(sysdate, 'yyyy-mm-dd HH24:MI')              dtnowltz,
						 to_char(current_timestamp(0), 'yyyy-mm-dd HH24:MI') dtnowutc
			from
				dual
		 )
	 );
	execute immediate 'alter session set time_zone ='''||l_dbtz||'''';
end;

drop  table system.t_row_checksums purge ;

select username from dba_users where ORACLE_MAINTAINED='N';

create user veridata identified by "*********" default tablespace tsdusr temporary tablespace TSSTEMP;
grant unlimited tablespace to veridata;

drop table system.t_row_checksums purge ;

drop table veridata.t_rep_tab_diff purge ;

select /*+parallel(8)*/
    table_name,
    count(*) nr
  from veridata.t_row_checksums
  group by table_name
  order by nr desc;

alter table veridata.t_rep_tab_diff modify (tab varchar2(30));

delete from veridata.t_rep_tab_diff where tab='F554102P';
commit;

drop table veridata.t_rep_tab_diff;

create table veridata.t_rep_tab_diff
(
  table_name varchar2(30),
  diff varchar2(1),
  md5 varchar2(60)
)
 partition by list (table_name) AUTOMATIC
(
  PARTITION pora4111 VALUES ('F4111') tablespace tsdusr
);

insert /*+append*/ into veridata.t_rep_tab_diff
with p as (select 'F55S330' tab from dual)
(
select /*+parallel(8)*/ '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
minus
select '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
)
union
(
select /*+parallel(8)*/ '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
minus
select '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
);
commit;

select * from veridata.t_check_tables;

select /*+parallel(8)*/
    table_name, count(*) nr
  from veridata.t_row_checksums
  --where table_name like 'ora.%'
 group by table_name
 order by nr desc, table_name;

select TABLE_NAME, num_rows
  from DBA_TAB_STATISTICS
 where owner='PDSEADTATMP'
   and NUM_ROWS>0
 order by NUM_ROWS desc;

select /*+parallel(8)*/ count(*) from PDSEADTATMP.F42199 WHERE (SLUPMJ <= 117000);

select /*+parallel(8)*/ count(*) from PDSEADTATMP.F4074 WHERE (ALUPMJ <= 124244);
188360331


select /*+parallel(8)*/count(*) from PDSEADTATMP.F4011Z as of timestamp timestamp'2025-09-07 23:05:00.000';
--11059243
--11059243

select /*+parallel(8)*/ table_name, count(*) nr from veridata.t_rep_tab_diff group by table_name order by nr desc;

select /*+parallel(4)*/ table_name, count(*) from veridata.t_row_checksums where table_name like '%F5542CW1%' group by table_name;
select * from veridata.t_check_tables where table_name in ('F5542CW1',
'F4011Z',
'F55SC06',
'F0411Z3',
'F55SC09',
'F60T073R'
  );
select /*+parallel(4)*/ table_name, count(*) nr
from veridata.t_row_checksums
where table_name in ('ora.FF55T257_md5.csv','db2.FF55T257_md5.csv')
group by table_name;
select * from veridata.t_rep_tab_diff where md5='68a0c589cdeddf1bedf6c327414b8be5';

select * from DBA_TAB_PARTITIONS where TABLE_NAME='T_REP_TAB_DIFF';
alter session set ddl_lock_timeout=30;
alter table veridata.t_rep_tab_diff truncate partition SYS_P675;

update veridata.t_check_tables set msgORAError=null, msgDB2Error=null where table_name in
('F5542CW1',
'F4011Z',
'F55SC06',
'F0411Z3',
'F55SC09',
'F60T073R'
  );
commit;

select diff, count(*) from veridata.t_rep_tab_diff  group by diff;

select * from veridata.t_rep_tab_diff where rownum<11;

create table veridata.t_row_checksums
(
  table_name varchar2(30),
  md5 varchar2(100),
  idrow varchar2(40)
) partition by list (table_name) AUTOMATIC
(
  PARTITION pora4111 VALUES ('ora.F4111') tablespace tsdusr
);

select * from DBA_TAB_PARTITIONS where TABLE_NAME='T_ROW_CHECKSUMS';

alter table veridata.t_row_checksums drop partition SYS_P2742;

select * from t_db2_tab_columns where table_name='F470471' order by ordinal_position;

select count(*) from veridata.t_row_checksums partition (SYS_P2697);
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P325;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P2695;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P2696;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P2697;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P2703;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P2704;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P2759;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P2752;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P335;
alter table veridata.T_ROW_CHECKSUMS truncate partition SYS_P336;




select * from v$instance;
select * from v$pdbs;

truncate table PDSEADTATMP.F554102P reuse storage ;
select * from PDSEADTATMP.F554102P where rownum<11;
select /*+parallel(10)*/ count(*) from PDSEADTATMP.F47047;

select * from system.T_DB2_TAB_COLUMNS where column_name='SISOQS' and table_name='F554102P';
alter table PDSEADTATMP.F554102P add (SISOQS number(15));

select /*+parallel(12)*/  count(*) from PDSEADTATMP.f60nvdp;
drop table system.t_row_checksums_db2 purge ;
truncate table  system.t_row_checksums_db2i reuse storage ;

create table system.t_row_checksums_oracle
(
  idrow varchar2(40),
  md5 varchar2(100)
)
tablespace PYSADTAI parallel 12;

as
select md5, idrow from system.t_row_checksums where 1=0;

select /*+parallel(8)*/ count(*)-57476621 from PDSEADTATMP.f4111  as of timestamp timestamp'2025-08-14 12:48:00.000';

truncate table  system.t_row_checksums_oracle reuse storage ;
truncate table  system.t_row_checksums_db2i reuse storage ;

select count(*) from system.t_row_checksums_db2i;

alter table system.t_row_checksums_oracle rename to t_row_checksums_db2i;
create table system.t_row_checksums_oracle tablespace PYSADTAI parallel 12 as
select md5, idrow from system.t_row_checksums where srcdb='Oracle';

select 'db2' db,count(*) from system.t_row_checksums_db2i
union
select 'ora' db,count(*) from system.t_row_checksums_oracle;

select * from PDSEADTATMP.f4111 where rownum<11;

select * from dba_ind_columns where TABLE_OWNER='PDSEADTATMP' and TABLE_NAME='F4111';

select * from dba_tab_columns where table_name='F4111' and COLUMN_NAME='ILTRNO';
select * from dba_tab_columns where table_name='F4111' and COLUMN_NAME='ILJELN';

select /*+parallel(8)*/ count(*) from PDSEADTATMP.f47047 ;


select table_name from dba_tables where OWNER='PDSEADTATMP' and NUM_ROWS>0;
drop  table system.t_db2_tab_columns purge ;
create table system.t_db2_tab_columns
( --table_name, column_name, ordinal_position, data_type, length, NUMERIC_PRECISION, numeric_scale,'' rrnsubst
table_name varchar2(30),
column_name varchar2(30),
ordinal_position number(4),
data_type varchar2(100),
length number(10),
NUMERIC_PRECISION number(10),
numeric_scale number(10),
rrn varchar2(1)
) tablespace PYSADTAI;

select * from PDSEADTATMP.F554102P where rownum<11;

select * from t_db2_tab_columns where table_name='F03012Z1' order by ordinal_position;


select * from system.t_db2_tab_columns order by TABLE_NAME, ORDINAL_POSITION;

select to_char(systimestamp,'YYYY-MM-DD HH24:MI:SSxFF3') from dual;

select distinct DATA_TYPE from DBA_TAB_COLUMNS where owner='PDSEADTATMP' ;
select * from DBA_TAB_COLUMNS where owner='PDSEADTATMP' and DATA_TYPE ;

select VODTEE, to_char(VODTEE, 'YYYY-MM-DD HH24:MI:SS') from PDSEADTATMP.F03012Z1 where VODTEE is not null and rownum<11;

declare
  fScript utl_file.file_type;
begin
  for itab in
  (
    select distinct t.table_name, st.num_rows, ct.new_rec_filter
      from system.t_db2_tab_columns t
      join DBA_TAB_STATISTICS st
        on t.table_name = st.table_name and st.owner = 'PDSEADTATMP'
      join t_check_tables ct
        on ct.table_name = t.table_name
    where 1=1
      and st.NUM_ROWS>0
      and not exists
      (
        select 1
          from system.t_db2_tab_columns nct
         where t.table_name = nct.table_name
           and nct.DATA_TYPE in ('BLOB','DBCLOB')
      )
    group by t.TABLE_NAME, st.num_rows, ct.new_rec_filter
    order by NUM_ROWS desc
  )
  loop
    fScript := Utl_File.fopen('DIRGGMAPS',itab.table_name||'.sql','w');
    utl_file.PUT_LINE(fScript, 'select');
    for icol in
    (
      select
          c.COLUMN_NAME,
          decode
          (
            c.DATA_TYPE||sign(nvl(c.NUMERIC_SCALE,'0')),
            'GRAPHIC0','trim(TRAILING FROM '||replace(c.COLUMN_NAME,'@','_1')||'),',
            'VARG0','trim(TRAILING FROM '||replace(c.COLUMN_NAME,'@','_1')||'),',
            'DECIMAL1','ltrim(to_char('||replace(c.COLUMN_NAME,'@','_1')||', '''||lpad('0',c.NUMERIC_PRECISION-c.NUMERIC_SCALE,'9')||'.'||lpad('9',c.numeric_scale,'9')||''')),',
            'NUMERIC1','ltrim(to_char('||replace(c.COLUMN_NAME,'@','_1')||', '''||lpad('0',c.NUMERIC_PRECISION-c.NUMERIC_SCALE,'9')||'.'||lpad('9',c.numeric_scale,'9')||''')),',
            'DECIMAL0',replace(c.COLUMN_NAME,'@','_1')||',',
            'NUMERIC0',replace(c.COLUMN_NAME,'@','_1')||',',
            'TIMESTMP1','to_char('||replace(c.COLUMN_NAME,'@','_1')||',''YYYY-MM-DD HH24:MI:SS''),',
            'TIMESTMP0','to_char('||replace(c.COLUMN_NAME,'@','_1')||',''YYYY-MM-DD HH24:MI:SS''),',
            replace(c.COLUMN_NAME,'@','_1')||','
          ) sqlColExpr
        from system.t_db2_tab_columns c
       where c.TABLE_NAME=itab.TABLE_NAME
       order by ORDINAL_POSITION
    )
    loop
      utl_file.PUT_LINE(fScript, icol.sqlColExpr);
    end loop;
    utl_file.PUT_LINE(fScript, 'rowidtochar(rowid)');
    utl_file.PUT_LINE(fScript, 'from PDSEADTATMP.'||itab.table_name||' as of timestamp trunc(sysdate-1)+23/24');
    if (itab.NEW_REC_FILTER is not null)
    then
      utl_file.PUT_LINE(fScript, itab.NEW_REC_FILTER);
    end if;
    utl_file.FCLOSE(fScript);
  end loop;
end;

declare
  fScript utl_file.file_type;
begin
  for itab in
  (
    select distinct t.table_name, st.num_rows, ct.new_rec_filter
      from system.t_db2_tab_columns t
      join DBA_TAB_STATISTICS st
        on t.table_name=st.table_name and st.owner='PDSEADTATMP'
      join t_check_tables ct
        on ct.table_name = t.table_name
     where 1=1
      and st.NUM_ROWS>0
      and not exists
      (
        select 1
          from system.t_db2_tab_columns nct
         where t.table_name = nct.table_name
           and nct.DATA_TYPE in ('BLOB','DBCLOB')
      )
    group by t.TABLE_NAME, st.num_rows, ct.NEW_REC_FILTER
    order by NUM_ROWS desc
  )
  loop
    fScript := Utl_File.fopen('DIRGGMAPS',itab.table_name||'.sql','w');
    utl_file.PUT_LINE(fScript, 'select');
    for icol in
    (
      select
          c.COLUMN_NAME,
          decode
          (
            c.DATA_TYPE,
            'GRAPHIC','trim(TRAILING FROM '||c.COLUMN_NAME||'),',
            'VARG','trim(TRAILING FROM '||c.COLUMN_NAME||'),',
            'DECIMAL',c.column_name||',',
            'NUMERIC',c.column_name||',',
            'TIMESTMP','to_char('||c.COLUMN_NAME||',''YYYY-MM-DD HH24:MI:SS''),',
            c.column_name||','
          ) sqlColExpr
        from system.t_db2_tab_columns c
       where c.TABLE_NAME=itab.TABLE_NAME
       order by ORDINAL_POSITION
    )
    loop
      utl_file.PUT_LINE(fScript, icol.sqlColExpr);
    end loop;
    utl_file.PUT_LINE(fScript, 'RRN('||itab.TABLE_NAME||')');
    utl_file.PUT_LINE(fScript, 'from PDDTASEA.'||itab.table_name);
    if (itab.NEW_REC_FILTER is not null)
    then
      utl_file.PUT_LINE(fScript, itab.NEW_REC_FILTER);
    end if;
    utl_file.FCLOSE(fScript);
  end loop;
end;



/*
0;852123;8272828;8272828;       SGMCD;  NEW;;;0;0;0.00;T;;;0;;0;;;0;30300;25000394;A0;000;13.0;346993;125211;INBK;;0;;7000;Y;125211;CS;0;MB - Enable Shipping;;;370;166700;616790;BRPSEA;57402601;200425;JTECKLAI;EP4114;125211;;;;;;;;;;;0;0;0;0;0;0;0;;0;;;;;0
0,852123,8272828,8272828,       SGMCD,  NEW,,,0,0,0   ,T,,,0,,0,,,0,30300,25000394,A0,000,13  ,346993,125211,INBK,,0,,7000,Y,125211,CS,0,MB - Enable Shipping,,,370,166700,616790,BRPSEA,57402601,200425,JTECKLAI,EP4114,125211,,,,,,,,,,,0,0,0,0,0,0,0,,0,,,,,0
*/

select sysdate from dual;
select /*+parallel(12)*/count(*) from PDSEADTATMP.F470471 as of timestamp timestamp'2025-09-01 23:05:00.000';-- as of timestamp timestamp'2025-08-18 11:05:00.000';

drop table system.t_row_checksum_diff_dwo purge ;
drop table system.t_row_checksum_diff_owd purge ;

create table system.t_row_checksum_diff_dwo tablespace PYSADTAI parallel 12 as
select /*+parallel(12)*/ md5 from system.t_row_checksums_db2i
minus
select /*+parallel(12)*/ md5 from system.t_row_checksums_oracle;

create table system.t_row_checksum_diff_owd tablespace PYSADTAI parallel 12 as
select /*+parallel(12)*/ md5 from system.t_row_checksums_oracle
minus
select /*+parallel(12)*/ md5 from system.t_row_checksums_db2i;


select * from system.t_row_checksum_diff_dwo
union
select * from system.t_row_checksum_diff_owd;


select * from system.t_row_checksums_db2 where rownum<101;
select * from system.t_row_checksums_oracle where rownum<101;

select * from system.t_row_checksums where MD5='d3d37194fa2b50361e5ed2b1af8bbab7';

select /*+parallel(8)*/count(*) from system.t_row_checksums_db2 ;

select * from system.t_row_checksums_oracle where  rownum<101;

select table_name, num_rows from dba_tables where owner='PDSEADTATMP' and NUM_ROWS>0 order by NUM_ROWS desc;

begin
  for itab in (select table_name from DBA_TAB_STATISTICS where owner='PDSEADTATMP' and STATTYPE_LOCKED='ALL' )
  loop
    DBMS_STATS.UNLOCK_TABLE_STATS('PDSEADTATMP',itab.TABLE_NAME);
  end loop;
end;

select table_name, NUM_ROWS from DBA_TAB_STATISTICS where OWNER='PDSEADTATMP' and NUM_ROWS>0 order by NUM_ROWS desc;

select distinct data_type
from dba_tab_columns
  where owner='PDSEADTATMP'
  and table_name in
      (select table_name from DBA_TAB_STATISTICS where OWNER='PDSEADTATMP' and NUM_ROWS>0);
/*
+---------+
|DATA_TYPE|
+---------+
|DATE     |
|NCLOB    |
|BLOB     |
|NUMBER   |
|NCHAR    |
|NVARCHAR2|
+---------+
*/

select * from dba_tab_columns where TABLE_NAME='F47016' and DATA_TYPE='DATE';

select distinct TABLE_NAME, DATA_TYPE
from dba_tab_columns
  where owner='PDSEADTATMP'
  and DATA_TYPE in ('DATE','NCLOB','BLOB')
  and table_name in
      (select table_name from DBA_TAB_STATISTICS where OWNER='PDSEADTATMP' and NUM_ROWS>0);

select
ILAID,
ILAITM,
ILAN8,
ILASID,
ILCMOO,
ILCRDJ,
ILDCT,
ILDCTO,
ILDGL,
ILDMCS,
ILDMCT,
ILDOC,
ILDOCO,
ILFRTO,
ILGLPT,
ILHDGJ,
ILICU,
ILIPCD,
ILITM,
ILJELN,
ILKCO,
ILKCOO,
ILKIT,
ILLDSQ,
ILLITM,
ILLMCX,
ILLNID,
ILLOCN,
ILLOTC,
ILLOTG,
ILLOTN,
ILLOTP,
ILLOTS,
ILLPNU,
ILLRCD,
ILMCU,
ILMCUZ,
ILMMCU,
ILNLIN,
ILOBJ,
ILOPSQ,
ILPAID,
ILPID,
ILPLOT,
ILPMPN,
ILPNS,
ILRCD,
ILRE,
ILRFLN,
ILRLOT,
ILSBL,
ILSBLT,
ILSFX,
ILSHAN,
ILSQOR,
ILSTUN,
ILSUB,
ILSVDT,
ILTDAY,
ILTERM,
ILTGN,
ILTRDJ,
ILTREF,
ILTREX,
ILTRNO,
ILTRQT,
ILTRUM,
ILUKID,
ILUNCS,
ILUOM2,
ILUSER,
ILVPEJ,
from PDSEADTATMP.F4111
where rownum<11;

select * from PDSEADTATMP.F60NVDP where rownum<11;

select
  decode
  (
    data_type,
    'NUMBER', COLUMN_NAME||',',
    'NCHAR',  'trim(TRAILING FROM '||COLUMN_NAME||'),',
    'NVARCHAR2', COLUMN_NAME||','
  ) col
from DBA_TAB_COLUMNS
where OWNER='PDSEADTATMP'
and table_name='F60NVDP'
order by COLUMN_ID;

select trim(TRAILING FROM FDCO),FDAN8,FDDOC,FDLNID,FDOSEQ,trim(TRAILING FROM FDLITM),FDSOQS,FDAEXP,trim(TRAILING FROM FDDL01),trim(TRAILING FROM FD$BCA),trim(TRAILING FROM FDOORN),trim(TRAILING FROM FDURRF),trim(TRAILING FROM FDRMK),trim(TRAILING FROM FDURCD),trim(TRAILING FROM FDUSER),trim(TRAILING FROM FDPID),trim(TRAILING FROM FDJOBN),FDUPMJ,FDTDAY,trim(TRAILING FROM FDDSC2),trim(TRAILING FROM FDUOM),FDECST,trim(TRAILING FROM FDTXA1),FDTXR1,FDTAXT,FDTXR2,FDTAX2,FDTXR3,FDTAX3,FDTXR4,FDTAX4,FDTXR5,FDTAX5,rowid from PDSEADTATMP.F60NVDP;

select /*+parallel(8)*/ count(*) from PDSEADTATMP.F60NVDP as of timestamp timestamp'2025-08-13 17:20:00.000';

select systimestamp from dual;
alter session set time_zone ='US/Central';

select * from cdb_tablespaces where CONTENTS='UNDO';

create bigfile undo tablespace UNDO01 retention guarantee  datafile size 1g autoextend on next 1g maxsize unlimited ;

select * from PDSEADTATMP.F554102P where rownum<11;

/*
SI$WGA
SI_1ACTOH
SI_1RTDC
SI_1SOLWK
SI_1SONWK
SI_1SOTWK
SI_1UOPN
SIITM
SIJOBN
SILITM
SIMCU
SIPDDJ
SIPID
SIPQOH
SIUKID
SIUOPN
SIUPMJ
SIUPMT
SIURAB
SIURAT
SIURCD
SIURDT
SIUREC
SIURRF
SIUSER
*/


create table veridata.t_check_tables
(
  table_name varchar2(30),
  num_rows number(10),
  isdb2cksumready number(1) default 0,
  isoracksumready number(1) default 0,
  dtcheck date default sysdate
) tablespace TSDUSR;

alter table veridata.t_check_tables add (needsrecheck number(1) default 0);

select * from veridata.t_check_tables where needsrecheck=1 order by num_rows desc;
update veridata.t_check_tables set msgORAError=null, msgDB2Error=null, is_db2_cksum_ready=0, is_ora_cksum_ready=0 where is_db2_cksum_ready=-1;
update veridata.t_check_tables set dtcheck=null where is_db2_cksum_ready=0 or is_db2_cksum_ready=0;

update veridata.t_check_tables set t_check_tables.needsrecheck=0 where table_name='F42199';

select table_name, num_rows from veridata.t_check_tables where needsrecheck=1 and num_rows<57165600 and dtcheck is  null order by num_rows desc;

begin for itab in (select table_name, num_rows from veridata.t_check_tables where needsrecheck=1 and num_rows<57165600 and dtcheck is  null order by num_rows desc) loop veridata.pkg_compare_data.RunTableCompare(itab.table_name); end loop; end;

select * from veridata.t_check_tables where needsrecheck=1 order by num_rows desc;


update veridata.t_check_tables
set needsrecheck=1
where table_name in
(
'F0901',
'F00022',
'F00092',
'F0014',
'F0015',
'F0030',
'F0030W',
'F0901',
'F0902',
'F0902B',
'F1602',
'F40095',
'F4013',
'F4070',
'F4071',
'F4072',
'F4090',
'F4092',
'F4093',
'F40941',
'F40942',
'F40943',
'F4100',
'F41001',
'F41002',
'F4101',
'F4101A',
'F4101C',
'F4101G',
'F4101M',
'F4101Z1',
'F4101Z1A',
'F4102',
'F41021',
'F4104',
'F4105',
'F4115',
'F41291',
'F43090',
'F46011',
'F5504011',
'F5504119',
'F5541013',
'F5541014',
'F5541030',
'F5541031',
'F5541032',
'F5541033',
'F5541034',
'F5541040',
'F5541041',
'F5541419',
'F554211',
'F55E103',
'F55F001',
'F55P043',
'F55P044',
'F55S018',
'F55S081',
'F55S082',
'F55S220',
'F55T256',
'F55T257',
'F60MRIN',
'F60P043',
'F60T802C',
'F55S303',
'F0011',
'F0018',
'F03B11',
'F03B11T',
'F03B13',
'F03B14',
'F0411',
'F0413',
'F0414',
'F0457',
'F04571',
'F04572',
'F04572OW',
'F04573',
'F0911',
'F4074',
'F4111',
'F41112',
'F554111A',
'F554121A',
'F4201',
'F42019',
'F4211',
'F42119',
'F4229',
'F4301',
'F4311',
'F4311T',
'F43121',
'F43121T',
'F47046',
'F470461',
'F47047',
'F470471',
'F5541330',
'F60NVDP',
'F60NVHP',
'F60NVSP',
'F60PU001',
'F60PU002',
'F60PU01W',
'F55S726',
'F42199',
'F43199',
'F554301',
'f00165',
'f55S911',
'F55Z0091',
'f5547047',
'F604102W',
'F60X0101',
'F0101',
'F0101',
'F0111',
'F0111Z1',
'F0115',
'F01151',
'F01151Z1',
'F0115Z1',
'F0116',
'F0116T1',
'F0150',
'F03012',
'F03012Z1',
'F0401',
'F0401T',
'F0101',
'F0111',
'F0115',
'F01151',
'F0116',
'F0116T1',
'F0150',
'F03012',
'F0401',
'F0401T'
);

create directory "DIRDB2CKSUM" as '/u01/app/oracle/product/ggs/dirdat/checksums/DB2';
create directory "DIRORACKSUM" as '/u01/app/oracle/product/ggs/dirdat/checksums/ORA';


select table_name, partition_name, PARTITION_POSITION, high_value from DBA_TAB_PARTITIONS where TABLE_NAME='T_ROW_CHECKSUMS' order by PARTITION_POSITION;
alter table veridata.t_row_checksums truncate partition SYS_P297;
--alter table veridata.t_row_checksums drop  partition PORA4111;


insert /*+append*/into veridata.t_row_checksums(table_name, md5, idrow)
select 'db2.F55S330_md5.csv' table_name, md5, idrow
from veridata.et_db2_md5
external modify ( location(DIRDB2CKSUM:'F55S330_md5.csv') );
commit;

insert /*+append*/into veridata.t_row_checksums(table_name, md5, idrow)
select 'ora.F55S330_md5.csv' table_name, md5, idrow
from veridata.et_db2_md5
external modify ( location(DIRORACKSUM:'F55S330_md5.csv') );
commit;

select * from veridata.t_row_checksums where table_name='ora.F55S330_md5.csv' and rownum<101;
select * from veridata.t_row_checksums where table_name='db2.F55S330_md5.csv' and rownum<101;

drop table veridata.et_db2_md5;
drop table veridata.et_ora_md5;

drop table veridata.et_md5;
create table veridata.et_md5
(
  idrow varchar2(40),
  md5 varchar2(100)
)
  organization external
  (
    type oracle_loader
    default directory "DIRDB2CKSUM"
    access parameters
    (
      records delimited by newline
      nologfile
      nobadfile
      fields terminated by ';'
      missing field values are null
      reject rows with all null fields
      (
        idrow       CHAR(100),
        md5         CHAR(100)
      )
)
    location ('F470471_md5.csv')
  )
/
drop table veridata.et_ora_md5;
create table veridata.et_ora_md5
(
  idrow varchar2(40),
  md5 varchar2(100)
)
  organization external
  (
    type oracle_loader
    default directory "DIRORACKSUM"
    access parameters
    (
      records delimited by newline
      fields terminated by ';'
      missing field values are null
      reject rows with all null fields
      (
      idrow       CHAR(100),
      md5         CHAR(100)
      )
    )
    location ('F470471_md5.csv')
  );

create or replace and resolve java source named veridata."OSCommand"
as
import java.io.*;
  import java.lang.Runtime;
  import java.lang.Process;

  public class OSCommand {

    public static String listFiles(String dirPath)
    {
      String lstFiles = "";
      File dir = new File(dirPath);
      File[] fileNames = dir.listFiles();
      for (File DirEntry : fileNames)
      {
        if (DirEntry.isFile())
        {
          lstFiles = lstFiles + DirEntry.getName() + "\n";
        }
      }
      return lstFiles;
    }

    public static String executeCommand(String command)
    {
      StringBuffer sb = new StringBuffer();
      try {
        String[] finalCommand;
        if (System.getProperty("os.name").toLowerCase().indexOf("windows") != -1)
        {
          finalCommand = new String[4];
          finalCommand[0] = "%SystemRoot%\\cmd.exe";
          finalCommand[1] = "/y";
          finalCommand[2] = "/c";
          finalCommand[3] = command;
        } else { // Linux or Unix System
          finalCommand = new String[3];
          finalCommand[0] = "/bin/bash";
          finalCommand[1] = "-c";
          finalCommand[2] = command;
        }
        // Execute the command...
        Runtime rt = Runtime.getRuntime();
        final Process pr = rt.exec(finalCommand);
        // Capture output from STDOUT
        BufferedReader br_in = null;
        try {
          br_in = new BufferedReader(new InputStreamReader(pr.getInputStream()));
          String buff = null;
          while ((buff = br_in.readLine()) != null)
          {
            sb.append(buff);
            sb.append("\n");
            try {Thread.sleep(100); } catch(Exception e) {}
          }
          br_in.close();
        } catch (IOException ioe) {
          System.out.println("Errorting process output.");
          ioe.printStackTrace();
        } finally {
          try {
            br_in.close();
          } catch (Exception ex) {}
        }
        // Capture output from STDERR
        BufferedReader br_err = null;
        try {
          br_err = new BufferedReader(new InputStreamReader(pr.getErrorStream()));
          String buff = null;
          while ((buff = br_err.readLine()) != null) {
            sb.append("stderr:");
            sb.append(buff);
            sb.append("\n");
            try {Thread.sleep(100); } catch(Exception e) {}
          }
          br_err.close();
        } catch (IOException ioe) {
          System.out.println("Errorting execution errors.");
          ioe.printStackTrace();
        } finally {
          try {
            br_err.close();
          } catch (Exception ex) {}
        }
      }
      catch (Exception ex) {
        System.out.println(ex.getLocalizedMessage());
      }
      return sb.toString();
    }
  };
/

create or replace FUNCTION        veridata.oscmd (p_command   IN   VARCHAR2) RETURN VARCHAR2
  AS LANGUAGE JAVA NAME
    'OSCommand.executeCommand (java.lang.String) return java.lang.String';
/

exec dbms_java.grant_permission('VERIDATA', 'SYS:java.io.FilePermission','<<ALL FILES>>','execute');
exec dbms_java.grant_permission('VERIDATA','SYS:java.lang.RuntimePermission', 'writeFileDescriptor', '' );
exec dbms_java.grant_permission('VERIDATA','SYS:java.lang.RuntimePermission', 'readFileDescriptor', '' );

declare
  namTable varchar2(30) := 'F5542CW1';
begin
  dbms_output.put_line
  (
    veridata.oscmd
    (
      'cd /u01/app/oracle/product/ggs/dirdat/checksums/ORA;'||
      ' /bin/bash -c "/bin/ssh -i /home/oracle/.ssh/id_rsa oracle@10.141.200.29 '||
      '\"cd /acfs01/app_acfs/backup/JDE/Oracle; '||
      './table_checksum.sh '||namTable||'.sql; '||
      'gzip -c '||namTable||'_md5.csv\" '||
      '| /bin/gzip -cd > '||namTable||'_md5.csv"'
    )
  );
  execute immediate
  Replace
  (
    q'[insert --+ append
    into veridata.t_row_checksums(table_name, md5, idrow)
    select 'ora.%namTable%_md5.csv' table_name, md5, idrow
    from veridata.et_md5
    external modify ( location(DIRORACKSUM:'%namTable%_md5.csv') )]',
    '%namTable%',
    namTable
  );
  dbms_output.put_line('ORA: '||SQL%ROWCOUNT);
  commit;
  dbms_output.put_line(veridata.oscmd('/bin/bash -c "cd /u01/app/oracle/product/ggs/dirdat/checksums/DB2; ../table_checksum.sh '||namTable||'.sql"'));
  execute immediate
  Replace
  (
    q'[insert --+append
    into veridata.t_row_checksums(table_name, md5, idrow)
    select 'db2.%namTable%_md5.csv' table_name, md5, idrow
    from veridata.et_md5
    external modify ( location(DIRDB2CKSUM:'%namTable%_md5.csv') )]',
    '%namTable%',
    namTable
  );
  dbms_output.put_line('DB2: '||SQL%ROWCOUNT);
  commit;
  insert --+append
  into veridata.t_rep_tab_diff
  with p as (select namTable tab from dual)
  (
    select --+parallel(8)
      '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
    minus
    select '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
  )
  union
  (
    select --+parallel(8)
     '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
    minus
    select '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
  );
  Dbms_output.PUT_LINE('Diff size:'||SQL%ROWCOUNT);
  commit;
end;
/

select * from veridata.t_check_tables;

alter table veridata.t_check_tables add (new_rec_filter varchar2(1000));
alter table veridata.t_check_tables add (check_priority number(3));
alter table veridata.t_check_tables add (dt_lastcheck date);
alter table veridata.t_check_tables add (is_ora_cksum_ready number(1) default 0);
alter table veridata.t_check_tables add (is_db2_cksum_ready number(1) default 0);

update veridata.t_check_tables set new_rec_filter='WHERE ZMDTI>124000' where table_name='F01131M';
update veridata.t_check_tables set new_rec_filter='WHERE VOUPMJ>124000' where table_name='F03012Z1';
update veridata.t_check_tables set new_rec_filter='WHERE GLUPMJ>124000' where table_name='F0911';
update veridata.t_check_tables set new_rec_filter='WHERE SZUPMJ>124000' where table_name='F4011Z';
update veridata.t_check_tables set new_rec_filter='WHERE ALUPMJ>124000' where table_name='F4074';
update veridata.t_check_tables set new_rec_filter='WHERE ILDGL>124000' where table_name='F4111';
update veridata.t_check_tables set new_rec_filter='WHERE SDUPMJ>124000' where table_name='F4211';
update veridata.t_check_tables set new_rec_filter='WHERE SLUPMJ>124000' where table_name='F42199';
update veridata.t_check_tables set new_rec_filter='WHERE SZUPMJ>124000' where table_name='F47047';
update veridata.t_check_tables set new_rec_filter='WHERE S4UPMJ>124000' where table_name='F470471';
update veridata.t_check_tables set new_rec_filter='WHERE UDUPMJ>124000' where table_name='F49211';
update veridata.t_check_tables set new_rec_filter='WHERE UDUPMJ>124000' where table_name='F49219';
update veridata.t_check_tables set new_rec_filter='WHERE SIUPMJ>124000' where table_name='F554102P';
update veridata.t_check_tables set new_rec_filter='WHERE TSUPMJ>124000' where table_name='F5541330';
update veridata.t_check_tables set new_rec_filter='WHERE APUPMJ>124000' where table_name='F5547047';
update veridata.t_check_tables set new_rec_filter='WHERE OAUPMJ>124000' where table_name='F55O803';
update veridata.t_check_tables set new_rec_filter='WHERE OSUPMJ>124000' where table_name='F55S911';
update veridata.t_check_tables set new_rec_filter='WHERE FDUPMJ>124000' where table_name='F60NVDP';
update veridata.t_check_tables set new_rec_filter='WHERE PSUPMJ>124000' where table_name='F60PU002';
commit;

update veridata.t_check_tables set check_priority=1 where table_name='F01131M';
update veridata.t_check_tables set check_priority=1 where table_name='F03012Z1';
update veridata.t_check_tables set check_priority=1 where table_name='F0911';
update veridata.t_check_tables set check_priority=1 where table_name='F4011Z';
update veridata.t_check_tables set check_priority=1 where table_name='F4074';
update veridata.t_check_tables set check_priority=1 where table_name='F4111';
update veridata.t_check_tables set check_priority=1 where table_name='F4211';
update veridata.t_check_tables set check_priority=1 where table_name='F42199';
update veridata.t_check_tables set check_priority=1 where table_name='F47047';
update veridata.t_check_tables set check_priority=1 where table_name='F470471';
update veridata.t_check_tables set check_priority=1 where table_name='F49211';
update veridata.t_check_tables set check_priority=1 where table_name='F49219';
update veridata.t_check_tables set check_priority=1 where table_name='F554102P';
update veridata.t_check_tables set check_priority=1 where table_name='F5541330';
update veridata.t_check_tables set check_priority=1 where table_name='F5547047';
update veridata.t_check_tables set check_priority=1 where table_name='F55O803';
update veridata.t_check_tables set check_priority=1 where table_name='F55S911';
update veridata.t_check_tables set check_priority=1 where table_name='F60NVDP';
update veridata.t_check_tables set check_priority=1 where table_name='F60PU002';
update veridata.t_check_tables set check_priority=1 where table_name='F5542CW1';
update veridata.t_check_tables set check_priority=1 where table_name='F47003';
commit ;


GRANT CREATE JOB TO veridata;
grant execute on dbms_lock to veridata;
grant execute on DBMS_SCHEDULER to veridata;
grant read on directory DIRORACKSUM to veridata;
grant read on directory DIRDB2CKSUM to veridata;
grant write on directory DIRORACKSUM to veridata;
grant write on directory DIRDB2CKSUM to veridata;
alter table veridata.t_check_tables add (msgDB2Error varchar2(4000));
alter table veridata.t_check_tables add (msgORAError varchar2(4000));

create or replace package veridata.pkg_compare_data
as
  procedure TruncateCksumTables(iTableName in varchar2);
  procedure ChecksumDB2(iTableName in varchar2);
  procedure ChecksumORA(iTableName in varchar2);
  procedure RunTableCompare(iTableName in varchar2);
  procedure RunAllTables;
end;
/

create or replace package body veridata.pkg_compare_data
as
  procedure ChecksumDB2(iTableName in varchar2)
  is
  begin
    dbms_output.put_line(veridata.oscmd('/bin/bash -c "cd /u01/app/oracle/product/ggs/dirdat/checksums/DB2; ./table_checksum.sh '||iTableName||'.sql"'));
    execute immediate
    Replace
    (
      q'[insert --+append
      into veridata.t_row_checksums(table_name, md5, idrow)
      select 'db2.%namTable%_md5.csv' table_name, md5, idrow
      from veridata.et_md5_db2_%namTable%]',
      '%namTable%',
      iTableName
    );
    dbms_output.put_line('DB2: '||SQL%ROWCOUNT);
    update t_check_tables set is_db2_cksum_ready=1 where table_name=iTableName;
    commit;
  exception
    when others then
      update t_check_tables
         set is_db2_cksum_ready=-1, msgDB2Error=Dbms_Utility.format_Error_Stack
       where table_name=iTableName;
      commit;
  end;

  procedure ChecksumORA(iTableName in varchar2)
  is
    cmdRemote varchar2(4000);
  begin
    cmdRemote :=
        'cd /u01/app/oracle/product/ggs/dirdat/checksums/ORA;'||
        ' /bin/bash -c "/bin/ssh -i /home/oracle/.ssh/id_rsa oracle@10.141.200.29 '||
        '\"cd /acfs01/app_acfs/backup/JDE/Oracle; '||
        './table_checksum.sh '||iTableName||'.sql; '||
        'gzip -c '||iTableName||'_md5.csv; \" '||
        '| /bin/gzip -cd > '||iTableName||'_md5.csv"';
    dbms_output.put_line
    (
      veridata.oscmd
      (cmdRemote)
    );
    dbms_lock.SLEEP(30);
    execute immediate
    Replace
    (
      q'[insert --+ append
      into veridata.t_row_checksums(table_name, md5, idrow)
      select 'ora.%namTable%_md5.csv' table_name, md5, idrow
      from veridata.et_md5_ora_%namTable%]',
      '%namTable%',
      iTableName
    );
    dbms_output.put_line('ORA: '||SQL%ROWCOUNT);
    update t_check_tables set is_ora_cksum_ready=1 where table_name=iTableName;
    commit;
  exception
    when others then
      update t_check_tables
         set is_ora_cksum_ready=-1, msgORAError=Dbms_Utility.format_Error_Stack
       where table_name=iTableName;
      commit;
  end;

  procedure TruncateCksumTables(iTableName in varchar2)
  is
  begin
    for iPart in
    (
      with xml as
      (
        select
          dbms_xmlgen.getxmltype
          (
            'select table_name, partition_name, high_value '
            || 'from all_tab_partitions '
            ||'where table_name =''T_ROW_CHECKSUMS'''
            || ' and table_owner=''VERIDATA'''
          ) as x
          from  dual
      )
      select
          extractValue(rws.object_value, '/ROW/TABLE_NAME') table_name,
          extractValue(rws.object_value, '/ROW/PARTITION_NAME') partition
        from
          xml x,
          table(xmlsequence(extract(x.x, '/ROWSET/ROW'))) rws
       where extractValue(rws.object_value, '/ROW/HIGH_VALUE') like '%.'||upper(iTableName)||'_md5%'
    )
    loop
      execute immediate 'alter table veridata.'||iPart.table_name||' truncate partition '||iPart.partition;
    end loop;
    for iPart in
    (
      with xml as
      (
        select
          dbms_xmlgen.getxmltype
          (
            'select table_name, partition_name, high_value '
            || 'from all_tab_partitions '
            ||'where table_name =''T_REP_TAB_DIFF'''
            || ' and table_owner=''VERIDATA'''
          ) as x
          from  dual
      )
      select
          extractValue(rws.object_value, '/ROW/TABLE_NAME') table_name,
          extractValue(rws.object_value, '/ROW/PARTITION_NAME') partition
        from
          xml x,
          table(xmlsequence(extract(x.x, '/ROWSET/ROW'))) rws
       where extractValue(rws.object_value, '/ROW/HIGH_VALUE') like '%'||upper(iTableName)||'5%'
    )
    loop
      execute immediate 'alter table veridata.'||iPart.table_name||' truncate partition '||iPart.partition;
    end loop;
    update t_check_tables set dtcheck=null, is_ora_cksum_ready=0, is_db2_cksum_ready=0 where table_name=iTableName;
    commit;
  end;

  procedure ForkChildJobs(iTableName in varchar2)
  is
  begin
    dbms_scheduler.create_job
    (
      job_name=>'VERIDATA.CKDB2_'||iTableName,
      job_type=>'PLSQL_BLOCK',
      job_action=>'pkg_compare_data.ChecksumDB2('''||iTableName||''');',
      enabled=>true,
      auto_drop=>true
    );
    dbms_scheduler.create_job
    (
      job_name=>'VERIDATA.CKORA_'||iTableName,
      job_type=>'PLSQL_BLOCK',
      job_action=>'pkg_compare_data.ChecksumORA('''||iTableName||''');',
      enabled=>true,
      auto_drop=>true
    );
  end;

  procedure WaitForChildJobs(iTableName in varchar2)
  is
    isDB2CksumReady pls_integer :=0;
    isORACksumReady pls_integer :=0;
  begin
    loop
      commit;
      select is_db2_cksum_ready, is_ora_cksum_ready
        into isDB2CksumReady, isORACksumReady
        from t_check_tables
       where table_name = iTableName;
      if (isDB2CksumReady < 0)
      then
        raise_application_error(-20100,'DB2 checksum colleciton failed');
      end if;
      if (isORACksumReady < 0)
      then
        raise_application_error(-20100,'Oracle checksum colleciton failed');
      end if;
      exit when (isDB2CksumReady=1 and isORACksumReady=1);
      dbms_lock.sleep(30);
    end loop;
  end;

  procedure RunTableCompare(iTableName in varchar2)
  is
    lDiffRows pls_integer;
  begin
    TruncateCksumTables(iTableName);
    ForkChildJobs(iTableName);
    WaitForChildJobs(iTableName);
    insert /*+append*/ into t_rep_tab_diff(diff, table_name, md5)
    with p as (select iTableName tab from dual)
    (
      select /*+parallel(8)*/ '-' diff, p.tab tab, md5 from t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
      minus
      select '-' diff, p.tab tab, md5 from t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
    )
    union
    (
      select /*+parallel(8)*/ '+' diff, p.tab tab, md5 from t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
      minus
      select '+' diff, p.tab tab, md5 from t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
    );
    lDiffRows := SQL%ROWCOUNT;
    update t_check_tables ct set ct.dtcheck = sysdate, ct.nDiffRows = lDiffRows where table_name=iTableName;
    commit;
  end;

  procedure RunAllTables
  is
  begin
    null;
  end;
end;
/

select DBMS_METADATA.get_ddl('TABLE','T_CHECK_TABLES','VERIDATA') ddl from dual;

select * from veridata.t_check_tables where table_name='F55T257';




select * from veridata.t_check_tables
where needsrecheck=1
and  table_name not in (
'F4211',
'F4201',
'F4074',
'F0911') order by num_rows desc;

select * from veridata.t_check_tables where table_name='F5541014';

select * from veridata.t_check_tables where table_name='F60E001B';
alter table veridata.t_check_tables drop column ISDB2CKSUMREADY;
alter table veridata.t_check_tables drop column ISORACKSUMREADY;
alter table veridata.t_check_tables add (nDiffRows number(10));

select * from veridata.t_check_tables where check_priority=1 order by num_rows desc;

select * from veridata.t_check_tables where table_name='F4011Z';

select * from DBA_SCHEDULER_JOB_RUN_DETAILS where owner not in ('SYS','ORACLE_OCM') order by log_date desc;

select *
from veridata.t_check_tables
where table_name in
(
'F470471',
'F4111',
'F47047',
'F60PU002',
'F49219',
'F55S911',
'F554102P',
'F01131M',
'F5547047',
'F0911'
);


begin
  veridata.pkg_compare_data.RunTableCompare('F470471');
end;

begin
  dbms_output.PUT_LINE(veridata.oscmd('cd /u01/app/oracle/product/ggs/dirdat/checksums/ORA; /bin/bash -c "/bin/ssh -i /home/oracle/.ssh/id_rsa oracle@10.141.200.29 \"cd /acfs01/app_acfs/backup/JDE/Oracle; ./table_checksum.sh F4111.sql; gzip -c F4111_md5.csv\" | /bin/gzip -cd > F4111_md5.csv"'));
end;


begin
  dbms_output.PUT_LINE(veridata.oscmd('/bin/bash -c "cd /u01/app/oracle/product/ggs/dirdat/checksums/DB2; ../table_checksum.sh F4111.sql"'));
end;

select /*+parallel(6)*/
  table_name, count(*) nr
from veridata.t_row_checksums
where table_name like '%F55SC06_md5%'
  group by table_name
  order by nr desc;


select /*+parallel(6)*/ table_name, count(*) nr
from veridata.t_rep_tab_diff
  group by table_name
order by nr desc;


select * from DBA_TAB_PARTITIONS where table_name ='T_REP_TAB_DIFF';
alter table veridata.t_rep_tab_diff truncate partition SYS_P673;

select /*+parallel(4)*/ table_name, count(*)
from veridata.t_row_checksums where table_name in ('ora.F41021_md5.csv','db2.F41021_md5.csv') group by table_name;

alter table veridata.t_row_checksums truncate partition SYS_P376;
alter table veridata.t_row_checksums truncate partition SYS_P297;

alter tablespace TSDUSR add datafile size 4g autoextend on next 4g maxsize unlimited ;

delete from veridata.t_row_checksums where table_name='db2.F47003_md5.csv';

insert /*+append*/into veridata.t_row_checksums(table_name, md5, idrow)
select 'db2.F470461_md5.csv' table_name, md5, idrow
from veridata.et_md5
external modify ( location(DIRDB2CKSUM:'F470461_md5.csv') );
commit;

delete from veridata.t_row_checksums where table_name='ora.F47003_md5.csv';

insert /*+append*/into veridata.t_row_checksums(table_name, md5, idrow)
select 'ora.F47003_md5.csv' table_name, md5, idrow
from veridata.et_md5
external modify ( location(DIRORACKSUM:'F47003_md5.csv') );
commit;

select dbms_metadata.get_ddl('TABLE','ET_MD5','VERIDATA') ddl from dual;

select * from veridata.t_check_tables where table_name='F60E001B';

truncate table veridata.t_rep_tab_diff;

alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P412;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P410;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P402;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P398;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P400;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P395;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P408;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P415;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P420;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition SYS_P423;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition p_F55SC06;
alter table VERIDATA.T_REP_TAB_DIFF  truncate partition p_F4011Z;

delete from veridata.t_rep_tab_diff where table_name='F4011Z';

insert /*+append*/ into veridata.t_rep_tab_diff(diff, table_name, md5)
with p as (select 'F4011Z' tab from dual)
(
select /*+parallel(8)*/ '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
minus
select '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
)
union
(
select /*+parallel(8)*/ '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
minus
select '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
);
update veridata.t_check_tables set dtcheck=sysdate, t_check_tables.nDiffRows=0 where table_name='F4011Z';
commit;

select * from veridata.t_rep_tab_diff where table_name='F41021' and diff='+' and rownum<101;

select * from veridata.t_check_tables where dtcheck  is not null order by num_rows desc;

select count(*) from veridata.t_rep_tab_diff;
+--------+
|COUNT(*)|
+--------+
|0       |
+--------+

/*
ssh oracle@10.141.200.29 "cd /acfs01/app_acfs/backup/JDE/Oracle; ./table_checksum.sh F60T073R.sql; gzip -c F60T073R_md5.csv" | gzip -cd > F60T073R_md5.csv
*/

select * from v$tempfile;

alter database tempfile 1 autoextend on next 1g maxsize unlimited ;

select table_name, count(*) from  veridata.t_rep_tab_diff group by table_name;

select * from veridata.t_rep_tab_diff ;

create table veridata.bkp_rep_tab_diff as select * from veridata.t_rep_tab_diff;
truncate table veridata.t_rep_tab_diff;

begin
    for iPart in
    (
      with xml as
      (
        select
          dbms_xmlgen.getxmltype
          (
            'select table_name, partition_name, high_value '
            || 'from all_tab_partitions '
            ||'where table_name =''T_REP_TAB_DIFF'''
            || ' and table_owner=''VERIDATA'''
          ) as x
          from  dual
      )
      select
          extractValue(rws.object_value, '/ROW/PARTITION_NAME') partition,
          substr(extractValue(rws.object_value, '/ROW/HIGH_VALUE'),2,length(extractValue(rws.object_value, '/ROW/HIGH_VALUE'))-2) namTable
        from
          xml x,
          table(xmlsequence(extract(x.x, '/ROWSET/ROW'))) rws
       where extractValue(rws.object_value, '/ROW/PARTITION_NAME')!=substr(extractValue(rws.object_value, '/ROW/HIGH_VALUE'),2,length(extractValue(rws.object_value, '/ROW/HIGH_VALUE'))-2)
    )
    loop
      dbms_output.put_line(iPart.namTable||': alter table veridata.t_rep_tab_diff rename partition '||iPart.partition||' to P_'||upper(iPart.namTable));
      execute immediate 'alter table veridata.t_rep_tab_diff truncate partition '||iPart.partition;
    end loop;
end;

alter table veridata.t_rep_tab_diff rename partition PORA4111 to P_F4111;

begin
  for iTab in
  (
    select table_name
      from veridata.t_check_tables
     where table_name in
      (
        'F47046',
        'F4201',
        'F0414',
        'F60NVSP',
        'F60NVHP',
        'F0411',
        'F5541031',
        'F4311T',
        'F4301',
        'F0011',
        'F55S726',
        'F41112',
        'F4101Z1',
        'F41021',
        'F55SC05D',
        'F0014',
        'F55E103'
      )
  )
  loop
    delete from veridata.t_rep_tab_diff where table_name=iTab.TABLE_NAME;
    insert /*+append*/ into veridata.t_rep_tab_diff(diff, table_name, md5)
    with p as (select iTab.TABLE_NAME tab from dual)
    (
    select /*+parallel(8)*/ '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
    minus
    select '-' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
    )
    union
    (
    select /*+parallel(8)*/ '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='db2.'||p.tab||'_md5.csv'
    minus
    select '+' diff, p.tab tab, md5 from veridata.t_row_checksums, p where table_name='ora.'||p.tab||'_md5.csv'
    );
    commit;
  end loop;
end;

select * from veridata.t_check_tables where dtcheck is null order by num_rows desc;
select * from veridata.t_check_tables where table_name='F41021';

select DBMS_METADATA.get_ddl('TABLE','ET_MD5_DB2_F43121Z1','VERIDATA') ddl from dual;

declare
  ddlETDB2 varchar2(4000) :=
q'{CREATE TABLE VERIDATA.ET_MD5_DB2_%TAB%
  (	"IDROW" VARCHAR2(40),
"MD5" VARCHAR2(100)
  )
  ORGANIZATION EXTERNAL
  ( TYPE ORACLE_LOADER
    DEFAULT DIRECTORY "DIRDB2CKSUM"
    ACCESS PARAMETERS
    ( records delimited by newline
    nologfile
    nobadfile
    fields terminated by ';'
    missing field values are null
    reject rows with all null fields
    (
      idrow       CHAR(100),
      md5         CHAR(100)
    )
)
    LOCATION
      ( DIRDB2CKSUM:'%TAB%_md5.csv')
)
REJECT LIMIT 0 }';
begin
  for itab in (select table_name from veridata.t_check_tables)
  loop
    execute immediate Replace(ddlETDB2,'%TAB%', itab.table_name);
  end loop;
end;

declare
  ddlETDB2 varchar2(4000) :=
q'{CREATE TABLE VERIDATA.ET_MD5_ORA_%TAB%
  (	"IDROW" VARCHAR2(40),
"MD5" VARCHAR2(100)
  )
  ORGANIZATION EXTERNAL
  ( TYPE ORACLE_LOADER
    DEFAULT DIRECTORY "DIRORACKSUM"
    ACCESS PARAMETERS
    ( records delimited by newline
    nologfile
    nobadfile
    fields terminated by ';'
    missing field values are null
    reject rows with all null fields
    (
      idrow       CHAR(100),
      md5         CHAR(100)
    )
)
    LOCATION
      ( DIRORACKSUM:'%TAB%_md5.csv')
)
REJECT LIMIT 0 }';
begin
  for itab in (select table_name from veridata.t_check_tables)
  loop
    execute immediate Replace(ddlETDB2,'%TAB%', itab.table_name);
  end loop;
end;

select * from dba_tables where OWNER='VERIDATA' and table_name like 'ET_MD5%';

select table_name, dtcheck, nDiffRows
from veridata.t_check_tables
where needsrecheck=1 and table_name not in
                         ()
order by num_rows desc;

select table_name, dtcheck, num_rows, nDiffRows
from veridata.t_check_tables
where dtcheck>trunc(sysdate)+.333
order by nDiffRows desc, dtcheck desc;

and  table_name in
(
'F60NVDP',
'F470471',
'F4111',
'F47047',
'F60PU002',
'F49219'
);

update veridata.t_check_tables set t_check_tables.needsrecheck=0;
update veridata.t_check_tables set t_check_tables.needsrecheck=1 where table_name in
(select 'F00022' table_name
 from dual
 union all
 select 'F00092' table_name
 from dual
 union all
 select 'F0011' table_name
 from dual
 union all
 select 'F0014' table_name
 from dual
 union all
 select 'F0015' table_name
 from dual
 union all
 select 'F0018' table_name
 from dual
 union all
 select 'F0030' table_name
 from dual
 union all
 select 'F0030W' table_name
 from dual
 union all
 select 'F0101' table_name
 from dual
 union all
 select 'F0101Z2' table_name
 from dual
 union all
 select 'F0111' table_name
 from dual
 union all
 select 'F0111Z1' table_name
 from dual
 union all
 select 'F0115' table_name
 from dual
 union all
 select 'F01151' table_name
 from dual
 union all
 select 'F01151Z1' table_name
 from dual
 union all
 select 'F0115Z1' table_name
 from dual
 union all
 select 'F0116' table_name
 from dual
 union all
 select 'F0116T1' table_name
 from dual
 union all
 select 'F0150' table_name
 from dual
 union all
 select 'F03012' table_name
 from dual
 union all
 select 'F03B11' table_name
 from dual
 union all
 select 'F03B11T' table_name
 from dual
 union all
 select 'F03B13' table_name
 from dual
 union all
 select 'F03B14' table_name
 from dual
 union all
 select 'F0401' table_name
 from dual
 union all
 select 'F0401T' table_name
 from dual
 union all
 select 'F0411' table_name
 from dual
 union all
 select 'F0413' table_name
 from dual
 union all
 select 'F0414' table_name
 from dual
 union all
 select 'F0457' table_name
 from dual
 union all
 select 'F04571' table_name
 from dual
 union all
 select 'F04572' table_name
 from dual
 union all
 select 'F04572OW' table_name
 from dual
 union all
 select 'F04573' table_name
 from dual
 union all
 select 'F0901' table_name
 from dual
 union all
 select 'F0902' table_name
 from dual
 union all
 select 'F0902B' table_name
 from dual
 union all
 select 'F0911' table_name
 from dual
 union all
 select 'F1602' table_name
 from dual
 union all
 select 'F40095' table_name
 from dual
 union all
 select 'F4013' table_name
 from dual
 union all
 select 'F4070' table_name
 from dual
 union all
 select 'F4071' table_name
 from dual
 union all
 select 'F4072' table_name
 from dual
 union all
 select 'F4074' table_name
 from dual
 union all
 select 'F4090' table_name
 from dual
 union all
 select 'F4092' table_name
 from dual
 union all
 select 'F4093' table_name
 from dual
 union all
 select 'F40941' table_name
 from dual
 union all
 select 'F40942' table_name
 from dual
 union all
 select 'F40943' table_name
 from dual
 union all
 select 'F4100' table_name
 from dual
 union all
 select 'F41001' table_name
 from dual
 union all
 select 'F41002' table_name
 from dual
 union all
 select 'F4101' table_name
 from dual
 union all
 select 'F4101A' table_name
 from dual
 union all
 select 'F4101C' table_name
 from dual
 union all
 select 'F4101G' table_name
 from dual
 union all
 select 'F4101M' table_name
 from dual
 union all
 select 'F4101Z1' table_name
 from dual
 union all
 select 'F4101Z1A' table_name
 from dual
 union all
 select 'F4102' table_name
 from dual
 union all
 select 'F41021' table_name
 from dual
 union all
 select 'F4104' table_name
 from dual
 union all
 select 'F4105' table_name
 from dual
 union all
 select 'F4111' table_name
 from dual
 union all
 select 'F41112' table_name
 from dual
 union all
 select 'F4115' table_name
 from dual
 union all
 select 'F41291' table_name
 from dual
 union all
 select 'F4201' table_name
 from dual
 union all
 select 'F42019' table_name
 from dual
 union all
 select 'F4211' table_name
 from dual
 union all
 select 'F4229' table_name
 from dual
 union all
 select 'F4301' table_name
 from dual
 union all
 select 'F43090' table_name
 from dual
 union all
 select 'F4311' table_name
 from dual
 union all
 select 'F4311T' table_name
 from dual
 union all
 select 'F43121' table_name
 from dual
 union all
 select 'F43121T' table_name
 from dual
 union all
 select 'F5541013' table_name
 from dual
 union all
 select 'F5541014' table_name
 from dual
 union all
 select 'F5541030' table_name
 from dual
 union all
 select 'F5541031' table_name
 from dual
 union all
 select 'F5541032' table_name
 from dual
 union all
 select 'F5541033' table_name
 from dual
 union all
 select 'F5541034' table_name
 from dual
 union all
 select 'F5541040' table_name
 from dual
 union all
 select 'F554111A' table_name
 from dual
 union all
 select 'F554121A' table_name
 from dual
 union all
 select 'F5541330' table_name
 from dual
 union all
 select 'F55E103' table_name
 from dual
 union all
 select 'F55F001' table_name
 from dual
 union all
 select 'F55P043' table_name
 from dual
 union all
 select 'F55S018' table_name
 from dual
 union all
 select 'F55S081' table_name
 from dual
 union all
 select 'F55S082' table_name
 from dual
 union all
 select 'F55S220' table_name
 from dual
 union all
 select 'F55T256' table_name
 from dual
 union all
 select 'F55T257' table_name
 from dual
 union all
 select 'F60MRIN' table_name
 from dual
 union all
 select 'F60P043' table_name
 from dual
 union all
 select 'F60PU001' table_name
 from dual
 union all
 select 'F60PU002' table_name
 from dual
 union all
 select 'F60PU01W' table_name
 from dual
 union all
 select 'F60T802C' table_name
 from dual
 union all
 select 'F60X0101' table_name
 from dual);

alter table veridata.t_rep_tab_diff truncate partition p_F60NVDP;