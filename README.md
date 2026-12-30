# Wage Analysis and Employee Segmentation Using R

## Project Overview

This project focuses on exploring wage patterns and identifying distinct groups of individuals based on their demographic, educational, occupational, and employment-related characteristics.

Using statistical analysis and unsupervised machine learning techniques in **R**, the project investigates the relationship between wages and individual characteristics, followed by clustering analysis to identify meaningful employee segments.

The primary objective is to understand how factors such as education, work experience, occupation, industry, union membership, marital status, and other characteristics contribute to differences in wage distributions and individual profiles.

The project combines exploratory data analysis, correlation analysis, mixed-data distance measurement, and cluster analysis to extract meaningful statistical insights from the dataset.

## Research Objectives

The major objectives of this project are:

- To explore the distribution and characteristics of wage data.
- To investigate the relationship between educational attainment and wages.
- To examine wage variations across different occupational categories.
- To study correlations among numerical variables.
- To identify homogeneous groups of individuals using clustering techniques.
- To analyse the characteristics and wage profiles of the identified clusters.
- To investigate whether the resulting clusters exhibit statistically significant differences in average wages.

## Dataset Description

The project uses a dataset containing individual-level information on male workers.

**Dataset dimensions:**
- Observations: 4,360
- Variables: 13
- Unique individuals: 545
- Time period: 1980–1987

### Variables

| Variable | Description |
|---|---|
| `nr` | Individual identification number |
| `year` | Year of observation |
| `school` | Years of schooling |
| `exper` | Work experience |
| `union` | Union membership status |
| `ethn` | Ethnic category |
| `maried` | Marital status |
| `health` | Health-related indicator |
| `wage` | Wage variable |
| `industry` | Industry classification |
| `occupation` | Occupational classification |
| `residence` | Residential region |
| `rownames` | Original row identifier |

*Note: The dataset contains repeated observations for individuals across multiple years.*

## 🛠️ Tools and Technologies

The project is implemented using:

- **R Programming Language**
- RStudio
- Tidyverse
- dplyr
- ggplot2
- cluster
- factoextra
- forecast
- NbClust

Additional visualization functionality is provided through the corrplot package.

## Methodology and Statistical Techniques

### 1. Data Exploration and Preprocessing

Initial exploration includes:
- Examining dataset structure and dimensions.
- Computing descriptive summary statistics.
- Identifying missing observations.
- Calculating missing-value percentages.
- Understanding numerical and categorical variables.

### 2. Exploratory Data Analysis (EDA)

Several visual techniques are employed to understand wage characteristics:

- Histogram of wage distribution.
- Kernel density estimation of wages.
- Scatter plot examining the relationship between schooling and wages.
- Linear regression trend visualization.
- Boxplots comparing wage distributions across occupational categories.

### 3. Correlation Analysis

Pearson correlation analysis is conducted among the numerical variables:

- Year
- Schooling
- Work experience
- Wage

A correlation matrix and correlation plot are used to investigate the direction and strength of relationships.

### 4. Individual-Level Data Aggregation

The original dataset contains repeated observations for individuals.

To construct an individual-level dataset, observations are aggregated using the individual identification variable (`nr`).

The following summary measures are calculated:

- Average schooling
- Average work experience
- Average wage
- Standard deviation of wages

For categorical variables, the modal category is obtained to represent each individual's most frequently observed characteristic.

### 5. Gower Distance Calculation

Since the aggregated dataset contains both numerical and categorical variables, Gower distance is employed to measure dissimilarities between individuals.

This approach allows different types of variables to be incorporated into a common distance framework.

### 6. Determining the Number of Clusters

The Partitioning Around Medoids (PAM) algorithm is evaluated for different cluster configurations, ranging from 2 to 8 clusters.

Average silhouette width is calculated to assess the quality of clustering and investigate a suitable number of clusters.

### 7. PAM Clustering

PAM clustering is subsequently performed using the Gower dissimilarity matrix.

The initial implementation considers three clusters.

The resulting cluster memberships are incorporated into the individual-level dataset for further analysis.

### 8. Multidimensional Scaling (MDS)

Classical Multidimensional Scaling is applied to the Gower distance matrix to obtain a two-dimensional representation of individuals.

The resulting visualization helps explore the separation and distribution of observations across the identified clusters.

### 9. Cluster Profiling and Interpretation

The identified clusters are compared using:

- Mean schooling
- Mean work experience
- Mean wage
- Average within-individual wage standard deviation
- Number of individuals in each cluster

Cross-tabulations are also constructed to investigate the distribution of occupational, industrial, union, and marital-status categories across clusters.

### 10. Analysis of Variance (ANOVA)

One-way ANOVA is performed to investigate whether average wages differ significantly across the identified clusters.

The model considers:

`Average Wage ~ Cluster`

This provides an initial inferential comparison of wage differences among the resulting groups.

## Expected Outcomes

The analysis aims to:

1. Identify distinct individual profiles based on employment and demographic characteristics.
2. Explore how educational attainment and work experience relate to wage patterns.
3. Understand the occupational and industrial composition of different clusters.
4. Examine variations in average wages across identified groups.
5. Demonstrate the application of mixed-data clustering techniques in labour-market analysis.

## Project Status

**Current Stage: Initial Data Exploration and Clustering Analysis**

The initial phase of the project has been completed, including data exploration, visualization, individual-level aggregation, Gower distance computation, PAM clustering, MDS visualization, and preliminary cluster comparisons.

Further development will focus on refining the clustering structure, validating the results, improving statistical interpretation, and extending the analysis through additional statistical and machine learning approaches.

## Repository Structure

```text
Wage-Analysis-and-Clustering/
│
├── Data/
│   └── Males.csv
│
├── R/
│   └── Males R script.R
│
├── Plots/
│   └── Exploratory and Clustering Visualizations
│
├── README.md
│
└── Results/
    └── Statistical Summaries and Cluster Profiles
```

## 👨‍💻 Programming Language

R

## 📚 Acknowledgement

This project is undertaken as a statistical data analysis exercise, combining exploratory statistics, multivariate analysis, and unsupervised learning techniques to investigate wage structures and individual-level heterogeneity.
