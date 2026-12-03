# Coefficient of relatedness (r) as a sum over routes: two worked examples.
# A: you and your full sister, two routes of 2 links (via mother, via father): 2 x (1/2)^2 = 0.5.
# B: you and your first cousin, two routes of 4 links (via grandmother, via grandfather):
#    2 x (1/2)^4 = 0.125.
# Parents (and grandparents) are stacked so each route is its own arch and no lines cross.
# Each route is a coloured path; links shared by both routes are drawn as two parallel lines.
# Outbred, diploid family assumed. Neal (2004) Table 19.1. Schematic, not data.
source("R/theme_bb512.R")
library(ggplot2)
fam <- "Avenir Next"
# Uses \u00bd etc.: run in a UTF-8 locale (default on a Mac; elsewhere LC_ALL=C.UTF-8 Rscript ...)
W <- 11.733; H <- 3.95
c1 <- bb512$clay; c2 <- bb512$blue
lw <- 1.6; off <- 0.045

node <- function(id, x, y, lab, type = "rel") data.frame(id, x, y, lab, type)
nodes <- rbind(
  # A: sister. Parents stacked so each route is its own arch and no lines cross
  node("A_mum", 2.00, 3.05, "Mother"), node("A_dad", 2.00, 2.35, "Father"),
  node("A_you", 0.75, 1.40, "You", "you"), node("A_sis", 3.25, 1.40, "Sister", "target"),
  # B: cousin. Grandparents stacked in the same way
  node("B_gm", 8.25, 3.20, "Grandmother"), node("B_gf", 8.25, 2.55, "Grandfather"),
  node("B_mum", 6.40, 2.05, "Mother"), node("B_aunt", 10.10, 2.05, "Aunt"),
  node("B_you", 6.40, 1.30, "You", "you"), node("B_cous", 10.10, 1.30, "Cousin", "target")
)
xy <- function(id) unlist(nodes[nodes$id == id, c("x", "y")])

# segment between two nodes, shifted sideways by d (perpendicular offset)
seg <- function(a, b, col, d = 0) {
  p <- xy(a); q <- xy(b)
  v <- q - p; n <- c(-v[2], v[1]) / sqrt(sum(v^2))
  data.frame(x = p[1] + d * n[1], y = p[2] + d * n[2],
             xend = q[1] + d * n[1], yend = q[2] + d * n[2], col = col)
}
segs <- rbind(
  # A: each route has its own two links
  seg("A_you", "A_mum", c1), seg("A_mum", "A_sis", c1),
  seg("A_you", "A_dad", c2), seg("A_dad", "A_sis", c2),
  # B: shared links drawn twice, side by side
  seg("B_you", "B_mum", c1, off), seg("B_you", "B_mum", c2, -off),
  seg("B_mum", "B_gm", c1), seg("B_gm", "B_aunt", c1),
  seg("B_mum", "B_gf", c2), seg("B_gf", "B_aunt", c2),
  seg("B_aunt", "B_cous", c1, off), seg("B_aunt", "B_cous", c2, -off)
)

txt <- function(x, y, lab, col = bb512$ink, face = "plain", size = 4.6, hjust = 0.5)
  annotate("text", x = x, y = y, label = lab, colour = col, fontface = face, family = fam,
           size = size, hjust = hjust)
xa <- 2.0; xb <- 8.25

p <- ggplot() +
  geom_segment(data = segs, aes(x, y, xend = xend, yend = yend, colour = col),
               linewidth = lw, lineend = "round") +
  scale_colour_identity() +
  geom_label(data = nodes, aes(x, y, label = lab, fill = type), colour = "white", family = fam,
             size = 4.6, fontface = "bold", label.padding = unit(0.3, "lines"),
             label.r = unit(0.2, "lines"), label.size = 0) +
  scale_fill_manual(values = c(rel = bb512$grey, you = bb512$gold, target = bb512$forest),
                    guide = "none") +
  # headers
  txt(xa, 3.72, "You and your sister", bb512$forest, "bold", 5.4) +
  txt(xb, 3.72, "You and your cousin", bb512$forest, "bold", 5.4) +
  annotate("segment", x = 4.55, xend = 4.55, y = 0.1, yend = 3.85, colour = bb512$grid,
           linewidth = 0.8) +
  # route arithmetic
  txt(xa, 0.88, "Via mother: 2 links, (½)² = 0.25", c1, "bold") +
  txt(xa, 0.56, "Via father: 2 links, (½)² = 0.25", c2, "bold") +
  txt(xa, 0.18, "r = 0.25 + 0.25 = 0.5", bb512$ink, "bold", 5.2) +
  txt(xb, 0.88, "Via grandmother: 4 links, (½)⁴ = 0.0625", c1, "bold") +
  txt(xb, 0.56, "Via grandfather: 4 links, (½)⁴ = 0.0625", c2, "bold") +
  txt(xb, 0.18, "r = 0.0625 + 0.0625 = 0.125", bb512$ink, "bold", 5.2) +
  coord_equal(xlim = c(0, W), ylim = c(0, H), expand = FALSE) +
  theme_void() + theme(plot.background = element_rect(fill = bb512$bg, colour = NA))

save_bb512(p, "04_relatedness_pedigree", layout = "full")
