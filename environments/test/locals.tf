locals {
  vms = {
    ubuntu-test01 = {
      cores     = 2
      memory    = 4096
      disk_size = 40
      started   = true
    }

    ubuntu-test02 = {
      cores     = 2
      memory    = 2048
      disk_size = 40
      started   = true
    }
  }
}

moved {
  from = module.test_vm
  to   = module.vm["ubuntu-test01"]
}