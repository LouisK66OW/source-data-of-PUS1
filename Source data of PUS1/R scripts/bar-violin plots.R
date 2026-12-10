# ==========================================
# Source Data Visualization Code: Bar Plots
# ==========================================

# 1. 加载必要的R包
library(ggplot2)
library(ggsignif)

# 2. 读取数据
# 示例 1: TCGA 数据
tcga <- read.csv('TCGA_PRAD.csv', header = TRUE)

library(ggplot2)
library(ggsignif)

# 3. 绘制成图
p <- ggplot(tcga, aes(x = Group, y = PUS1, fill = Group)) +
  geom_violin(alpha = 0.8) +
  geom_boxplot(width = 0.25, fill = 'white', color = 'black') +
  scale_fill_manual(values = c("#719AAC", "#CC7C71")) +
  labs(y = "Log2(Expression of PUS1)", x = "Group") +
  theme_classic() +
  theme(
    axis.title = element_text(size = 15, color = "black"),
    axis.text = element_text(size = 15, color = "black"),
    axis.text.x = element_text(angle = 45, hjust = 1),
    panel.grid = element_blank(),
    legend.position = "top",
    legend.text = element_text(size = 18),
    legend.title = element_text(size = 18)
  ) +
  geom_signif(
    comparisons = list(c("Primary", "Normal")),
    test = "wilcox.test",
    step_increase = 0.2,
    map_signif_level = FALSE
  )

# 3. 显示
print(p)
