# Install packages (only once)

install.packages("tidyverse")
install.packages("rlang", type = "binary")
install.packages("dplyr", dependencies = TRUE, type = "binary")
install.packages("cluster")
install.packages("factoextra", dependencies = TRUE, type = "binary")
install.packages("ggplot2", dependencies = TRUE, type = "binary")
install.packages("ggpubr", dependencies = TRUE, type = "binary")
install.packages("forecast")
install.packages("NbClust")

# Load libraries

library(tidyverse)
library(cluster)
library(factoextra)
library(ggplot2)
library(forecast)
library(dplyr)
library(NbClust)


data <- read.csv("Males.csv")

# View the dataset

head(data)

# Structure

str(data)

# Dimensions

dim(data)

# Summary statistics

summary(data)


# Count missing values

colSums(is.na(data))

# Percentage of missing values

missing_percent <- colMeans(is.na(data)) * 100

missing_percent


hist(data$wage,
     main = "Distribution of Wage",
     xlab = "Wage",
     col = "lightblue",
     border = "black")

# Density plot

plot(density(data$wage),
     main = "Density Distribution of Wage",
     xlab = "Wage")

##Relationship bw Education and Wages

ggplot(data, aes(x = school, y = wage)) +
  geom_point(alpha = 0.3) +
  geom_smooth(method = "lm", color = "red") +
  labs(
    title = "Relationship Between Education and Wage",
    x = "Years of Schooling",
    y = "Wage"
  ) +
  theme_minimal()


##Wage Distribution By Occupation 

ggplot(data, aes(x = occupation, y = wage)) +
  geom_boxplot(fill = "lightgreen") +
  coord_flip() +
  labs(
    title = "Wage Distribution Across Occupations",
    x = "Occupation",
    y = "Wage"
  ) +
  theme_minimal()


##Correlation and Correlation Plot
numeric_data <- data %>%
  select(year, school, exper, wage)

cor_matrix <- cor(numeric_data)

print(cor_matrix)

corrplot::corrplot(
  cor_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black"
)


####CLUSTERING ANALYSIS

# Function to calculate mode

get_mode <- function(x) {
  
  x <- na.omit(x)
  
  if(length(x) == 0) return(NA)
  
  names(sort(table(x), decreasing = TRUE))[1]
}
  
person_data <- data %>%
  
  group_by(nr) %>%
  
  summarise(
    
    avg_school = mean(school, na.rm = TRUE),
    
    avg_exper = mean(exper, na.rm = TRUE),
    
    avg_wage = mean(wage, na.rm = TRUE),
    
    sd_wage = sd(wage, na.rm = TRUE),
    
    union = get_mode(union),
    
    ethn = get_mode(ethn),
    
    maried = get_mode(maried),
    
    health = get_mode(health),
    
    industry = get_mode(industry),
    
    occupation = get_mode(occupation),
    
    residence = get_mode(residence),
    
    .groups = "drop"
    
  )

dim(person_data)

head(person_data)

summary(person_data)

##Mutate the Categorical Data

person_data <- person_data %>%
  
  mutate(
    
    across(
      
      c(union, ethn, maried, health,
        industry, occupation, residence),
      
      as.factor
      
    )
    
  )
##Gower Distance

gower_dist <- daisy(
  person_data %>% select(-nr),
  metric = "gower"
)

print(gower_dist)

# Examine cluster numbers from 2 to 8

silhouette_values <- numeric(7)

for(k in 2:8) {
  
  pam_fit <- pam(
    gower_dist,
    k = k,
    diss = TRUE
  )
  
  silhouette_values[k - 1] <-
    pam_fit$silinfo$avg.width
  
}

silhouette_results <- data.frame(
  
  Clusters = 2:8,
  
  Silhouette = silhouette_values
  
)

print(silhouette_results)

ggplot(silhouette_results,
       aes(x = Clusters, y = Silhouette)) +
  
  geom_line() +
  
  geom_point(size = 3) +
  
  labs(
    title = "Optimal Number of Clusters",
    x = "Number of Clusters",
    y = "Average Silhouette Width"
  ) +
  
  theme_minimal()


##PAM Analysis 

set.seed(123)

final_cluster <- pam(
  gower_dist,
  k = 3,
  diss = TRUE
)

print(final_cluster)


person_data$Cluster <- as.factor(
  final_cluster$clustering
)

head(person_data)


fviz_cluster(
  final_cluster,
  data = as.matrix(gower_dist),
  geom = "point",
  ellipse = FALSE,
  main = "PAM Clustering Using Gower Distance"
)





##MDS 

mds <- cmdscale(
  as.matrix(gower_dist),
  k = 2
)

mds_data <- data.frame(
  
  Dimension1 = mds[, 1],
  
  Dimension2 = mds[, 2],
  
  Cluster = person_data$Cluster
  
)

ggplot(mds_data,
       aes(x = Dimension1,
           y = Dimension2,
           color = Cluster)) +
  
  geom_point(size = 2, alpha = 0.7) +
  
  labs(
    title = "Cluster Visualization Using MDS",
    x = "Dimension 1",
    y = "Dimension 2"
  ) +
  
  theme_minimal()


cluster_summary <- person_data %>%
  
  group_by(Cluster) %>%
  
  summarise(
    
    Mean_Schooling = mean(avg_school),
    
    Mean_Experience = mean(avg_exper),
    
    Mean_Wage = mean(avg_wage),
    
    Mean_Wage_SD = mean(sd_wage),
    
    Number_of_Individuals = n()
    
  )

print(cluster_summary)


table(person_data$Cluster,
      person_data$occupation)

table(person_data$Cluster,
      person_data$union)

table(person_data$Cluster,
      person_data$industry)

table(person_data$Cluster,
      person_data$maried)


anova_result <- aov(
  avg_wage ~ Cluster,
  data = person_data
)

summary(anova_result)







