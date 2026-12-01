#############################################
#####    Structural Equation Modeling   #####
#####      with the lavaan package      #####
#####     Post-Session #1 Homework      #####
#############################################

# Carefully read the first 17 pages of the included
# Journal of Statistical Software article intitled
# "lavaan: An R Package for Structural Equation
# Modeling" by Yves Rosseel (May 2012, Volume 28, issue 2).

# As you read, execute the R scripts in that article.
# These R scrips are provided below to make your
# task less tedious. In addition, we have annotated
# most of these scripts in this file to help you
# understand "what is going on", even in the absence
# of the JStat paper.

# to install the lavaan package from cran:
install.packages("lavaan", dependencies=TRUE)
# to install the psych package from cran:
install.packages("psych", dependencies=TRUE)

# to load lavaan and psych packages into workspace:
library("lavaan")
library("psych")

### FROM JSTAT PAPER p. 8
### EXAMPLE: CFA

# Method 1: Using the cfa() function

data(HolzingerSwineford1939)
?HolzingerSwineford1939

# minimalist syntax is very short. We can enter
# the model syntax using the single quotes:
HS.model <- 'visual =~ x1 + x2 + x3 
             textual =~ x4 + x5 + x6
             speed =~ x7 + x8 + x9'

# We can now fit the model as follows:
fit <- cfa(HS.model, data = HolzingerSwineford1939)

# from the psych package
lavaan.diagram(fit, "My CFA: HS Model")

# once fitted, we can inspect parameter table
parTable(fit)

# Once the model has been fitted, the summary()
# function provides a nice summary of the fitted 
# model:

summary(fit, fit.measures = TRUE)

# To wrap up this first example, we summarize the 
# complete code that was needed to fit this three-factor 
# model:

# The syntax illustrates the typical workflow in the lavaan package:
  
# 1) Specify your model using the lavaan model syntax. 
#    In this example, only latent variable definitions have been used. 
#    In the following examples, other formula types will be used.

# 2) Fit the model. This requires a dataset containing the observed 
#    variables (or alternatively the sample covariance matrix and the 
#    number of observations). In this example, we have used the cfa() 
#    function. Other funcions in the lavaan package are sem() and 
#    growth() for fitting full structural equation models and growth 
#    curve models respectively. All three functions are so-called 
#    user-friendly functions, in the sense that they take care of 
#    many details automatically, so we can keep the model syntax 
#    simple and concise. If you wish to fit non-standard models or 
#    if you don't like the idea that things are done for you 
#    automatically, you can use the lower-level function lavaan() 
#    instead, where you have full control.

# 3) Extract information from the fitted model. This can be a long 
#    verbose summary, or it can be a single number only (say, the 
#    RMSEA value). In the spirit of R, you only get what you asked for. 
#    We try to not print out unnecessary information that you would 
#    ignore anyway.

# if one wishes to not fix the factor loadings of
# the first indicator, but instead to fix the variances
# of the latent variables, the model syntax is:
HS.model.bis <- 'visual =~ NA*x1 + x2 + x3
                 textual =~ NA*x4 + x5 + x6
                 speed =~ NA*x7 + x8 + x9
                 visual ~~ 1*visual
                 textual ~~ 1*textual
                 speed ~~ 1*speed'

# we add std.lv = TRUE argument to cfa() function call:
fit <- cfa(HS.model, data = HolzingerSwineford1939, std.lv = TRUE)

# draw model from the psych package
lavaan.diagram(fit, "HS Model Enhanced")

# Method 2: Using the lavaan() function

# Leads to lengthier model specifications:
HS.model.full <- '# latent variables
 visual =~ 1*x1 + x2 + x3
 textual =~ 1*x4 + x5 + x6
 speed =~ 1*x7 + x8 + x9
 # residual variances observed variables
 x1 ~~ x1
 x2 ~~ x2
 x3 ~~ x3
 x4 ~~ x4
 x5 ~~ x5
 x6 ~~ x6
 x7 ~~ x7
 x8 ~~ x8
 x9 ~~ x9
 # factor variances
 visual ~~ visual
 textual ~~ textual
 speed ~~ speed
 # factor covariances
 visual ~~ textual + speed
 textual ~~ speed'

fit <- lavaan(HS.model.full, 
              data = HolzingerSwineford1939)

# draw model from the psych package
lavaan.diagram(fit, "HS Model Full")


# Method 3: Using the lavaan() function
# with the auto.* arguments

# When using the lavaan() function, the user has 
# full control, but the model syntax may become
# long and contain many formulas that could easily 
# be added automatically. To compromise between a
# complete model specification using lavaan syntax 
# and the automatic addition of certain parameters, 
# the lavaan() function provides several optional arguments
# that can be used to add a particular set of parameters 
# to the model, or to fix a particular set of parameters.

# For example, in the model syntax below, the first factor
# loadings are explicitly fixed to one, and the covariances
# among the factors are added manually. It would be more
# convenient and concise, however, to omit the residual 
# variances and factor variances from the model syntax

# The following model syntax and call to lavaan() achieves this:

HS.model.mixed <- '# latent variables
  visual =~ 1*x1 + x2 + x3
  textual =~ 1*x4 + x5 + x6
  speed =~ 1*x7 + x8 + x9
  # factor covariances
  visual ~~ textual + speed
  textual ~~ speed'

fit <- lavaan(HS.model.mixed, 
              data = HolzingerSwineford1939, 
              auto.var = TRUE)

# draw model from the psych package
lavaan.diagram(fit, "HS Model Mixed")

# Examining the Results: summary() function (method)

# Perhaps the most useful method to view results from 
# a SEM fitted with lavaan is summary().

# The summary() method can be called without any extra 
# arguments, in which case only a short description of the model 
# fit is displayed, together with the parameter estimates. Some
# extra arguments of the summary() method are fit.measures, 
# standardized, and rsquare (see Table 4 in JStat paper).

HS.model <- 'visual =~ x1 + x2 + x3
  textual =~ x4 + x5 + x6
  speed =~ x7 + x8 + x9'

fit <- cfa(HS.model, data = HolzingerSwineford1939)
# extract the results with summary()
summary(fit, fit.measures = TRUE)

# The output consists of three sections. The first section 
# (the first 6 lines) contains the package version number,
# an indication whether the model has converged (and in 
# how many iterations), and the effective number of 
# observations used in the analysis. 

# Then the model Chi-Square test statistic , D.o.F.,
# and a p-value are printed. If fit.measures = TRUE, 
# a second section is printed containing the test 
# statistic of the baseline model (where all observed 
# variables are assumed to be uncorrelated) and several
# popular fit indices. If maximum likelihood estimation
# is used, this section will also contain information
# about the loglikelihood, the AIC, and the BIC.

# The third section provides an overview of the parameter
# estimates, including the type of standard errors used 
# and whether the observed or expected information matrix
# was used to compute standard errors. Then, for each model
# parameter, the estimate and the standard error are 
# displayed, and if appropriate, a z value based on the 
# Wald test and a corresponding two-sided p value are shown. 

# To ease the reading of the parameter estimates, they
# are grouped into three blocks: (1) factor loadings, 
# (2) factor covariances, and (3) (residual) variances
# of both observed variables and factors.

# Examining the Results: parameterEstimates() method

# Although the summary() method provides a nice 
# summary of the model results, it is useful mainly
# for display. An alternative is the parameterEstimates() 
# method, which returns the parameter estimates as a 
# data.frame, making the information easily accessible 
# for further processing. 

# By default, the parameterEstimates() method includes
# the estimates, standard errors, z value, p value, 
# and 95% confidence intervals for all the model parameters.

parameterEstimates(fit)

# The confidence level can be changed by setting the
# level argument. Setting ci = FALSE suppresses the
# confidence intervals. Another use of this function
# is to obtain several standardized versions of the
# estimates, by setting standardized = TRUE:

Est <- parameterEstimates(fit, ci = FALSE, 
                          standardized = TRUE)

subset(Est, op == "=~")

# Here, only the factor loadings are shown. 
# Relative to the prior output, three columns with
# standardized values were added. In the first column
# (std.lv), only the latent variables have been
# standardized; in the second column (std.all),
# both the latent and the observed variables have
# been standardized; in the third column (std.nox), 
# both the latent and the observed variables have
# been standardized, except for the exogenous observed
# variables. 

# The last of these options may be useful if the
# standardization of exogenous observed variables has
# little meaning (for example, binary covariates). 

# Since there are no exogenous covariates in this model
# the last two columns are identical in this output.

# Examining the Results: modificationIndices() method

# If the model fit is not very good, it may be 
# informative to inspect the modification indices 
# (MIs) and their corresponding expected parameter 
# changes (EPCs). In essence, modification indices
# provide a rough estimate of how the Chi-Square
# test statistic of a model would improve, if a 
# particular parameter were unconstrained. 

# The expected parameter change is the value this
# parameter would have if it were included as a 
# free parameter. The modificationIndices() method 
# (or the alias with the shorter name, modindices())
# will print out a long list of parameters as a
# data.frame. In the output below, we only show 
# those parameters for which the modification
# index is 10 or higher.

MI <- modificationIndices(fit)
subset(MI, mi > 10)

# The last three columns contain the standardized EPCs, 
# using the same standardization conventions as for
# ordinary parameter estimates.