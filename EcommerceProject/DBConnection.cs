using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;

namespace EcommerceProject
{
    public class DBConnection
    {
        SqlConnection conn;
        SqlCommand cmd;

        public DBConnection()
        {
            conn = new SqlConnection(@"server=LAPTOP-DSS900KV\SQLEXPRESS;database=Ecommerce;Integrated Security=true;");
        }

        public void fun_SPnonquery(SqlCommand cmd)
        {
            if (conn.State == ConnectionState.Open)
            {
                conn.Close();
            }
            cmd.Connection = conn;

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }

        public int fun_nonquery(string query)
        {
            if (conn.State == ConnectionState.Open)
            {
                conn.Close();
            }
            cmd = new SqlCommand(query, conn);
            conn.Open();
            var i = cmd.ExecuteNonQuery();
            conn.Close();

            return i;
        }

        public string fun_scalar(string query)
        {
            if (conn.State == ConnectionState.Open)
            {
                conn.Close();
            }
            cmd = new SqlCommand(query, conn);
            conn.Open();
            var i = cmd.ExecuteScalar().ToString();
            conn.Close();

            return i;
        }

        public SqlDataReader fun_reader(string query)
        {
            if (conn.State == ConnectionState.Open)
            {
                conn.Close();
            }
            cmd = new SqlCommand(query, conn);
            conn.Open();
            var i = cmd.ExecuteReader();
            //conn.Close();

            return i;
        }

        public DataSet fn_adapter(string query)
        {
            if (conn.State == ConnectionState.Open)
            {
                conn.Close();
            }
            SqlDataAdapter da = new SqlDataAdapter(query, conn);
            DataSet ds = new DataSet();
            da.Fill(ds);

            return ds;
        }

        public DataTable fn_adaptertable(string query)
        {
            if (conn.State == ConnectionState.Open)
            {
                conn.Close();
            }
            SqlDataAdapter da = new SqlDataAdapter(query, conn);
            DataTable dt = new DataTable();
            da.Fill(dt);

            return dt;
        }
    }
}