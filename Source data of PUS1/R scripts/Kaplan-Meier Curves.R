# ==========================================
# Source Data Visualization Code: Kaplan-Meier Curves
# ==========================================

# 1. 加载必要的R包
library(survival)
library(survminer)

# 2. 读取数据
# 示例：读取整理好的 TCGA BCR 数据
tcga_bcr <- read.csv('TCGA_PRAD.csv', header = TRUE)

# 3. 计算最佳截断值并分组
cutoff <- surv_cutpoint(
  tcga_bcr,
  time = "BCR.time",
  event = "BCR status",
  variables = c("PUS1"),
  minprop = 0.2,
  progressbar = TRUE
)

groups <- surv_categorize(cutoff)

# 4. 拟合生存曲线
fit <- survfit(Surv(BCR.time, BCR status) ~ PUS1, data = groups)

# 5. 自定义主题
custom_theme <- function() {
  theme_survminer() %+replace%
    theme(plot.title = element_text(hjust = 0.5, size = 15))
}

# 6. 绘制 KM 曲线
km_plot <- ggsurvplot(
  fit,
  data = groups,
  break.x.by = 24,
  break.y.by = 0.2,
  legend = c(0.8, 0.8),
  font.main = 19,
  font.legend = 18,
  font.x = 19,
  font.y = 19,
  font.tickslab = 17,
  ggtheme = custom_theme(),
  xlab = 'Time (months)',
  ylab = 'Biochemical Recurrence',
  pval = TRUE,
  pval.coord = c(0, 0.1),
  pval.size = 8,
  pval.method = TRUE,
  pval.method.coord = c(0, 0.2),
  palette = c('#e96d5b', '#6ec7dd'),
  risk.table = TRUE,
  legend.labs = c("High", "Low"), 
  legend.title = "PUS1"
)

# 7. 显示图形
print(km_plot)
