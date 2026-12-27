resource "dns_a_record_set" "test" {
  zone      = "vandenborn.local."
  name      = "tf-dns-test"
  addresses = ["192.0.2.10"]
  ttl       = 300
}