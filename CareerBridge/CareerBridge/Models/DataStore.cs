using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;

namespace CareerBridge
{
    // Simple in-memory data for the first version of the website.
    // The sample data is created again every time the website starts.
    // Later these lists can be replaced by SQL Server queries (SqlConnection, SqlCommand, SqlParameter).

    public class UserAccount
    {
        public int UserID { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string PasswordHash { get; set; }
        public string Role { get; set; }          // Admin, Employer or JobSeeker
        public bool IsActive { get; set; }
        public DateTime CreatedDate { get; set; }
    }

    public class JobSeeker
    {
        public int SeekerID { get; set; }
        public int UserID { get; set; }
        public string Phone { get; set; }
        public string City { get; set; }
        public string Education { get; set; }
        public string Skills { get; set; }
        public string CVPath { get; set; }        // Example: ~/App_Data/CVs/abc.pdf
    }

    public class Employer
    {
        public int EmployerID { get; set; }
        public int UserID { get; set; }           // 0 = company without a login account
        public string CompanyName { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Address { get; set; }
        public string Description { get; set; }
        public string ApprovalStatus { get; set; } // Pending, Approved or Rejected
        public DateTime RegisteredDate { get; set; }
    }

    public class Category
    {
        public int CategoryID { get; set; }
        public string CategoryName { get; set; }
    }

    public class Job
    {
        public int JobID { get; set; }
        public int EmployerID { get; set; }
        public int CategoryID { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public decimal? Salary { get; set; }
        public string City { get; set; }
        public DateTime PostedDate { get; set; }
        public DateTime Deadline { get; set; }
        public string Status { get; set; }        // Open or Closed
    }

    public class JobApplication
    {
        public int ApplicationID { get; set; }
        public int JobID { get; set; }
        public int SeekerID { get; set; }
        public DateTime AppliedDate { get; set; }
        public string Status { get; set; }        // Pending, Shortlisted, Rejected or Hired
    }

    public class SavedJob
    {
        public int SavedID { get; set; }
        public int SeekerID { get; set; }
        public int JobID { get; set; }
        public DateTime SavedDate { get; set; }
    }

    public static class DataStore
    {
        public static readonly List<UserAccount> Users = new List<UserAccount>();
        public static readonly List<JobSeeker> Seekers = new List<JobSeeker>();
        public static readonly List<Employer> Employers = new List<Employer>();
        public static readonly List<Category> Categories = new List<Category>();
        public static readonly List<Job> Jobs = new List<Job>();
        public static readonly List<JobApplication> Applications = new List<JobApplication>();
        public static readonly List<SavedJob> SavedJobs = new List<SavedJob>();

        static DataStore()
        {
            SeedData();
        }

        // ---------------------------------------------------------------- ids
        public static int NextId(IEnumerable<int> ids) { return ids.Any() ? ids.Max() + 1 : 1; }
        public static int NextUserId() { return NextId(Users.Select(u => u.UserID)); }
        public static int NextSeekerId() { return NextId(Seekers.Select(s => s.SeekerID)); }
        public static int NextEmployerId() { return NextId(Employers.Select(e => e.EmployerID)); }
        public static int NextCategoryId() { return NextId(Categories.Select(c => c.CategoryID)); }
        public static int NextJobId() { return NextId(Jobs.Select(j => j.JobID)); }
        public static int NextApplicationId() { return NextId(Applications.Select(a => a.ApplicationID)); }
        public static int NextSavedId() { return NextId(SavedJobs.Select(s => s.SavedID)); }

        // ---------------------------------------------------------------- passwords
        // The SRS asks for PBKDF2 with a salt. SHA-256 is used here to keep the first version simple.
        public static string Hash(string text)
        {
            using (SHA256 sha = SHA256.Create())
            {
                return Convert.ToBase64String(sha.ComputeHash(Encoding.UTF8.GetBytes(text)));
            }
        }

        // ---------------------------------------------------------------- users, seekers, employers
        public static UserAccount FindUserByEmail(string email)
        {
            return Users.FirstOrDefault(u => string.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase));
        }

        public static UserAccount UserById(int id) { return Users.FirstOrDefault(u => u.UserID == id); }

        public static UserAccount Login(string email, string password)
        {
            UserAccount user = FindUserByEmail(email);
            if (user != null && user.PasswordHash == Hash(password)) return user;
            return null;
        }

        public static UserAccount AddUser(string fullName, string email, string password, string role)
        {
            UserAccount user = new UserAccount
            {
                UserID = NextUserId(),
                FullName = fullName,
                Email = email,
                PasswordHash = Hash(password),
                Role = role,
                IsActive = true,
                CreatedDate = DateTime.Now
            };
            Users.Add(user);
            return user;
        }

        public static JobSeeker AddSeeker(int userId)
        {
            JobSeeker seeker = new JobSeeker { SeekerID = NextSeekerId(), UserID = userId, Phone = "", City = "Hargeysa", Education = "", Skills = "" };
            Seekers.Add(seeker);
            return seeker;
        }

        public static Employer AddEmployer(int userId, string companyName, string email)
        {
            Employer employer = new Employer
            {
                EmployerID = NextEmployerId(),
                UserID = userId,
                CompanyName = companyName,
                Email = email,
                Phone = "",
                Address = "",
                Description = "",
                ApprovalStatus = "Pending",
                RegisteredDate = DateTime.Now
            };
            Employers.Add(employer);
            return employer;
        }

        public static JobSeeker SeekerById(int id) { return Seekers.FirstOrDefault(s => s.SeekerID == id); }
        public static JobSeeker SeekerByUser(int userId) { return Seekers.FirstOrDefault(s => s.UserID == userId); }
        public static Employer EmployerById(int id) { return Employers.FirstOrDefault(e => e.EmployerID == id); }
        public static Employer EmployerByUser(int userId) { return Employers.FirstOrDefault(e => e.UserID == userId && userId != 0); }

        public static string CompanyName(int employerId)
        {
            Employer e = EmployerById(employerId);
            return e == null ? "" : e.CompanyName;
        }

        public static void SetEmployerStatus(int id, string status)
        {
            Employer e = EmployerById(id);
            if (e != null) e.ApprovalStatus = status;
        }

        public static void ToggleUser(int id)
        {
            UserAccount u = UserById(id);
            if (u != null && u.Role != "Admin") u.IsActive = !u.IsActive;
        }

        public static List<object> EmployerRows(string status)
        {
            return Employers.Where(e => string.IsNullOrEmpty(status) || e.ApprovalStatus == status)
                .OrderBy(e => e.EmployerID)
                .Select(e => (object)new
                {
                    EmployerID = e.EmployerID,
                    CompanyName = e.CompanyName,
                    Email = e.Email,
                    RegisteredDate = e.RegisteredDate,
                    ApprovalStatus = e.ApprovalStatus
                }).ToList();
        }

        public static List<object> UserRows(string search, string role)
        {
            return Users.Where(u => (string.IsNullOrEmpty(role) || u.Role == role) &&
                    (string.IsNullOrEmpty(search) ||
                     u.FullName.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0 ||
                     u.Email.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0))
                .OrderBy(u => u.UserID)
                .Select(u => (object)new
                {
                    UserID = u.UserID,
                    FullName = u.FullName,
                    Email = u.Email,
                    Role = u.Role,
                    CreatedDate = u.CreatedDate,
                    IsActive = u.IsActive
                }).ToList();
        }

        // ---------------------------------------------------------------- categories
        public static string CategoryName(int id)
        {
            Category c = Categories.FirstOrDefault(x => x.CategoryID == id);
            return c == null ? "" : c.CategoryName;
        }

        public static void AddCategory(string name)
        {
            Categories.Add(new Category { CategoryID = NextCategoryId(), CategoryName = name });
        }

        public static bool CategoryExists(string name)
        {
            return Categories.Any(c => string.Equals(c.CategoryName, name, StringComparison.OrdinalIgnoreCase));
        }

        public static void RenameCategory(int id, string name)
        {
            Category c = Categories.FirstOrDefault(x => x.CategoryID == id);
            if (c != null) c.CategoryName = name;
        }

        public static int CategoryJobCount(int id) { return Jobs.Count(j => j.CategoryID == id); }

        public static void DeleteCategory(int id) { Categories.RemoveAll(c => c.CategoryID == id); }

        // Home page tiles: number of open jobs in each category.
        public static List<object> CategoryRows()
        {
            return Categories.Select(c => (object)new
            {
                CategoryID = c.CategoryID,
                CategoryName = c.CategoryName,
                JobCount = Jobs.Count(j => j.CategoryID == c.CategoryID && IsOpen(j))
            }).ToList();
        }

        // Categories admin page: number of all jobs in each category.
        public static List<object> CategoryAdminRows()
        {
            return Categories.Select(c => (object)new
            {
                CategoryID = c.CategoryID,
                CategoryName = c.CategoryName,
                JobCount = CategoryJobCount(c.CategoryID)
            }).ToList();
        }

        // ---------------------------------------------------------------- jobs
        public static Job GetJob(int id) { return Jobs.FirstOrDefault(j => j.JobID == id); }

        // A job is open when its status is Open and its deadline has not passed (SRS FR-16).
        public static bool IsOpen(Job j)
        {
            return j.Status == "Open" && j.Deadline.Date >= DateTime.Today;
        }

        public static int OpenJobCount() { return Jobs.Count(j => IsOpen(j)); }

        public static int CountOpenJobsOfEmployer(int employerId)
        {
            return Jobs.Count(j => j.EmployerID == employerId && IsOpen(j));
        }

        public static bool CanManage(Job job, string role, int employerId)
        {
            if (job == null) return false;
            if (role == "Admin") return true;
            return role == "Employer" && job.EmployerID == employerId;
        }

        public static Job NewJob(int employerId)
        {
            return new Job
            {
                JobID = NextJobId(),
                EmployerID = employerId,
                Status = "Open",
                PostedDate = DateTime.Now,
                Title = "",
                Description = "",
                City = ""
            };
        }

        public static void DeleteJob(int jobId)
        {
            Applications.RemoveAll(a => a.JobID == jobId);
            SavedJobs.RemoveAll(s => s.JobID == jobId);
            Jobs.RemoveAll(j => j.JobID == jobId);
        }

        public static List<object> SearchJobs(string keyword, int? categoryId, string city)
        {
            IEnumerable<Job> query = Jobs.Where(j => IsOpen(j));
            if (!string.IsNullOrEmpty(keyword))
            {
                query = query.Where(j =>
                    j.Title.IndexOf(keyword, StringComparison.OrdinalIgnoreCase) >= 0 ||
                    j.Description.IndexOf(keyword, StringComparison.OrdinalIgnoreCase) >= 0);
            }
            if (categoryId.HasValue) query = query.Where(j => j.CategoryID == categoryId.Value);
            if (!string.IsNullOrEmpty(city)) query = query.Where(j => j.City == city);

            return query.OrderByDescending(j => j.PostedDate).Select(j => JobRow(j)).ToList();
        }

        private static object JobRow(Job j)
        {
            return new
            {
                JobID = j.JobID,
                Title = j.Title,
                CompanyName = CompanyName(j.EmployerID),
                CategoryName = CategoryName(j.CategoryID),
                City = j.City,
                Salary = j.Salary,
                Deadline = j.Deadline
            };
        }

        public static List<object> ManageJobRows(int? employerId)
        {
            return Jobs.Where(j => !employerId.HasValue || j.EmployerID == employerId.Value)
                .OrderByDescending(j => j.PostedDate)
                .Select(j => (object)new
                {
                    JobID = j.JobID,
                    Title = j.Title,
                    CategoryName = CategoryName(j.CategoryID),
                    City = j.City,
                    Deadline = j.Deadline,
                    ApplicantCount = Applications.Count(a => a.JobID == j.JobID),
                    Status = j.Status
                }).ToList();
        }

        public static List<object> JobPickerRows(int? employerId)
        {
            return Jobs.Where(j => !employerId.HasValue || j.EmployerID == employerId.Value)
                .OrderByDescending(j => j.PostedDate)
                .Select(j => (object)new { JobID = j.JobID, Title = j.Title }).ToList();
        }

        // ---------------------------------------------------------------- applications
        public static bool HasApplied(int jobId, int seekerId)
        {
            return Applications.Any(a => a.JobID == jobId && a.SeekerID == seekerId);
        }

        public static JobApplication AddApplication(int jobId, int seekerId)
        {
            JobApplication a = new JobApplication
            {
                ApplicationID = NextApplicationId(),
                JobID = jobId,
                SeekerID = seekerId,
                AppliedDate = DateTime.Now,
                Status = "Pending"
            };
            Applications.Add(a);
            return a;
        }

        public static JobApplication GetApplication(int id)
        {
            return Applications.FirstOrDefault(a => a.ApplicationID == id);
        }

        public static void SetApplicationStatus(int id, string status)
        {
            JobApplication a = GetApplication(id);
            if (a != null) a.Status = status;
        }

        public static int CountApplications(int seekerId, string status)
        {
            return Applications.Count(a => a.SeekerID == seekerId && (status == null || a.Status == status));
        }

        public static int CountEmployerApplications(int employerId, string status)
        {
            return Applications.Count(a => IsJobOf(a.JobID, employerId) && (status == null || a.Status == status));
        }

        private static bool IsJobOf(int jobId, int employerId)
        {
            return Jobs.Any(j => j.JobID == jobId && j.EmployerID == employerId);
        }

        // Applications of one job seeker (My Applications page).
        public static List<object> SeekerApplicationRows(int seekerId)
        {
            return Applications.Where(a => a.SeekerID == seekerId)
                .OrderByDescending(a => a.AppliedDate)
                .Select(a => (object)ApplicationRow(a)).ToList();
        }

        private static object ApplicationRow(JobApplication a)
        {
            Job j = GetJob(a.JobID);
            return new
            {
                ApplicationID = a.ApplicationID,
                Title = j == null ? "" : j.Title,
                CompanyName = j == null ? "" : CompanyName(j.EmployerID),
                City = j == null ? "" : j.City,
                AppliedDate = a.AppliedDate,
                Status = a.Status
            };
        }

        // Latest applications to the jobs of one employer (Dashboard page).
        public static List<object> EmployerApplicantRows(int employerId)
        {
            return Applications.Where(a => IsJobOf(a.JobID, employerId))
                .OrderByDescending(a => a.AppliedDate)
                .Select(a => (object)new
                {
                    FullName = ApplicantName(a.SeekerID),
                    Title = JobTitle(a.JobID),
                    AppliedDate = a.AppliedDate,
                    Status = a.Status
                }).ToList();
        }

        // All applicants of one job (Applicants page).
        public static List<object> ApplicantRows(int jobId)
        {
            return Applications.Where(a => a.JobID == jobId)
                .OrderByDescending(a => a.AppliedDate)
                .Select(a => (object)ApplicantRow(a)).ToList();
        }

        private static object ApplicantRow(JobApplication a)
        {
            JobSeeker s = SeekerById(a.SeekerID);
            UserAccount u = s == null ? null : UserById(s.UserID);
            return new
            {
                ApplicationID = a.ApplicationID,
                FullName = u == null ? "" : u.FullName,
                Email = u == null ? "" : u.Email,
                Phone = s == null ? "" : s.Phone,
                City = s == null ? "" : s.City,
                AppliedDate = a.AppliedDate,
                Status = a.Status
            };
        }

        private static string ApplicantName(int seekerId)
        {
            JobSeeker s = SeekerById(seekerId);
            UserAccount u = s == null ? null : UserById(s.UserID);
            return u == null ? "" : u.FullName;
        }

        private static string JobTitle(int jobId)
        {
            Job j = GetJob(jobId);
            return j == null ? "" : j.Title;
        }

        // ---------------------------------------------------------------- saved jobs
        public static bool SaveJob(int seekerId, int jobId)
        {
            if (seekerId == 0 || GetJob(jobId) == null) return false;
            if (SavedJobs.Any(s => s.SeekerID == seekerId && s.JobID == jobId)) return false;
            SavedJobs.Add(new SavedJob { SavedID = NextSavedId(), SeekerID = seekerId, JobID = jobId, SavedDate = DateTime.Now });
            return true;
        }

        public static void RemoveSaved(int savedId)
        {
            SavedJobs.RemoveAll(s => s.SavedID == savedId);
        }

        public static List<object> SavedJobRows(int seekerId)
        {
            return SavedJobs.Where(s => s.SeekerID == seekerId)
                .Select(s => (object)SavedRow(s)).ToList();
        }

        private static object SavedRow(SavedJob s)
        {
            Job j = GetJob(s.JobID);
            return new
            {
                SavedID = s.SavedID,
                JobID = s.JobID,
                Title = j == null ? "" : j.Title,
                CompanyName = j == null ? "" : CompanyName(j.EmployerID),
                CategoryName = j == null ? "" : CategoryName(j.CategoryID),
                City = j == null ? "" : j.City,
                Salary = j == null ? (decimal?)null : j.Salary,
                Deadline = j == null ? DateTime.MinValue : j.Deadline
            };
        }

        // ---------------------------------------------------------------- reports
        public static List<object> JobsPerCategoryRows()
        {
            return Categories.Select(c => (object)new
            {
                CategoryName = c.CategoryName,
                TotalJobs = Jobs.Count(j => j.CategoryID == c.CategoryID),
                OpenJobs = Jobs.Count(j => j.CategoryID == c.CategoryID && IsOpen(j)),
                ClosedJobs = Jobs.Count(j => j.CategoryID == c.CategoryID && !IsOpen(j))
            }).ToList();
        }

        public static List<object> ApplicationsPerJobRows()
        {
            return Jobs.Select(j => (object)new
            {
                Title = j.Title,
                CompanyName = CompanyName(j.EmployerID),
                Deadline = j.Deadline,
                TotalApplications = Applications.Count(a => a.JobID == j.JobID),
                Shortlisted = Applications.Count(a => a.JobID == j.JobID && a.Status == "Shortlisted"),
                Hired = Applications.Count(a => a.JobID == j.JobID && a.Status == "Hired")
            }).ToList();
        }

        // The first day of every month in which something happened.
        public static List<DateTime> MonthStarts()
        {
            IEnumerable<DateTime> dates = Users.Select(u => u.CreatedDate)
                .Concat(Jobs.Select(j => j.PostedDate))
                .Concat(Applications.Select(a => a.AppliedDate));
            return dates.Select(d => new DateTime(d.Year, d.Month, 1))
                .Distinct().OrderByDescending(d => d).ToList();
        }

        public static List<string> MonthNames()
        {
            return MonthStarts().Select(m => m.ToString("MMMM yyyy")).ToList();
        }

        public static List<object> MonthlyActivityRows(string monthName)
        {
            List<object> rows = new List<object>();
            foreach (DateTime m in MonthStarts())
            {
                string name = m.ToString("MMMM yyyy");
                if (!string.IsNullOrEmpty(monthName) && name != monthName) continue;
                rows.Add(new
                {
                    MonthName = name,
                    NewUsers = Users.Count(u => SameMonth(u.CreatedDate, m)),
                    NewJobs = Jobs.Count(j => SameMonth(j.PostedDate, m)),
                    NewApplications = Applications.Count(a => SameMonth(a.AppliedDate, m))
                });
            }
            return rows;
        }

        private static bool SameMonth(DateTime d, DateTime m)
        {
            return d.Year == m.Year && d.Month == m.Month;
        }

        // ---------------------------------------------------------------- sample data
        private static void AddJobSeed(string title, string company, string category, string city, decimal salary, DateTime posted, DateTime deadline)
        {
            Employer emp = Employers.First(e => e.CompanyName == company);
            Category cat = Categories.First(c => c.CategoryName == category);
            Jobs.Add(new Job
            {
                JobID = NextJobId(),
                EmployerID = emp.EmployerID,
                CategoryID = cat.CategoryID,
                Title = title,
                Description = "We are looking for a " + title + " to work in " + city + ". Upload your CV (PDF) before you apply.",
                Salary = salary,
                City = city,
                PostedDate = posted,
                Deadline = deadline,
                Status = "Open"
            });
        }

        private static void SeedData()
        {
            string[] categories = { "Information Technology", "Education", "Healthcare", "Finance & Accounting",
                                    "Sales & Marketing", "Engineering & Construction", "Hospitality", "Logistics & Transport" };
            foreach (string name in categories) AddCategory(name);

            // Login accounts (password for all of them: 1234)
            AddUser("System Administrator", "admin@careerbridge.example", "1234", "Admin");
            UserAccount hodan = AddUser("Hodan Ali", "hodan@example.com", "1234", "JobSeeker");
            UserAccount abdi = AddUser("Abdi Warsame", "abdi.w@example.com", "1234", "JobSeeker");
            UserAccount farhiya = AddUser("Farhiya Jama", "farhiya@example.com", "1234", "JobSeeker");
            UserAccount sahal = AddUser("Sahal Tech Solutions", "info@sahaltech.example", "1234", "Employer");
            UserAccount dayax = AddUser("Dayax Marketing Agency", "hello@dayax.example", "1234", "Employer");

            AddSeeker(hodan.UserID);
            JobSeeker abdiSeeker = AddSeeker(abdi.UserID);
            JobSeeker farhiyaSeeker = AddSeeker(farhiya.UserID);

            AddEmployer(sahal.UserID, "Sahal Tech Solutions", sahal.Email).ApprovalStatus = "Approved";
            AddEmployer(dayax.UserID, "Dayax Marketing Agency", dayax.Email); // stays Pending

            // Companies that post jobs but have no login account
            foreach (string company in new[] { "Nuurad Education Center", "Ubax Medical Clinic", "Horyaal Logistics", "Waaberi Construction", "Samsam Hotel" })
            {
                AddEmployer(0, company, "contact@" + company.Split(' ')[0].ToLower() + ".example").ApprovalStatus = "Approved";
            }

            AddJobSeed("Junior Web Developer", "Sahal Tech Solutions", "Information Technology", "Hargeysa", 600, new DateTime(2026, 11, 28), new DateTime(2026, 12, 20));
            AddJobSeed("Primary School Teacher", "Nuurad Education Center", "Education", "Borama", 350, new DateTime(2026, 11, 25), new DateTime(2026, 12, 15));
            AddJobSeed("Registered Nurse", "Ubax Medical Clinic", "Healthcare", "Hargeysa", 500, new DateTime(2026, 11, 27), new DateTime(2026, 12, 18));
            AddJobSeed("Accountant", "Horyaal Logistics", "Finance & Accounting", "Berbera", 550, new DateTime(2026, 11, 24), new DateTime(2026, 12, 10));
            AddJobSeed("Site Engineer", "Waaberi Construction", "Engineering & Construction", "Burao", 800, new DateTime(2026, 11, 20), new DateTime(2026, 12, 30));
            AddJobSeed("Hotel Receptionist", "Samsam Hotel", "Hospitality", "Hargeysa", 300, new DateTime(2026, 11, 29), new DateTime(2026, 12, 12));
            AddJobSeed("Delivery Driver", "Horyaal Logistics", "Logistics & Transport", "Burao", 320, new DateTime(2026, 11, 22), new DateTime(2026, 12, 14));

            int firstJobId = Jobs[0].JobID;
            AddApplication(firstJobId, abdiSeeker.SeekerID).Status = "Shortlisted";
            AddApplication(firstJobId, farhiyaSeeker.SeekerID);
        }
    }
}
