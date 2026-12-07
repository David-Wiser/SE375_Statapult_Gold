# SE375_Statapult_Gold
The Statapult Project for SE375 Gold Group was centered around determining the factors and their interactions between a catapult's hook, tension, and stop settings to reach a distance of 55 inches. 
\
\
#######################################################################################
# Table of Contents
1. #### Problem Definition
2. #### Project Goal
3. #### Design
4. #### Data Inspection
5. #### ANOVA
6. #### ANOVA Analysis
7. #### Regression
8. #### Regression Analysis
9. #### Assumptions Check
10. #### Conclusion and Recommendation
11. #### Acknowledgement of Assistance
\
\
#######################################################################################
# Problem Definition
For this project we are studying the effects of different factors on the Statapult. Our goal distance was 55 inches and the experimental design we chose was a full factorial because it is able to identify the interaction effects the best. The three factors we decided to observe were Stop, Tension, and Hook with the low and high values depicted in table 1.


##### Table 1. Factors and Low/High Settings

|            | Low  | High |
|:-----------|:-----:|:----:|
| **Stop**       | 1     | 2    |
| **Tension**    | 1     | 2    |
| **Hook**       | 1      | 5   |

*Table 1 above represents the factors and their associated low and high settings on the statapult.*

\
\
#######################################################################################
# Project Goal
The goal of the project was to identify the factor's values that launched the projectile to a distance of 55 inches.
\
\
#######################################################################################
# Design
Our proposed experimental design is a 2^3 full factorial experiment examining three adjustable factors: stop angle, tension pin position, and hook position. We selected these factors based on our initial statistical analysis. The initial ANOVA results showed that tension and stop had the largest main effect sum squares, with values of 43,513 and 27,378. Although projectile type was statistically significant, it had the lowest sum of squares (6,309). Therefore, our group decided to hold projectile type constant using the smooth projectile and introduce hook position as our third factor

The experiment will consist of eight treatment combinations with four replications, for a total of 32 observations. This design will allow us to independently estimate the main effects of stop angle, tension position, and hook position, as well as their interactions.

\
#####################################################################################
# Data Inspection
In this section, I want to present the boxplot visualization that I have in my output folder which is a result of the R script.
\
#### Figure 1
<img width="898" height="449" alt="Screenshot 2026-12-06 232032" src="https://github.com/user-attachments/assets/0eb95d7c-d205-4ba8-a2cc-1dd3ec4d4f08" />
#### Figure 2
<img width="874" height="454" alt="Screenshot 2026-12-06 232046" src="https://github.com/user-attachments/assets/8527375f-b11b-4b50-9b7b-51f2de25b2ef" />
#### Figure 3
<img width="887" height="453" alt="Screenshot 2026-12-06 232059" src="https://github.com/user-attachments/assets/6b0f4ddd-c44c-404e-9a8d-cc53ef0aadab" />

*Figure 1-3 depicts the shot distances by treatment combination. The average of each combination is represented by the line in the center of the box.

\
\
#####################################################################################
# ANOVA
The purpose of ANOVA is to identify whether or not the means of the three factors differ significantly.

| Factor             | Df | Sum Sq | Mean Sq | F value | Pr(>F)  | Significance |
|--------------------|----|--------|---------|---------|---------|--------------|
| stop               | 1  | 13903  | 13903   | 570.127 | < 2e-16 | ***          |
| tension            | 1  | 1876   | 1876    | 76.922  | 5.97e-09| ***          |
| hook               | 1  | 11063  | 11063   | 453.684 | < 2e-16 | ***          |
| stop:tension       | 1  | 9      | 9       | 0.370   | 0.5485  |              |
| stop:hook          | 1  | 872    | 872     | 35.740  | 3.59e-06| ***          |
| tension:hook       | 1  | 116    | 116     | 4.768   | 0.0390  | *            |
| stop:tension:hook  | 1  | 102    | 102     | 4.164   | 0.0524  | .            |
| Residuals          | 24 | 585    | 24      |         |         |              |

The P-values for everything with the sole exception of stop:tension interaction showed statistical significance.
\
\
#####################################################################################
# Regression
The purpose of regression analysis is to

\
\
#####################################################################################
# Assumption Check
The

\
\
#####################################################################################
# Conclusion
The

\
\
#####################################################################################
# Acknowledgement of Assistance
ChatGPT. OpenAI. Assistance to the author. CDT Wiser utilized ChatGPT to help him draft code for creating more indepth analysis on ANOVA along with creating all of the other analysis (linear regression and tables for example) that helped identify all things that had a significant effect on the projectile. This assistance provided us the ability to go beyond our basic level of understanding. We also used it to create a table using the data collected, seen in the data tab. (https://chatgpt.com/share/6b163ce3-63c0-83e8-a7f3-2fe0707e027b). West Point, NY, 06DEC2026
