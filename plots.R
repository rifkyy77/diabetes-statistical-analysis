# =========================================================
# VISUALISASI DATASET DIABETES (9 Grafik Variasi)
# =========================================================

library(ggplot2)
library(dplyr)

# Load data
data <- read.csv("diabetes.csv")

# Convert Outcome ke kategori
data$Outcome <- factor(data$Outcome, levels=c(0,1), labels=c("No Diabetes","Diabetes"))


# ==============================
# 1. Histogram - Glucose
# ==============================
ggplot(data, aes(Glucose)) +
  geom_histogram(binwidth=5, fill="steelblue", color="white") +
  labs(title="Histogram of Glucose", x="Glucose Level", y="Frequency") +
  theme_minimal()


# ==============================
# 2. Histogram - BMI
# ==============================
ggplot(data, aes(BMI)) +
  geom_histogram(binwidth=2, fill="steelblue", color="white") +
  labs(title="Histogram of BMI", x="BMI", y="Frequency") +
  theme_minimal()


# ==============================
# 3. Histogram - Age
# ==============================
ggplot(data, aes(Age)) +
  geom_histogram(binwidth=3, fill="steelblue", color="white") +
  labs(title="Histogram of Age", x="Age", y="Frequency") +
  theme_minimal()


# ==============================
# 4. Boxplot - Glucose by Outcome
# ==============================
ggplot(data, aes(x=Outcome, y=Glucose, fill=Outcome)) +
  geom_boxplot() +
  labs(title="Glucose Levels by Diabetes Outcome", x="Outcome", y="Glucose Level") +
  theme_minimal()


# ==============================
# 5. Boxplot - BMI by Outcome
# ==============================
ggplot(data, aes(x=Outcome, y=BMI, fill=Outcome)) +
  geom_boxplot() +
  labs(title="BMI Comparison by Outcome", x="Outcome", y="BMI") +
  theme_minimal()


# ==============================
# 6. Scatterplot - Glucose vs BMI
# ==============================
ggplot(data, aes(x=Glucose, y=BMI, color=Outcome)) +
  geom_point() +
  labs(title="Scatter Plot: Glucose vs BMI", x="Glucose", y="BMI") +
  theme_minimal()


# ==============================
# 7. Scatterplot - Age vs Blood Pressure
# ==============================
ggplot(data, aes(x=Age, y=BloodPressure, color=Outcome)) +
  geom_point() +
  labs(title="Scatter Plot: Age vs Blood Pressure", x="Age", y="Blood Pressure") +
  theme_minimal()


# ==============================
# 8. Bar Plot - Outcome
# ==============================
ggplot(data, aes(Outcome)) +
  geom_bar(fill="orange") +
  labs(title="Bar Chart of Diabetes Outcome", x="Outcome", y="Count") +
  theme_minimal()


# ==============================
# 9. Regression Plot (Age → Blood Pressure)
# ==============================
ggplot(data, aes(x=Age, y=BloodPressure)) +
  geom_point(alpha=.5) +
  geom_smooth(method="lm", color="red") +
  labs(title="Regression: Age vs Blood Pressure", x="Age", y="Blood Pressure") +
  theme_minimal()
