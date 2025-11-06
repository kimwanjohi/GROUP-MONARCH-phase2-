 # 1. Install and load packages
 #install.packages("readr")     # For reading CSV files
 #install.packages("dplyr")     # For data manipulation

  # library(readr)
# library(dplyr)
 # 2. Set your working directory

 # (Change this path if your file is stored elsewhere)

# setwd("C:/Users/KIM/Desktop/rfiles")

 # 3. Load your dataset
# Auto-detects separator and prevents column mismatch errors
 # train <- read_delim("train.csv", delim = ";", show_col_types = FALSE)
 # Check first few rows

 # head(train)

# View column names
 # names(train)
 # 4. Check for missing values
 # colSums(is.na(train))
 # 5. Filter first 20 records
# train_20 <- head(train, 20)
 
 # View to confirm
 # print(train_20)
 # 6. Save filtered data as new CSV
 # write.csv(train_20, "train_20.csv", row.names = FALSE)
 # 7. Confirm that the file was created
 # file.exists("train_20.csv")
# 8.  Summary or frequency table
 # Replace 'admission_status' with your actual column name
# Example: table(train_20$admission_status)
# If you’re not sure of the column names, run:
 # names(train_20)
 # Example: simple summary
 # summary(train_20)
 # names(train_20)
 # 9.  Count records by category

 # Example if your data has "Admitted", "Pending", "Rejected"
 # table(train_20$admission_status)
 # 1. Create a dataset manually

 # students <- data.frame(
 #   Student_ID = 1:20,
#   Name = c("Alice", "Brian", "Cynthia", "David", "Emily",
#            "Frank", "Grace", "Henry", "Ivy", "James",
 #            "Kate", "Liam", "Mona", "Noah", "Olivia",
 #            "Paul", "Queen", "Ryan", "Sophia", "Tom"),
#   Course = c("IT", "CS", "Math", "IT", "CS",
 #              "Math", "IT", "CS", "Math", "IT",
 #            "CS", "Math", "IT", "CS", "Math",
# "IT", "CS", "Math", "IT", "CS"),
  #Admission_Status = c("Admitted", "Pending", "Rejected", "Admitted", "Pending",
  #                      "Admitted", "Rejected", "Admitted", "Pending", "Rejected",
  #                      "Admitted", "Admitted", "Pending", "Rejected", "Admitted",
#                        "Pending", "Rejected", "Admitted", "Pending", "Admitted")
 
# 2. View the dataset

# print(students)

# 3. Save to CSV file

# write.csv(students, "students_admission.csv", row.names = FALSE)
# 4. Confirm the file exists
 
# file.exists("students_admission.csv")

# 5. View summary and table counts
 
# summary(students)
# table(students$Admission_Status)
 
# 6.  Visualize counts
 
# library(ggplot2)
# ggplot(students, aes(x = Admission_Status)) +
#   geom_bar(fill = "steelblue") +
#   labs(title = "Admission Status Summary",
#        x = "Status", y = "Number of Students") +
#   theme_minimal()
# #6.2 Admission Status by Course
# ggplot(students, aes(x = Course, fill = Admission_Status)) +
#   geom_bar(position = "dodge") +
#   labs(title = "Admission Status by Course",
#        x = "Course", y = "Number of Students") +
#   theme_minimal()
 
# 6.3 Pie chart 
# status_counts <- table(students$Admission_Status)
# pie(status_counts,
#     main = "Admission Status Breakdown",
#     col = c("skyblue", "lightgreen", "tomato"))
 
# ggplot(students, aes(x = Course, fill = Admission_Status)) +
#   geom_bar(position = "dodge") +
#   labs(title = "Admission Status by Course",
#        x = "Course", y = "Number of Students") +
#   theme_minimal()
# #NEW DATASET

 # Load libraries
# library(readr)
# library(dplyr)
# library(ggplot2)
# Set your working directory if needed
# setwd("C:/Users/KIM/Desktop/rfiles")

# Load new dataset
# performance <- read_csv("student_enroll.csv")
 
# Check structure and first few rows
# head(performance)
# str(performance)
# names(performance)
# enrolment <- read_csv("student_enroll.csv")
# glimpse(enrolment)
# colSums(is.na(enrolment))
# colnames(enrolment) <- c("Field", "Y2007_08", "Y2008_09", "Y2009_10", 
#                          "Y2010_11", "Y2011_12", "Y2012_13")
# enrolment_long <- enrolment %>%
#   pivot_longer(cols = starts_with("Y"),
#                names_to = "Year",
#                values_to = "Students")
# 
# # 7. Clean up Year format (remove 'Y')
# enrolment_long$Year <- gsub("Y", "", enrolment_long$Year)
# 
# # 8. View the cleaned dataset
# print(enrolment_long)
# 
# # 9. Summary statistics
# summary(enrolment_long)
# # Install tidyr if not yet installed
# install.packages("tidyr")
# 
# # Load the package
# library(tidyr)
# ggplot(enrolment_long, aes(x = Year, y = Students, color = Field, group = Field)) +
#   geom_line(size = 1.2) +
#   geom_point(size = 3) +
#   labs(title = "Student Enrolment Trends (2007/08 - 2012/13)",
#        x = "Academic Year", y = "Number of Students") +
#   theme_minimal()

# ggplot(enrolment_long, aes(x = Year, y = Students, fill = Field)) +
#   geom_bar(stat = "identity", position = "dodge") +
#   labs(title = "Comparison of Enrolment by Field and Year",
#        x = "Academic Year", y = "Number of Students") +
#   theme_minimal()