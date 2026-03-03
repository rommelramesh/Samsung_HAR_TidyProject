############################################################
# run_analysis.R
# Course Project: Getting and Cleaning Data (Coursera)
# This script:
# 1) Merges training and test sets
# 2) Extracts mean and standard deviation measurements
# 3) Uses descriptive activity names
# 4) Labels the dataset with descriptive variable names
# 5) Creates a tidy dataset with the average of each variable
############################################################

# Load required packages
if (!require("dplyr")) install.packages("dplyr")
library(dplyr)

# Set working directory to the folder containing "UCI HAR Dataset"
# Example: setwd("C:/Users/YourName/Documents/UCI_HAR")
# setwd("YOUR_FOLDER_PATH_HERE")

# Check if folder exists
if(!file.exists("UCI HAR Dataset")) stop("Folder 'UCI HAR Dataset' not found. Make sure you unzipped the dataset.")

# Step 1: Load features and activity labels
features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")
colnames(activity_labels) <- c("activityId", "activityLabel")

# Step 2: Load training data
X_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

# Step 3: Load test data
X_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

# Step 4: Assign column names
colnames(X_train) <- features$V2
colnames(X_test) <- features$V2
colnames(y_train) <- "activityId"
colnames(y_test) <- "activityId"
colnames(subject_train) <- "subjectId"
colnames(subject_test) <- "subjectId"

# Step 5: Merge training and test datasets
X <- rbind(X_train, X_test)
Y <- rbind(y_train, y_test)
subjects <- rbind(subject_train, subject_test)
merged_data <- cbind(subjects, Y, X)

# Step 6: Extract only mean and standard deviation columns
mean_std_cols <- grepl("mean\\(\\)|std\\(\\)", features$V2)
data_mean_std <- merged_data[, c(TRUE, TRUE, mean_std_cols)]

# Step 7: Use descriptive activity names
data_mean_std <- merge(data_mean_std, activity_labels, by.x = "activityId", by.y = "activityId", all.x = TRUE)

# Step 8: Label the dataset with descriptive variable names
names(data_mean_std) <- gsub("^t", "Time", names(data_mean_std))
names(data_mean_std) <- gsub("^f", "Frequency", names(data_mean_std))
names(data_mean_std) <- gsub("Acc", "Accelerometer", names(data_mean_std))
names(data_mean_std) <- gsub("Gyro", "Gyroscope", names(data_mean_std))
names(data_mean_std) <- gsub("Mag", "Magnitude", names(data_mean_std))
names(data_mean_std) <- gsub("BodyBody", "Body", names(data_mean_std))
names(data_mean_std) <- gsub("\\()", "", names(data_mean_std))
names(data_mean_std) <- gsub("-", "", names(data_mean_std))

# Step 9: Create tidy dataset with averages per subject/activity
tidy_data <- data_mean_std %>%
  group_by(subjectId, activityLabel) %>%
  summarise_all(mean)

# Step 10: Save tidy dataset to file
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)

# Done! The file 'tidy_data.txt' contains the final tidy dataset.