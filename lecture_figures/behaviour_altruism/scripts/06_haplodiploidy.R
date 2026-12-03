# Relatedness of a worker (female) to colony members in a haplodiploid insect (ants, bees, wasps).
# Males are haploid. Analytical: sister r = 1/4 + 1/(2k) for a queen mated with k equally
# successful males; daughter 0.5; brother 0.25 (Neal 2004 section 19.2.2; standard regression r).
source("R/theme_bb512.R")
library(ggplot2)
fam <- "Avenir Next"
# "Average sibling": a worker raising equal numbers of sisters and brothers (queen mated once).
# Multiple mating (sister r = 1/4 + 1/(2k), 0.30 for k = 10) is in the speaker notes, not the figure.
d <- data.frame(who = c("Own daughter", "Sister\n(queen mated once)", "Brother",
                        "Average sibling\n(\u00bd sisters, \u00bd brothers)"),
                r = c(0.5, 0.75, 0.25, (0.75 + 0.25) / 2),
                hl = c("ref", "hl", "ctx", "ctx"))
d$who <- factor(d$who, levels = rev(d$who))
p <- ggplot(d, aes(r, who, fill = hl)) +
  geom_col(width = 0.6) +
  geom_vline(xintercept = 0.5, linetype = "dashed", colour = bb512$grey, linewidth = 0.6) +
  annotate("label", x = 0.5, y = 4.75, label = "own offspring", family = fam, size = 4.6,
           colour = bb512$grey, fill = bb512$bg, label.size = 0, hjust = 0.5) +
  geom_label(aes(x = r + 0.015, label = sprintf("%.2f", r)), hjust = 0, family = fam, size = 5.3,
             colour = bb512$ink, fontface = "bold", fill = bb512$bg, label.size = 0,
             label.padding = unit(0.1, "lines")) +
  scale_fill_manual(values = c(ref = bb512$forest, hl = bb512$clay, ctx = bb512$sage), guide = "none") +
  scale_x_continuous(limits = c(0, 0.98), breaks = seq(0, 0.75, 0.25), expand = c(0, 0)) +
  scale_y_discrete(expand = expansion(add = c(0.6, 1.0))) +
  coord_cartesian(clip = "off") +
  labs(x = "Relatedness to a worker, r", y = NULL) +
  theme_bb512() +
  theme(panel.grid.major.y = element_blank(), panel.grid.major.x = element_line(colour = bb512$grid, linewidth = 0.5),
        axis.text.y = element_text(colour = bb512$ink, size = 15, lineheight = 0.9), axis.line.y = element_blank(),
        plot.margin = margin(14, 40, 12, 16, "pt"))
save_bb512(p, "06_haplodiploidy", layout = "half")
