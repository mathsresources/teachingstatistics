model <- lm(dist ~ speed, data = cars)
plot(dist ~ speed, data = cars, main = "Base R Interval Plot")
abline(model, col = "black", lwd = 2)

# Calculate and add intervals
ci <- predict(model, interval = "confidence")
pi <- predict(model, interval = "prediction")
matlines(cars$speed, ci[, c("lwr", "upr")], col = "blue", lty = 2)
matlines(cars$speed, pi[, c("lwr", "upr")], col = "red", lty = 2)
