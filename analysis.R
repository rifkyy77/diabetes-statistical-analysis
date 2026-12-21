library(dplyr)
library(ggplot2)
library(moments)

data <- read.csv("diabetes.csv")
# Ubah Outcome menjadi kategori
data$Outcome <- factor(data$Outcome, levels = c(0,1), labels = c("No Diabetes","Diabetes"))

print("--- PREVIEW DATA ---")
str(data)


# 1. STATISTIK DESKRIPTIF
# ---------------------------------------------------------
print("--- 1. STATISTIK DESKRIPTIF ---")
summary(data)

# Statistik Lengkap (Mean, SD, Median, Variance, Range, Percentile, Skewness, Kurtosis)
desc <- data %>%
  summarise(
    Mean_Glucose = mean(Glucose),
    Median_Glucose = median(Glucose),
    SD_Glucose = sd(Glucose),
    Variance_Glucose = var(Glucose),
    Range_Glucose = max(Glucose) - min(Glucose),
    Percentile_25 = quantile(Glucose, 0.25),
    Percentile_75 = quantile(Glucose, 0.75),
    Skewness_Glucose = skewness(Glucose),
    Kurtosis_Glucose = kurtosis(Glucose)
  )
print(desc)

# Korelasi antar variabel numerik
print("--- MATRIKS KORELASI ---")
cor_matrix <- cor(data[, sapply(data, is.numeric)])
print(cor_matrix)


# 2. DATA GRAPH (GRAFIK)
# ---------------------------------------------------------
print("--- 2. MEMBUAT GRAFIK ---")

# Histogram BMI
p1 <- ggplot(data, aes(x = BMI)) +
  geom_histogram(binwidth = 2, fill = "steelblue", color = "white") +
  labs(title="Distribusi BMI", x="BMI", y="Frekuensi") + theme_minimal()
print(p1)

# Boxplot Glucose
p2 <- ggplot(data, aes(x = Outcome, y = Glucose, fill = Outcome)) +
  geom_boxplot() + labs(title="Glucose vs Diabetes Status", x="Outcome", y="Glucose") + theme_minimal()
print(p2)

# Scatterplot Glucose & BMI
p3 <- ggplot(data, aes(x = Glucose, y = BMI, color = Outcome)) +
  geom_point() + theme_minimal() + labs(title="Scatterplot Glucose vs BMI")
print(p3)


# 3. NORMALITY TEST
# ---------------------------------------------------------
print("--- 3. UJI NORMALITAS ---")
shapiro_result <- shapiro.test(data$Glucose)
print(shapiro_result)

qqnorm(data$Glucose, main="QQ Plot - Glucose")
qqline(data$Glucose, col="red")


# 4. UJI INFERENSI 1 POPULASI
# ---------------------------------------------------------
print("--- 4. UJI MEAN 1 POPULASI (t-test) ---")
t_test_1 <- t.test(data$Glucose, mu=100)
print(t_test_1)

# Confidence Interval eksplisit
print("Confidence Interval:")
print(t_test_1$conf.int)


# 5. UJI INFERENSI 2 POPULASI
# ---------------------------------------------------------
print("--- 5. PERBANDINGAN RATA-RATA DUA POPULASI ---")
t_test_2 <- t.test(BMI ~ Outcome, data=data)
print(t_test_2)


# 6. SIMPLE LINEAR REGRESSION
# ---------------------------------------------------------
print("--- 6. REGRESI LINEAR ---")
model <- lm(BloodPressure ~ Age, data=data)
print(summary(model))

# Plot Regresi
p4 <- ggplot(data, aes(x=Age, y=BloodPressure)) +
  geom_point(alpha=0.5) +
  geom_smooth(method="lm", color="red") +
  labs(title="Regresi Linear: Age vs Blood Pressure")
print(p4)

# Residual Analysis
par(mfrow=c(2,2))
plot(model)
par(mfrow=c(1,1))


# 7. CHI-SQUARE TEST
# ---------------------------------------------------------
print("--- 7. CHI-SQUARE TEST ---")

data$BMI_Category <- ifelse(data$BMI > 30, "Obese", "Not Obese")
tbl <- table(data$BMI_Category, data$Outcome)
print(tbl)

chi_result <- chisq.test(tbl)
print(chi_result)
