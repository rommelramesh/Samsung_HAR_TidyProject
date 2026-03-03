# Code Book for Samsung Wearable Data Tidy Dataset

## Dataset
- File: `tidy_data.txt`
- Description: Tidy dataset containing the **average of each mean and standard deviation measurement** for each subject and activity.

## Variables

1. **subjectId**  
   - Description: Unique ID of each participant (1–30)
   - Type: integer

2. **activityLabel**  
   - Description: Activity performed by the subject
   - Values: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING
   - Type: factor / string

3. **Measurement variables** (example names):  
   - TimeBodyAccelerometerMeanX, TimeBodyAccelerometerMeanY, TimeBodyAccelerometerMeanZ  
   - TimeBodyAccelerometerStdX, TimeBodyAccelerometerStdY, TimeBodyAccelerometerStdZ  
   - FrequencyBodyGyroscopeMeanX, FrequencyBodyGyroscopeStdY  
   - …and so on for all mean and standard deviation variables

   **Description:** Each column represents the **average of a measurement** for a specific subject and activity.

## Transformations Applied
1. Merged training and test datasets into one dataset.
2. Extracted only columns with mean() or std() measurements.
3. Added descriptive activity names (`activityLabel`) instead of numbers.
4. Cleaned column names: expanded abbreviations, removed parentheses and dashes.
5. Created a tidy dataset with **average of each variable for each subject and activity**.