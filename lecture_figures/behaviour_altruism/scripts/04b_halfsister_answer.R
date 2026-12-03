# Answer to the check question: relatedness to your half-sister's daughter.
# One shared parent (mother), so only one route: You -> Mother -> Half-sister -> Her daughter,
# 3 links, r = (1/2)^3 = 0.125. The two fathers are different men, so there is no second route.
# Same style as 04_relatedness_pedigree.R. Outbred family assumed. Schematic, not data.
# Uses ½ etc.: run in a UTF-8 locale (default on a Mac; elsewhere LC_ALL=C.UTF-8 Rscript ...)
source("R/theme_bb512.R")
library(ggplot2)
fam <- "Avenir Next"
W <- 11.733; H <- 3.95
c1 <- bb512$clay

node <- function(id, x, y, lab, type = "rel") data.frame(id, x, y, lab, type)
nodes <- rbind(
  node("yourdad", 0.85, 3.05, "Your father", "out"),
  node("mum",     2.90, 3.05, "Mother"),
  node("herdad",  4.95, 3.05, "Her father", "out"),
  node("you",     1.85, 1.95, "You", "you"),
  node("hs",      3.95, 1.95, "Half-sister"),
  node("dau",     3.95, 0.85, "Her daughter", "target")
)
xy <- function(id) unlist(nodes[nodes$id == id, c("x", "y")])
seg <- function(a, b) { p <- xy(a); q <- xy(b)
  data.frame(x = p[1], y = p[2], xend = q[1], yend = q[2]) }

route <- rbind(seg("you", "mum"), seg("mum", "hs"), seg("hs", "dau"))
route$mx <- (route$x + route$xend) / 2
route$my <- (route$y + route$yend) / 2
route$n  <- 1:3
noroute <- rbind(seg("you", "yourdad"), seg("hs", "herdad"))

txt <- function(x, y, lab, col = bb512$ink, face = "plain", size = 5, hjust = 0)
  annotate("text", x = x, y = y, label = lab, colour = col, fontface = face, family = fam,
           size = size, hjust = hjust)

p <- ggplot() +
  geom_segment(data = noroute, aes(x, y, xend = xend, yend = yend), colour = bb512$grid,
               linewidth = 1.2, linetype = "22") +
  geom_segment(data = route, aes(x, y, xend = xend, yend = yend), colour = c1,
               linewidth = 1.6, lineend = "round") +
  geom_point(data = route, aes(mx, my), shape = 21, size = 8.5, fill = bb512$bg, colour = c1,
             stroke = 1.2) +
  geom_text(data = route, aes(mx, my, label = n), colour = c1, family = fam, fontface = "bold",
            size = 4.6) +
  geom_label(data = nodes, aes(x, y, label = lab, fill = type), colour = "white", family = fam,
             size = 4.6, fontface = "bold", label.padding = unit(0.3, "lines"),
             label.r = unit(0.2, "lines"), label.size = 0) +
  scale_fill_manual(values = c(rel = bb512$grey, out = "#B9BAB2", you = bb512$gold,
                               target = bb512$forest), guide = "none") +
  # explanation
  txt(6.4, 3.05, "One shared parent, so one route", bb512$forest, "bold", 5.6) +
  txt(6.4, 2.50, "You → Mother → Half-sister → Her daughter", c1, "bold") +
  txt(6.4, 2.05, "3 links:  r = (½)³ = 0.125", bb512$ink, "bold", 5.6) +
  txt(6.4, 1.45, "The fathers are different men (dashed):", bb512$grey) +
  txt(6.4, 1.10, "no second route, so nothing to add", bb512$grey) +
  txt(6.4, 0.55, "Common wrong answer, 0.25: treating her as a full sister", bb512$grey, "italic", 4.4) +
  coord_equal(xlim = c(0, W), ylim = c(0, H), expand = FALSE) +
  theme_void() + theme(plot.background = element_rect(fill = bb512$bg, colour = NA))

save_bb512(p, "04b_halfsister_answer", layout = "full")
