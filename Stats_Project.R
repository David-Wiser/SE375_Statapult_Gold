#---experimental design tutorial
#-November 2026

library(ggplot2)
set.seed(42)

#--set up randomized experiment

#factors and levels
stop <- c('high','low') # positions 1 (low) and 2 (high) on Statapult
tension <- c('high','low') # positions 1 (low) and 2 (high) on Statapult
hook_position <- c('high','low') # positions 1 (low) and 5 (high) on Statapult

#generate combinations
combinations <- expand.grid(stop, tension, hook_position)

#duplicate for 3 replicates
exp_df <- rbind(combinations, combinations, combinations, combinations)

#rename columns, randomize, add run column
colnames(exp_df) <- c('stop','tension','hook')
exp_df <- exp_df[sample(1:nrow(exp_df), size = nrow(exp_df), replace = FALSE),]
exp_df$run <- 1:nrow(exp_df)
write.csv(exp_df, 'observations.csv')
#--do experiment

#fill in obs as you go
### Only use ONE of these, they are from different classes ###
exp_df$obs <- c(61,94,60,57,33,45,27,69,128,128,67,117,49,26,69,74,61,65,58,52,96,39,104,18,39,106,76,54,55,65,37,122)
exp_df$obs <- c()
exp_df$obs <- c()

#--analyze
mod <- aov(obs ~ stop + tension, data = exp_df)
summary(mod)

mod <- aov(obs ~ stop + tension + stop*tension, data = exp_df)
summary(mod)

#build interaction plot
plot_df <- aggregate(obs ~ stop + tension, data = exp_df, FUN = mean)
ggplot(plot_df, aes(x = stop, y = obs)) + geom_point(aes(color = tension)) + 
  geom_line(aes(group = tension, color = tension)) + theme_minimal()



#Chat Generated Code


#--EXPANDED ANOVA ANALYSIS

# Make sure all three experimental variables are categorical
exp_df$stop <- as.factor(exp_df$stop)
exp_df$tension <- as.factor(exp_df$tension)
exp_df$hook <- as.factor(exp_df$hook)

# Full factorial ANOVA: main effects and all interactions
anova_full <- aov(obs ~ stop * tension * hook, data = exp_df)

# Display ANOVA results
summary(anova_full)

# Calculate effect sizes (partial eta squared)
anova_table <- anova(anova_full)

partial_eta <- anova_table$`Sum Sq` /
  (anova_table$`Sum Sq` + anova_table$`Sum Sq`[nrow(anova_table)])

effect_sizes <- data.frame(
  Factor = rownames(anova_table),
  Partial_Eta_Squared = partial_eta
)

print(effect_sizes)


#--ANOVA: INDIVIDUAL FACTOR SIGNIFICANCE

# Compare models to evaluate the contribution of each factor
model_no_stop <- aov(obs ~ tension * hook, data = exp_df)
model_no_tension <- aov(obs ~ stop * hook, data = exp_df)
model_no_hook <- aov(obs ~ stop * tension, data = exp_df)

# Compare each reduced model against the full model
anova(model_no_stop, anova_full)
anova(model_no_tension, anova_full)
anova(model_no_hook, anova_full)


#--ANOVA: INTERACTION EFFECTS

# Visualize interactions between all three factors
interaction.plot(exp_df$stop, exp_df$tension, exp_df$obs,
                 main = "Stop x Tension Interaction",
                 xlab = "Stop Position",
                 ylab = "Average Distance",
                 col = c("blue", "red"),
                 lwd = 2)

interaction.plot(exp_df$stop, exp_df$hook, exp_df$obs,
                 main = "Stop x Hook Interaction",
                 xlab = "Stop Position",
                 ylab = "Average Distance",
                 col = c("blue", "red"),
                 lwd = 2)

interaction.plot(exp_df$tension, exp_df$hook, exp_df$obs,
                 main = "Tension x Hook Interaction",
                 xlab = "Tension",
                 ylab = "Average Distance",
                 col = c("blue", "red"),
                 lwd = 2)



#--LINEAR REGRESSION ANALYSIS

# Convert experimental factors into coded numerical variables
exp_df$stop_code <- ifelse(exp_df$stop == "high", 1, -1)
exp_df$tension_code <- ifelse(exp_df$tension == "high", 1, -1)
exp_df$hook_code <- ifelse(exp_df$hook == "high", 1, -1)

# Build a full factorial regression model
reg_model <- lm(obs ~ stop_code * tension_code * hook_code,
                data = exp_df)

# Display regression results
summary(reg_model)

# Display regression coefficients
coef(reg_model)

# Confidence intervals for regression coefficients
confint(reg_model)

# Model fit statistics
cat("R-squared:", summary(reg_model)$r.squared, "\n")
cat("Adjusted R-squared:", summary(reg_model)$adj.r.squared, "\n")
cat("Residual Standard Error:", summary(reg_model)$sigma, "\n")
cat("RMSE:", sqrt(mean(residuals(reg_model)^2)), "\n")


#--REGRESSION EQUATION

# Print coefficients for the regression equation
print(coef(reg_model))

# Predict observations using the regression model
exp_df$predicted <- predict(reg_model)

# Calculate residuals
exp_df$residual <- exp_df$obs - exp_df$predicted

# Compare actual and predicted observations
comparison <- data.frame(
  Actual = exp_df$obs,
  Predicted = exp_df$predicted,
  Residual = exp_df$residual
)

print(comparison)


#--OBSERVED VS PREDICTED PLOT

ggplot(exp_df, aes(x = predicted, y = obs)) +
  geom_point(size = 3) +
  geom_abline(intercept = 0, slope = 1,
              color = "red", linetype = "dashed") +
  labs(title = "Observed vs Predicted Distance",
       x = "Predicted Distance",
       y = "Observed Distance") +
  theme_minimal()



#--REGRESSION DIAGNOSTICS

# Four standard diagnostic plots
par(mfrow = c(2, 2))
plot(reg_model)
par(mfrow = c(1, 1))


#--NORMALITY OF RESIDUALS

# Histogram of residuals
ggplot(data.frame(residuals = residuals(reg_model)),
       aes(x = residuals)) +
  geom_histogram(bins = 10, color = "black") +
  labs(title = "Distribution of Regression Residuals",
       x = "Residuals",
       y = "Frequency") +
  theme_minimal()

# Shapiro-Wilk normality test
shapiro.test(residuals(reg_model))


#--HOMOGENEITY OF VARIANCE

# Residuals versus predicted values
ggplot(exp_df, aes(x = predicted, y = residual)) +
  geom_point(size = 3) +
  geom_hline(yintercept = 0, color = "red",
             linetype = "dashed") +
  labs(title = "Residuals vs Predicted Distance",
       x = "Predicted Distance",
       y = "Residuals") +
  theme_minimal()


#--IDENTIFY POTENTIAL OUTLIERS

# Calculate standardized residuals
exp_df$standardized_residual <- rstandard(reg_model)

# Identify observations with large standardized residuals
subset(exp_df, abs(standardized_residual) > 2)

# Cook's distance to identify influential observations
cooks <- cooks.distance(reg_model)

plot(cooks, type = "h",
     main = "Cook's Distance",
     xlab = "Observation",
     ylab = "Cook's Distance")

# Print potentially influential observations
which(cooks > 4/nrow(exp_df))



#--MAIN EFFECT ANALYSIS

# Average distance for each factor level
aggregate(obs ~ stop, data = exp_df, mean)
aggregate(obs ~ tension, data = exp_df, mean)
aggregate(obs ~ hook, data = exp_df, mean)

# Visualize main effects
main_effects <- rbind(
  data.frame(Factor = "Stop",
             Level = names(tapply(exp_df$obs, exp_df$stop, mean)),
             Mean = as.numeric(tapply(exp_df$obs, exp_df$stop, mean))),
  data.frame(Factor = "Tension",
             Level = names(tapply(exp_df$obs, exp_df$tension, mean)),
             Mean = as.numeric(tapply(exp_df$obs, exp_df$tension, mean))),
  data.frame(Factor = "Hook",
             Level = names(tapply(exp_df$obs, exp_df$hook, mean)),
             Mean = as.numeric(tapply(exp_df$obs, exp_df$hook, mean)))
)

ggplot(main_effects, aes(x = Level, y = Mean, group = Factor)) +
  geom_point(size = 3) +
  geom_line() +
  facet_wrap(~Factor, scales = "free_x") +
  labs(title = "Main Effects Plot",
       x = "Factor Level",
       y = "Average Distance") +
  theme_minimal()


#--BEST EXPERIMENTAL COMBINATION

# Calculate average distance for all eight combinations
combination_means <- aggregate(
  obs ~ stop + tension + hook,
  data = exp_df,
  FUN = mean
)

combination_means <- combination_means[
  order(-combination_means$obs), ]

print(combination_means)
