resource "random_pet" "project_name" {
  length    = 2
  separator = "-"

}

output "project_name" {
  value = random_pet.project_name.id

}