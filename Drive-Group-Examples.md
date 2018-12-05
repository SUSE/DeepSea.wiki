# Example Drive Group Files


2 Nodes with the same setup:

* 20 HDDs
  * Vendor: Intel
  * Model: SSD-123-foo
  * Size: 4TB
* 2 SSDs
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

Forcing encryption on your OSDs is as simple as appending 'encrypted: True' to the layout(? need to agree on a terminology, probably layout is bad).

``` yaml
drive_group:
  target: '*'
  data_devices:
    size: >2TB
  shared_devices:
    size: <2TB
  encryption: True
```


This was a rather simple setup. Following this approach you can also describe more sophisticated setups.


* 20 HDDs
  * Vendor: Intel
  * Model: SSD-123-foo
  * Size: 4TB
* 12 SSDs
  * Vendor: Micron
  * Model: MC-55-44-ZX
  * Size: 512GB
* 2 NVMEs
  * Vendor: Samsung
  * Model: NVME-QQQQ-987
  * Size: 256GB

Here we have two distinct setups;

20 HDDs should share 2 SSDs;
10 SSDs should share 2 NVMes;

This can be described with two layouts.

``` yaml
drive_group:
  target: '*'
  data_devices:
    rotates: 0
  shared_devices:
    model: MC-55-44-XZ
  ratio: 5 # <- how was this called again in ceph-volume speech?
```

Settings `ratio: 5` will ensure that only two SSDs will be used ( 10 left )

followed by

``` yaml
drive_group:
  target: '*'
  data_devices:
    model: MC-55-44-XZ
  shared_devices:
    vendor: samsung
    size: 256GB
  ratio: 5 # <- how was this called again in ceph-volume speech?
```


The examples above assumed that all nodes have the same drives. That's however not always the case.
Example:

Node1-5:

* 20 HDDs
  * Vendor: Intel
  * Model: SSD-123-foo
  * Size: 4TB
* 2 SSDs
  * Vendor: Micron
  * Model: MC-55-44-ZX
  * Size: 512GB

Node6-10:

* 5 NVMEs
  * Vendor: Intel
  * Model: SSD-123-foo
  * Size: 4TB
* 20 SSDs
  * Vendor: Micron
  * Model: MC-55-44-ZX
  * Size: 512GB

You can use the 'target' key in the layout to _target_ certain nodes. Salt target notation helps to keep things easy.


``` yaml
drive_group:
  target: 'node[1-5]'
  data_devices:
    rotates: 1
  shared_devices:
    rotates: 0
```

followed by:

``` yaml
drive_group:
  target: 'node[6-10]'
  data_devices:
    model: MC-55-44-XZ
  shared_devices:
    model: SSD-123-foo
```

