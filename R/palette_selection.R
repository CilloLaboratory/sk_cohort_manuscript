# Shared figure palette, anchored to Figure 2 (slide 6 of the 2026-11-07 draft).
# Source this after ggplot2 has loaded. All output is produced by separate Rmd
# copies in this directory; the original figure scripts remain untouched.

figure2_ink <- "#25223A"
figure2_purple <- "#594A99"
figure2_lavender <- "#A99CC8"
figure2_teal <- "#247F91"
figure2_coral <- "#C95F67"
figure2_blue <- "#376DA5"
figure2_cream <- "#F5F2FA"

figure2_categories <- c(
  "#594A99", "#247F91", "#C95F67", "#A082B9", "#B58138",
  "#376DA5", "#A44980", "#59886A", "#735AA9", "#D1815C",
  "#3D8D9A", "#765C83", "#9C753A", "#587EA7", "#B65E83",
  "#6A8C6A", "#8F79B3", "#B16D54", "#448699", "#907399"
)
figure2_discrete <- function(n) rep(figure2_categories, length.out = n)
figure2_diverging <- grDevices::colorRampPalette(
  c("#376DA5", "#EAE8F2", "#C95F67")
)
figure2_sequential <- grDevices::colorRampPalette(
  c("#F8F7FB", "#C7BDDA", "#8975B6", "#4B3D8E")
)
figure2_primary_met <- c(primary = figure2_teal, met = figure2_purple)

options(
  ggplot2.discrete.colour = function(...) ggplot2::scale_colour_manual(
    values = figure2_discrete(100), ...
  ),
  ggplot2.discrete.fill = function(...) ggplot2::scale_fill_manual(
    values = figure2_discrete(100), ...
  )
)

ggplot2::theme_set(
  ggplot2::theme_bw(base_size = 17, base_family = "Helvetica") +
    ggplot2::theme(
      text = ggplot2::element_text(colour = figure2_ink),
      axis.text = ggplot2::element_text(colour = figure2_ink),
      panel.grid.minor = ggplot2::element_blank(),
      panel.grid.major = ggplot2::element_line(colour = "#ECEAF1", linewidth = 0.25),
      strip.background = ggplot2::element_rect(fill = figure2_cream, colour = "#C9C4D3"),
      legend.key = ggplot2::element_rect(fill = "white", colour = NA)
    )
)
