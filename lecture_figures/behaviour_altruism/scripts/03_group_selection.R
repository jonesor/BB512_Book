# Naive group selection for an altruism allele: schematic as two short time sequences.
# A (altruism cannot invade): helping is costly, so a new altruist is less fit and is lost.
# B (altruism cannot persist): a group of altruists grows faster and founds new groups, a selfish
# migrant arrives, and selfish types (no cost) out-breed the altruists and take over.
# Clay circles = altruists; sage triangles = selfish (shape as well as colour, for colour-blind
# readers). Drawn on one canvas in inches so arrows, headers and legend sit between panels.
# Random dot positions, seed 17. Not data.
source("R/theme_bb512.R")
library(ggplot2)
fam <- "Avenir Next"
set.seed(17)

W <- 11.733; H <- 4.25          # "fullbox" figure container
R <- 0.62                       # radius of a standard group
yc <- 2.45                      # centre line of the groups
pt_size <- 2.1

dots_in <- function(cx, cy, r, n, type, min_d = 0.085) {
  pts <- data.frame(x = numeric(0), y = numeric(0))
  tries <- 0
  while (nrow(pts) < n && tries < 5000) {
    tries <- tries + 1
    a <- runif(1, 0, 2 * pi); rr <- (r - 0.07) * sqrt(runif(1))
    x <- cx + rr * cos(a); y <- cy + rr * sin(a)
    if (nrow(pts) == 0 || min(sqrt((pts$x - x)^2 + (pts$y - y)^2)) > min_d)
      pts <- rbind(pts, data.frame(x, y))
  }
  pts$type <- rep(type, length.out = nrow(pts))
  pts
}
circ <- function(cx, cy, r) {
  t <- seq(0, 2 * pi, length.out = 100)
  data.frame(x = cx + r * cos(t), y = cy + r * sin(t), id = paste(cx, cy, r))
}
arrow_seg <- function(x, y, xend, yend, lw = 0.6) {
  annotate("segment", x = x, y = y, xend = xend, yend = yend, colour = bb512$ink,
           linewidth = lw, arrow = arrow(length = unit(0.07, "in"), type = "closed"))
}

# Panel centres
xa <- c(0.90, 2.95)                 # block A
xb <- c(5.35, 7.75, 10.15)          # block B
divider <- 3.95

groups <- list(); dots <- list()
add <- function(g, d) { groups[[length(groups) + 1]] <<- g; dots[[length(dots) + 1]] <<- d }

# A1: one new altruist in a large group
d <- dots_in(xa[1], yc, R, 22, "self"); d$type[1] <- "alt"; add(circ(xa[1], yc, R), d)
# A2: the altruist has gone
add(circ(xa[2], yc, R), dots_in(xa[2], yc, R, 22, "self"))
# B1: an altruist group grows faster and founds new groups (labelled)
add(circ(xb[1] - 0.30, yc, 0.52), dots_in(xb[1] - 0.30, yc, 0.52, 15, "alt"))
add(circ(xb[1] + 0.58, yc + 0.45, 0.21), dots_in(xb[1] + 0.58, yc + 0.45, 0.21, 2, "alt"))
add(circ(xb[1] + 0.58, yc - 0.45, 0.21), dots_in(xb[1] + 0.58, yc - 0.45, 0.21, 2, "alt"))
# B2: one selfish migrant arrives in an altruist group
add(circ(xb[2], yc, R), dots_in(xb[2], yc, R, 20, "alt"))
# B3: selfish types out-breed altruists and take over
d <- dots_in(xb[3], yc, R, 22, "self"); d$type[sample(nrow(d), 4)] <- "alt"
add(circ(xb[3], yc, R), d)

groups <- do.call(rbind, groups)
dots <- do.call(rbind, dots)
dots$type <- factor(dots$type, levels = c("alt", "self"))

captions <- data.frame(
  x = c(xa, xb),
  lab = c("An altruist arises.\nHelping is costly,\nso it is less fit",
          "It leaves fewer\noffspring, so selection\nremoves it",
          "A group of altruists grows\nfaster and founds new groups",
          "A selfish migrant\narrives",
          "Selfish types pay no\ncost, out-breed altruists\nand take over")
)

cols <- c(alt = bb512$clay, self = bb512$sage)
shp  <- c(alt = 16, self = 17)

p <- ggplot() +
  # block headers and divider
  annotate("text", x = mean(xa), y = 3.92, label = "A  Altruism can't invade", family = fam,
           fontface = "bold", size = 5.6, colour = bb512$forest) +
  annotate("text", x = mean(xb), y = 3.92, label = "B  Altruism can't persist", family = fam,
           fontface = "bold", size = 5.6, colour = bb512$forest) +
  annotate("segment", x = divider, xend = divider, y = 0.75, yend = 4.05,
           colour = bb512$grid, linewidth = 0.8) +
  # groups and individuals
  geom_polygon(data = groups, aes(x, y, group = id), fill = bb512$pale,
               colour = bb512$grey, linewidth = 0.5) +
  geom_point(data = dots, aes(x, y, colour = type, shape = type), size = pt_size) +
  scale_colour_manual(values = cols, guide = "none") +
  scale_shape_manual(values = shp, guide = "none") +
  # arrows between steps
  arrow_seg(xa[1] + R + 0.12, yc, xa[2] - R - 0.12, yc) +
  arrow_seg(xb[1] + 0.92, yc, xb[2] - R - 0.14, yc) +
  arrow_seg(xb[2] + R + 0.14, yc, xb[3] - R - 0.14, yc) +
  # founding arrows and label in B1
  arrow_seg(xb[1] + 0.12, yc + 0.24, xb[1] + 0.38, yc + 0.40, lw = 0.5) +
  arrow_seg(xb[1] + 0.12, yc - 0.24, xb[1] + 0.38, yc - 0.40, lw = 0.5) +
  annotate("text", x = xb[1] + 0.58, y = yc + 0.80, label = "new groups", family = fam,
           size = 3.6, colour = bb512$grey) +
  # incoming migrant in B2
  annotate("point", x = xb[2] - 0.62, y = yc + 0.78, colour = bb512$sage, shape = 17,
           size = pt_size + 0.4) +
  arrow_seg(xb[2] - 0.54, yc + 0.70, xb[2] - 0.40, yc + 0.52, lw = 0.5) +
  # captions
  geom_text(data = captions, aes(x, y = 1.62, label = lab), family = fam, size = 4.1,
            colour = bb512$ink, lineheight = 0.92, vjust = 1) +
  # time arrows
  arrow_seg(xa[1] - 0.55, 0.82, xa[2] + 0.55, 0.82, lw = 0.4) +
  arrow_seg(xb[1] - 0.85, 0.82, xb[3] + 0.85, 0.82, lw = 0.4) +
  annotate("text", x = c(mean(xa), mean(xb)), y = 0.68, label = "time", family = fam,
           size = 3.8, colour = bb512$grey, vjust = 1) +
  # legend, drawn by hand so it appears once
  annotate("point", x = c(W / 2 - 1.05, W / 2 + 0.25), y = 0.22, shape = c(16, 17),
           colour = c(bb512$clay, bb512$sage), size = 3.6) +
  annotate("text", x = c(W / 2 - 0.9, W / 2 + 0.4), y = 0.22, label = c("Altruist", "Selfish"),
           family = fam, size = 4.6, colour = bb512$ink, hjust = 0) +
  coord_equal(xlim = c(0, W), ylim = c(0, H), expand = FALSE) +
  theme_void() + theme(plot.background = element_rect(fill = bb512$bg, colour = NA))

save_bb512(p, "03_group_selection", layout = "fullbox")
