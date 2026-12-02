# resource "aws_ecr_repository" "frontend" {
#   name                 = var.frontend_image_name
#   image_tag_mutability = "MUTABLE"
#   force_delete         = true

#   image_scanning_configuration {
#     scan_on_push = true
#   }
# }

# resource "aws_ecr_lifecycle_policy" "app" {
#   repository = aws_ecr_repository.frontend.name

#   policy = jsonencode({
#     rules = [{
#       rulePriority = 1
#       description  = "Keep only the newest 10 images"
#       selection = {
#         tagStatus   = "any"
#         countType   = "imageCountMoreThan"
#         countNumber = 10
#       }
#       action = { type = "expire" }
#     }]
#   })
# }





# resource "aws_ecr_repository" "backend" {
#   name                 = var.backend_image_name
#   image_tag_mutability = "MUTABLE"
#   force_delete         = true

#   image_scanning_configuration {
#     scan_on_push = true
#   }
# }

# resource "aws_ecr_lifecycle_policy" "app" {
#   repository = aws_ecr_repository.backend.name

#   policy = jsonencode({
#     rules = [{
#       rulePriority = 1
#       description  = "Keep only the newest 10 images"
#       selection = {
#         tagStatus   = "any"
#         countType   = "imageCountMoreThan"
#         countNumber = 10
#       }
#       action = { type = "expire" }
#     }]
#   })
# }