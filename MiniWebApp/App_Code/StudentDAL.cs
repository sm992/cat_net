using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MiniWebApp
{
    /// <summary>
    /// Data Access Layer - all database operations (CRUD) using ADO.NET.
    /// Every query uses parameterized commands to prevent SQL injection.
    /// </summary>
    public static class StudentDAL
    {
        private static string ConStr
        {
            get { return ConfigurationManager.ConnectionStrings["StudentDBConnection"].ConnectionString; }
        }

        // ---------- READ ----------
        public static List<Student> GetAll(string filterBy, string searchText)
        {
            List<Student> list = new List<Student>();

            string sql = "SELECT StudentId, FullName, Email, Phone, Gender, Course, Marks, IsActive, CreatedOn FROM Students";

            if (!string.IsNullOrEmpty(searchText) && filterBy == "Name")
            {
                sql += " WHERE FullName LIKE @Search";
            }
            else if (!string.IsNullOrEmpty(searchText) && filterBy == "Course")
            {
                sql += " WHERE Course LIKE @Search";
            }
            else if (!string.IsNullOrEmpty(searchText) && filterBy == "Email")
            {
                sql += " WHERE Email LIKE @Search";
            }

            sql += " ORDER BY StudentId DESC";

            using (SqlConnection con = new SqlConnection(ConStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                if (!string.IsNullOrEmpty(searchText))
                {
                    cmd.Parameters.AddWithValue("@Search", "%" + searchText + "%");
                }

                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader(CommandBehavior.CloseConnection))
                {
                    while (dr.Read())
                    {
                        list.Add(Map(dr));
                    }
                }
            }

            return list;
        }

        public static Student GetById(int id)
        {
            string sql = "SELECT StudentId, FullName, Email, Phone, Gender, Course, Marks, IsActive, CreatedOn FROM Students WHERE StudentId = @Id";

            using (SqlConnection con = new SqlConnection(ConStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@Id", id);
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        return Map(dr);
                    }
                }
            }

            return null;
        }

        public static int GetCount()
        {
            using (SqlConnection con = new SqlConnection(ConStr))
            using (SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM Students", con))
            {
                con.Open();
                return (int)cmd.ExecuteScalar();   // ExecuteScalar demo
            }
        }

        // Distinct course list used to fill the DropDownList controls.
        public static List<string> GetCourses()
        {
            List<string> courses = new List<string>();

            using (SqlConnection con = new SqlConnection(ConStr))
            using (SqlCommand cmd = new SqlCommand("SELECT DISTINCT Course FROM Students ORDER BY Course", con))
            {
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        courses.Add(dr.GetString(0));
                    }
                }
            }

            return courses;
        }

        // ---------- CREATE ----------
        public static int Insert(Student s)
        {
            string sql = "INSERT INTO Students (FullName, Email, Phone, Gender, Course, Marks, IsActive) " +
                         "VALUES (@FullName, @Email, @Phone, @Gender, @Course, @Marks, @IsActive); " +
                         "SELECT SCOPE_IDENTITY();";

            using (SqlConnection con = new SqlConnection(ConStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                AddParameters(cmd, s);
                con.Open();
                object result = cmd.ExecuteScalar();     // returns new identity id
                return Convert.ToInt32(result);
            }
        }

        // ---------- UPDATE ----------
        public static bool Update(Student s)
        {
            string sql = "UPDATE Students SET FullName=@FullName, Email=@Email, Phone=@Phone, " +
                         "Gender=@Gender, Course=@Course, Marks=@Marks, IsActive=@IsActive " +
                         "WHERE StudentId=@StudentId";

            using (SqlConnection con = new SqlConnection(ConStr))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                AddParameters(cmd, s);
                cmd.Parameters.AddWithValue("@StudentId", s.StudentId);

                con.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // ---------- DELETE ----------
        public static bool Delete(int id)
        {
            using (SqlConnection con = new SqlConnection(ConStr))
            using (SqlCommand cmd = new SqlCommand("DELETE FROM Students WHERE StudentId = @Id", con))
            {
                cmd.Parameters.AddWithValue("@Id", id);
                con.Open();
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        private static void AddParameters(SqlCommand cmd, Student s)
        {
            cmd.Parameters.AddWithValue("@FullName", s.FullName);
            cmd.Parameters.AddWithValue("@Email", s.Email);
            cmd.Parameters.AddWithValue("@Phone", (object)s.Phone ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Gender", (object)s.Gender ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Course", s.Course);
            cmd.Parameters.AddWithValue("@Marks", s.Marks);
            cmd.Parameters.AddWithValue("@IsActive", s.IsActive);
        }

        private static Student Map(SqlDataReader dr)
        {
            Student s = new Student();
            s.StudentId = Convert.ToInt32(dr["StudentId"]);
            s.FullName = dr["FullName"].ToString();
            s.Email = dr["Email"].ToString();
            s.Phone = dr["Phone"] == DBNull.Value ? "" : dr["Phone"].ToString();
            s.Gender = dr["Gender"] == DBNull.Value ? "" : dr["Gender"].ToString();
            s.Course = dr["Course"].ToString();
            s.Marks = Convert.ToInt32(dr["Marks"]);
            s.IsActive = Convert.ToBoolean(dr["IsActive"]);
            s.CreatedOn = Convert.ToDateTime(dr["CreatedOn"]);
            return s;
        }
    }
}
