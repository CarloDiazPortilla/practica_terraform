resource "local_file" "products" {
  content = "Products list for the next month"
  filename = "products.txt"
}