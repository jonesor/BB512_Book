# Slide: "Testing female choice: widowbirds" (Title, Bullets & Photo, layout = "takeaway")
# Empirical: Andersson (1982) Nature 299: 818-820; values as tabulated in Neal (chapter "Sexual
# selection and mating systems"), n = 9 males per group. SDs are large and are omitted here.
# IMPORTANT: the two measures differ. "Before" = active nests already on the territory before
# tail manipulation; "after" = NEW active nests started after manipulation (Andersson's Fig. 1
# legend: "mean number of new nests"). Do not subtract one from the other (Neal's "Difference"
# row does, which wrongly implies that three groups lost nests).
source("R/theme_bb512.R")
library(ggplot2)
grp <- c("Shortened", "Cut, reglued", "Marked only", "Elongated")
d <- data.frame(
  group = factor(rep(grp, 2), levels = rev(grp)),
  panel = factor(rep(c("Before: active nests", "After: new nests"), each = 4),
                 levels = c("Before: active nests", "After: new nests")),
  nests = c(1.33, 1.56, 1.44, 1.67, 0.44, 0.89, 0.44, 1.89))
d$hl <- d$group == "Elongated" & d$panel == "After: new nests"
p <- ggplot(d, aes(nests, group, fill = hl)) +
  geom_col(width = 0.7) +
  geom_text(aes(label = sprintf("%.1f", nests)), hjust = -0.2, size = 5, colour = bb512$ink) +
  facet_wrap(~ panel, nrow = 1) +
  scale_fill_manual(values = c(`FALSE` = bb512$sage, `TRUE` = bb512$gold), guide = "none") +
  scale_x_continuous("Nests per male (mean of 9 males)", limits = c(0, 2.4),
                     breaks = c(0, 1, 2), expand = c(0, 0)) +
  ylab(NULL) + theme_bb512() +
  theme(panel.grid.major.y = element_blank(),
        panel.grid.major.x = element_line(colour = bb512$grid, linewidth = 0.5),
        axis.text.y = element_text(size = 16, colour = bb512$ink),
        panel.spacing = unit(1.5, "lines"))
save_bb512(p, "05_widowbird", layout = "takeaway")
