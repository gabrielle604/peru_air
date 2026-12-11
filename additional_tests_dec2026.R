max_possible <- 100
band_lo      <- 95

x <- spatial_data_proj$ace_n
x <- x[!is.na(x)]

n       <- length(x)
med     <- median(x)
iqr     <- quantile(x, c(0.25, 0.75))
rng     <- range(x)
n_max   <- sum(x == max_possible)
n_band  <- sum(x >= band_lo & x <= max_possible)

pct <- function(k) sprintf("%d (%.1f%%)", k, 100 * k / n)

ggplot(data.frame(x = x), aes(x = x)) +
  # IQR shading
  annotate("rect", xmin = iqr[1], xmax = iqr[2], ymin = -Inf, ymax = Inf,
           fill = "grey80", alpha = 0.5) +
  # descriptive near-maximum band
  annotate("rect", xmin = band_lo - 0.5, xmax = max_possible + 0.5,
           ymin = -Inf, ymax = Inf, fill = "orange", alpha = 0.2) +
  geom_histogram(binwidth = 1, center = 0, color = "white") +
  geom_vline(xintercept = med, linetype = "dashed", linewidth = 0.8) +
  annotate("text", x = med, y = Inf, label = paste0("Median = ", med),
           vjust = 1.5, hjust = 1.1, size = 3.5) +
  annotate("text", x = max_possible + 0.5, y = Inf, hjust = 1, vjust = 3.5, size = 3.5,
           label = paste0("Score = ", max_possible, ": ", pct(n_max), "\n",
                          "Score ", band_lo, "-", max_possible, ": ", pct(n_band))) +
  labs(
    x = "ACE score (ace_n)",
    y = "Count",
    title = "Distribution of ace_n",
    subtitle = sprintf(
      "n = %d | Median = %.1f | IQR = %.1f to %.1f | Observed range = %.1f to %.1f",
      n, med, iqr[1], iqr[2], rng[1], rng[2]),
    caption = paste0("Grey = IQR. Orange = ", band_lo, "-", max_possible,
                     ", a descriptive near-maximum band (not a clinical cutoff).")
  ) +
  theme_minimal()