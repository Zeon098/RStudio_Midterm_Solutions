# ===============================
# Question 3 - Visualization using mtcars dataset
# ===============================

# --- Step 1: Load required libraries ---
install.packages("ggplot2")
library(ggplot2)

# --- Step 2: Load mtcars dataset ---
data("mtcars")

# --- i. Scatter Plot (hp vs mpg) with trend line ---
ggplot(mtcars, aes(x = hp, y = mpg)) +
  geom_point(color = "blue", size = 3) +
  geom_smooth(method = "lm", se = TRUE, color = "red") +
  labs(title = "Relationship between Horsepower and MPG",
       x = "Horsepower (hp)",
       y = "Miles per Gallon (mpg)")

# --- ii. Box Plot (mpg vs cyl) ---
ggplot(mtcars, aes(x = factor(cyl), y = mpg, fill = factor(cyl))) +
  geom_boxplot() +
  labs(title = "MPG Distribution by Number of Cylinders",
       x = "Number of Cylinders",
       y = "Miles per Gallon (mpg)") +
  theme_minimal()

# --- iii. Histogram (Car Weight Distribution) ---
ggplot(mtcars, aes(x = wt)) +
  geom_histogram(binwidth = 0.3, fill = "steelblue", color = "black") +
  labs(title = "Distribution of Car Weights",
       x = "Weight (1000 lbs)",
       y = "Frequency") +
  theme_minimal()