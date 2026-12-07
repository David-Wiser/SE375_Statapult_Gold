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