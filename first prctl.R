install.packages("dplyr")
library(dplyr)
dplyr::


# creating sub folders to organize data
# data
# scripts
# results

#create folders
dir.create("data")
dir.create("scripts")
dir.create("results")


# ===================================================================
#               Patient Data Cleaning and Analysis
# ===================================================================
# Task: Load patient_info.csv, clean data, and creating cancer subset
# ===================================================================

# 1. Load the data
sab = read.csv(file.choose())

# 2. Check original structure
str(sab)
colnames(sab)
rownames(sab)


# 3. Convert data types and relevel factors
# Convert gender to factor with Male as reference
sab$gender <- factor(sab$gender, 
                              levels = c("Male", "Female"))

# Convert diagnosis to factor with Normal as reference
sab$diagnosis <- factor(sab$diagnosis,
                                 levels = c("Normal", "Cancer"))

# Convert smoker to factor with No as reference
sab$smoker <- factor(sab$smoker,
                              levels = c("No", "Yes"))

# BMI is already numeric - no conversion needed

# 4. Create BMI categories using ifelse (as done in class)
sab$bmi_category <- ifelse(
  sab$bmi < 18.5, "Underweight",
  ifelse(
    sab$bmi < 25, "Normal",
    ifelse(
      sab$bmi < 30, "Overweight",
      "Obese"
    )
  )
)
sab$bmi_category <- factor(sab$bmi_category,
                                    levels = c("Underweight", "Normal", "Overweight", "Obese"))

# 5. Create cancer-only subset
cancer_patient <- sab[sab$diagnosis == "Cancer", ]

# 6. Verify all conversions

str(sab)

str(cancer_patient)

# 7. Save outputs
# Save full cleaned data as CSV
write.csv(sab, "clean_sab.csv", row.names = FALSE)

# Save cancer subset as CSV
write.csv(cancer_patient, "clean_cancer_patients.csv", row.names = FALSE)

# 8. Save workspaces
# Save only cancer_patient object
save(cancer_patient, file = "results/cancer_patients.RData")

# Save full workspace (all objects)
save.image(file = "results/full_analysis_workspace.RData")

# 9. Demonstrate loading (optional - for verification)


# Load just cancer patients
load("results/cancer_patients.RData")

str(cancer_patient)

# Clear and load full workspace

load("results/full_analysis_workspace.RData")


