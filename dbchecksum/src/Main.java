import java.io.*;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.nio.charset.StandardCharsets;

import java.sql.*;

import static java.sql.Connection.TRANSACTION_SERIALIZABLE;

public class Main
{
  public static void main(String[] args)
  {
    Connection connection = null;
    String strOutput ="";
    try
    {
      Class.forName(System.getenv("DBEXPORT_JDBC_DRIVER")); //"com.ibm.as400.access.AS400JDBCDriver"
      //String url = "jdbc:as400://127.0.0.1/PDDTASEA;block size=512;";
      connection = DriverManager.getConnection(args[0], args[1], args[2]);
      if (args[3].equals("1"))
      {
        connection.setAutoCommit(false);
        connection.setTransactionIsolation(TRANSACTION_SERIALIZABLE);
      }
      Statement qryGetData = connection.createStatement();
      BufferedReader rdSQL = new BufferedReader(new FileReader(args[3]));
      StringBuilder strSQL = new StringBuilder();
      String strSQLLine = null;
      while((strSQLLine = rdSQL.readLine()) != null)
      {
        strSQL.append(strSQLLine);
        strSQL.append(System.lineSeparator());
      }
      qryGetData.setFetchSize(10000);
      ResultSet rsOut = qryGetData.executeQuery(strSQL.toString());
      ResultSetMetaData descOut = rsOut.getMetaData();
      FileWriter fwrMD5s = new FileWriter(args[3].substring(0, args[3].length()-4)+"_md5.csv");
      PrintWriter pwrMD5s = new PrintWriter(fwrMD5s);
      FileWriter fwrRowData = new FileWriter(args[3].substring(0, args[3].length()-4)+"_data.csv");
      PrintWriter pwrRowData = new PrintWriter(fwrRowData);
      int nOutCols = descOut.getColumnCount();
      long nRSRows = 0;
      while (rsOut.next())
      {
        StringBuilder strLine = new StringBuilder();
        for (int iCol=1; iCol < nOutCols; iCol++) // last column is ROWID/RRN, but present in both files
        {
//          strLine.append(rsOut.getString(iCol)).append('\uC2A0');
          String strColValue = rsOut.getString(iCol);
          if (strColValue==null)
            strLine.append(';');
          else
            strLine.append(strColValue).append(';');
        }
        MessageDigest mdRow = MessageDigest.getInstance("MD5");
        byte[] hashRowMD5 = mdRow.digest(strLine.toString().getBytes(StandardCharsets.UTF_8));
        strLine.append(rsOut.getString(nOutCols)); // append RRN/ROWID only after the hash is calculated
        pwrRowData.println(strLine.toString());
        StringBuilder hexString = new StringBuilder();
        hexString.append(rsOut.getString(nOutCols)); // RRN or ROWID to table_rows_md5.csv
        hexString.append(';');
        for (byte bMD5 : hashRowMD5)
        {
          hexString.append(String.format("%02x", bMD5));
        }
        pwrMD5s.println(hexString);
        nRSRows++;
      }
      fwrMD5s.close();
      fwrRowData.close();
      System.err.println(nRSRows);
    }
    catch (IOException errIO)
    {
      errIO.printStackTrace();
      System.exit(1);
    }
    catch (NoSuchAlgorithmException err)
    {
      err.printStackTrace();
      System.exit(1);
    }
    catch (ClassNotFoundException e)
    {
      e.printStackTrace();
      System.exit(1);
    }
    catch (SQLException e)
    {
      e.printStackTrace();
      System.exit(2);
    }
  }
}