# 1. Check Cholesterol level (using if) 
# Write an If statement to check cholesterol level is greater than 240, 
# if true, it will prints “High Cholesterol”

cholesterol <- 230
if(cholesterol>240) {
  print("High cholesterol")
}

#-------------------------------------------------------

# 2. Blood Pressure Status (using if...else)
# Write an if…else statement to check if blood pressure is normal.
# If it’s less than 120, print: “Blood Pressure is normal”
# If false then print: “Blood Pressure is high”

Systolic_bp <- 130
if(Systolic_bp<120) {
  print("Blood pressure is normal")
} else {
  print("Blood pressure is high")
}

#-------------------------------------------------------

# 3. Automating Data Type Conversion with for loop

# Use patient_info.csv data and metadata.csv

patient_info <- read.csv(file.choose())
patient_info
str(patient_info)

# Create a copy of the dataset to work on.

cp_patient_info <- patient_info

# Identify all columns that should be converted to factor type.

str(cp_patient_info)

## gender, diagnosis and smoker are all chr

# Store their names in a variable (factor_cols).
factor_cols <- c("gender", "diagnosis", "smoker")

# Use a for loop to convert all the columns in factor_cols to factor type.
# Pass factor_cols to the loop as a vector.

for (col in factor_cols) {
  cp_patient_info[[col]] <- as.factor(cp_patient_info[[col]])
}

#-------------------------------------------------------------
# metadata.csv
  
metadata <- read.csv(file.choose())
view(metadata)
str(metadata)
  
# Create a copy of the dataset to work on.
  
cp_metadata <- metadata
cp_metadata

# Identify all columns that should be converted to factor type.

str(cp_metadata)
  
##  height and gender are chr
# Store their names in a variable (factor_cols).

factor_cols2 <- c("height","gender")

# Use a for loop to convert all the columns in factor_cols to factor type.
# Pass factor_cols to the loop as a vector.
  
  for (col in factor_cols2) {
    cp_metadata[[col]] <- as.factor(cp_metadata[[col]])
    }
#---------------------------------------------------------------
#4- Converting Factors to Numeric Codes

# Choose one or more factor columns (e.g., smoking_status).

binary_cols <- c("smoker")

# Convert "Yes" to 1 and "No" to 0 using a for loop.

for (col in binary_cols) {
  cp_patient_info[[col]] <- ifelse(cp_patient_info[[col]]=="Yes", 1,0)
}
#  Verification:
#    Compare the original and modified datasets to confirm changes.
str(cp_patient_info)
str(patient_info)

dir.create("script")


























