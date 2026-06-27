#############################################
# CloudWatch CPU Alarm
#############################################

resource "aws_cloudwatch_metric_alarm" "eks_high_cpu" {
  alarm_name          = "eks-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80

  alarm_description = "Alarm when EC2 CPU exceeds 80%"

  treat_missing_data = "missing"
}

#############################################
# CloudWatch Dashboard
#############################################

resource "aws_cloudwatch_dashboard" "eks_dashboard" {

  dashboard_name = "eks-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/EC2", "CPUUtilization"]
          ]
          period = 300
          stat   = "Average"
          region = var.region
          title  = "EC2 CPU Utilization"
        }
      }
    ]
  })
}
