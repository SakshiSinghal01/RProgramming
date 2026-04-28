# 1. GENERATOR SECTION

set.seed(123)
random_nums <- sample(1:100, 50, replace = TRUE)
print("Generated Numbers:")
print(random_nums)

# 2. ANALYZER SECTION

classification <- ifelse(random_nums %% 2 == 0, "Even", "Odd")

# Create a data frame for easier analysis
data_frame <- data.frame(Number = random_nums, Type = classification)
print("Data Analysis Table (First 10):")
print(head(data_frame, 10))

# Summary Statistics
even_nums <- random_nums[random_nums %% 2 == 0]
odd_nums <- random_nums[random_nums %% 2 != 0]

# Results
cat("\n--- Summary Report ---\n")
cat("Total Numbers:", length(random_nums), "\n")
cat("Total Even:", length(even_nums), "| Average:", mean(even_nums), "\n")
cat("Total Odd:", length(odd_nums), "| Average:", mean(odd_nums), "\n")

# Visualization 
barplot(table(classification), col=c("skyblue", "salmon"), 
        main="Even vs Odd Distribution", ylab="Frequency")
