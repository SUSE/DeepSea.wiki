# Example Drive Group Files


2 Nodes with the same setup:

* 20 HDD
  * Vendor: Intel
  * Model: SSD-123-foo
  * Size: 4TB
* 2 SSD
  * Vendor: Micron
  * Model: MC-55-44-ZX
  * Size: 512GB

This is a common setup and can be described quite easily:


``` yaml
drive_group:
  target: '*'
  data_devices:
    model: SSD-123-foo
  shared_devices:
    model: MC-55-44-XZ
```

This is a simple and valid, but maybe not future-safe configuration. The user may add disks of different vendors in the future, which wouldn't be included with this configuration

We can improve it by reducing the filters on core properties of the drives:

``` yaml
drive_group:
  target: '*'
  data_devices:
    rotates: 1
  shared_devices:
    rotates: 0
```

Now, we enforce all rotating devices to be declared as 'data devices' and all non-rotating devices will be used as shared_devices (wal, db)

If you know that drives with more than 2TB will always be the slower data devices, you can also filter by size: 

``` yaml
drive_group:
  target: '*'
  data_devices:
    size: >2TB
  shared_devices:
    size: <2TB
```

Encrypting the 

