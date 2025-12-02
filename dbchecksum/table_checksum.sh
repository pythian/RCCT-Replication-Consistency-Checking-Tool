#!/bin/bash
export DBEXPORT_JDBC_DRIVER=com.ibm.as400.access.AS400JDBCDriver
/bin/java -classpath /u01/app/oracle/product/ggs/dirdat/checksums/ojdbc8.jar:/u01/app/oracle/product/ggs/dirdat/checksums/jt400.jar:/u01/app/oracle/product/ggs/dirdat/checksums/dbchecksum.jar Main "jdbc:as400://127.0.0.1/db2dbname" gguser '*******' $1

