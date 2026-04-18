resource "aws_ssm_patch_group" "group" {
  baseline_id = aws_ssm_patch_baseline.linux.id
  patch_group = "nursing-servers"
}

resource "aws_ssm_association" "patching" {
  name = "AWS-RunPatchBaseline"

  targets {
    key    = "tag:PatchGroup"
    values = ["nursing-servers"]
  }

  schedule_expression = "cron(0 3 ? * SUN *)"
}