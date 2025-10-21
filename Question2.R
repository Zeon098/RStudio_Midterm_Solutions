# ===============================
# Question 2 - Data Science Mid Exam
# ===============================

# --- Step 1: Load necessary libraries ---
# (Base R is sufficient for this question; no extra packages needed)
# But if you want enhanced output:
install.packages("dplyr")
library(dplyr)

# --- Step 2: Create Dataset ---
emp_data <- data.frame(
  Emp_ID = c("E1","E2","E3","E4","E5","E6","E7","E8"),
  Name = c("X","Y","Z","X","Y","Z","X","Y"),
  Age = c(34,29,40,30,35,27,41,30),
  Dept = c("HR","IT","Finance","Marketing","HR","IT","Finance","Marketing"),
  Salary = c(50000,60000,70000,80000,50000,65000,45000,60000),
  Gender = c("Male","Female","Male","Female","Male","Female","Male","Female"),
  Experience = c(5,3,10,4,2,7,9,6)
)

# --- i. Extract Salary column as a vector and calculate average ---
salary_vector <- emp_data$Salary
avg_salary <- mean(salary_vector)
cat("Average Salary =", avg_salary, "\n")

# --- ii. Vector for ages, find min and max age ---
age_vector <- emp_data$Age
cat("Minimum Age =", min(age_vector), "\n")
cat("Maximum Age =", max(age_vector), "\n")

# --- iii. Create a list for one employee ---
employee_list <- list(
  Name = "Z",
  Department = "Finance",
  Age = 40,
  Salary = 70000
)

# Display list elements
cat("Employee List Details:\n")
print(employee_list)

# --- iv. Explain advantage of lists ---
cat("\nExplanation:\n")
cat("Lists can hold multiple data types (e.g., numeric, character, logical) under one object,\n")
cat("while vectors can only contain one data type. Hence, lists are better for heterogeneous data.\n")

# --- v. Mean, Standard Deviation, and Correlation ---
mean_salary <- mean(emp_data$Salary)
sd_salary <- sd(emp_data$Salary)
cor_age_salary <- cor(emp_data$Age, emp_data$Salary)

cat("\nMean Salary:", mean_salary, "\n")
cat("Standard Deviation of Salary:", sd_salary, "\n")
cat("Correlation between Age and Salary:", cor_age_salary, "\n")