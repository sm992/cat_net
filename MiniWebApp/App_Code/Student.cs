using System;

namespace MiniWebApp
{
    /// <summary>
    /// Model class representing one row of the Students table.
    /// </summary>
    public class Student
    {
        public int StudentId { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Gender { get; set; }
        public string Course { get; set; }
        public int Marks { get; set; }
        public bool IsActive { get; set; }
        public DateTime CreatedOn { get; set; }
    }
}
