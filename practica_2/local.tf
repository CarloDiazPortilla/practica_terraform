resource "local_file" "products" {
  count   = 5
  content = "Products list for the next month"
  filename = "products-${random_string.sufix[count.index].id}.txt"
}