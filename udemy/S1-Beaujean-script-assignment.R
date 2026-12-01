#############################################
#####    Structural Equation Modeling   #####
#####      with the lavaan package      #####
#####     Post-Session #1 Homework      #####
#############################################

##### EXERCISES from the Beaujean Script

# 1) Simulate a dataset with two variables and
# a sample size of 100. Have the first variable,
# 'T', follow a normal distribution with a mean
# of 50, and standard deviation of 10. Have the
# second variable, 'Z', follow a normal distribution
# with a mean of 0 and standard deviation of 1.

T.n <-rnorm(100, mean=50,sd=10)
mean(T.n)

Z.n <-rnorm(100,mean=0,sd=1)
mean(Z.n)

demo1 <- data.frame(
  T = T.n
)

demo2 <- data.frame(
  Z = Z.n
)

# Combine the two variables using the cbind() and
# data.frame() functions. Name this dataset 'prac1.data'.

prac1.data <- cbind(demo1, demo2) #1 data.frame

# 2) Using this 'prac1.data' data frame calculate the
# Pearson correlation between T and Z.

cor(prac1.data$T, prac1.data$Z, method = "pearson") #2

# 3) Load the 'galton' dataset from the psych package.
# You must install (or download) the psych package
# from CRAN before you can access the data in the
# package.

install.packages("psych")
library(psych)

install.packages("psychTools")
library(psychTools)

data(galton, package = "psychTools")

model <- lm("parent ~ child", galton)
summary(model)

# Regress the 'child' variable onto the 'parent'
# variable using the lm() function.
