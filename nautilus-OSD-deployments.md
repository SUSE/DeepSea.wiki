drive groups replace profiles...either or                                      
drive groups are user generated!                                               
drive groups can be translated into list of devices                            
                                                                               
two deployment modes:                                                          
  legacy:                                                                      
    disk replacements don't touch partitions but deploy c-v osds over them with
    lvm (on lv per partition on wal devices                                    
    no migration to proper lvm mode                                            
  lvm mode:                                                                    
    one partition per device, one vg per device, maybe multiple lvs                                                                                                                                                                            
                                                                               
drive_group:                                                                   
  host_target: *                                                               
  - data_devices:                                                              
    - ID_MODEL: foo                                                            
      size: 40G                                                                
      rotates: 0                                                               
  - wal_devices:                                                               
    - nvmen0                                                                   
  - encrpted                                                                   
  - wal_slots                                                                  
  - # and other c-v flags


# ceph-volume wip

The following chapters will try to give an overview of the Scenarios we need to take care of when
migrating from ceph-disk to ceph-volume (and the associated change in proposal-format)


## Scenarios


### Add an OSD

In this scenario you are still running ceph-disk based OSDs and also use the legacy proposal format.
Adding a new OSD consists of multiple steps:

1. Add a new device to the node

At this point you can't use the old proposal-runner anymore, since it's removed.
You will rather have to create a corresponding new-style proposal-format (ref#jans_wiki)

2. Follow the normal procedure to deploy any disks


### Remove an OSD

No actions have to be taken


### Replace an OSD

No actions have to be taken. The replace from SES5 can be re-used.

The steps that are taken internally differ slightly.

1. Remove (mark-destroy, ceph-volume zap.. which is encapsulated in the runner)
2. Physically remove the disk
3. Add a new disk
4. Follow the normal procedure to deploy any disks

It should be noted that we try to no longer store information on-disk but rather try to compute/retrieve
the data directly from the cluster. The information that is needed in this case is:

For a standalone OSD:
  * osd_id

For a OSD with dedicated WAL/DB:
  * osd_id
  * wal disk & partition number
  * db disk & partition number

Previously we stored the information in /etc/ceph/destroyedOSDs.yml.

Now we try to gather the `osd_id` from ceph itself by querying OSDs that were 'mark-destoryed' 
previously.

Regarding the wal/db detection; Since ceph-volume can also use partitions to create a VG on it, to subsequently use it as  a wal/db, we can leverage this ability to re-use those partitions. ( If we have to specifically provide these partitions via the CLI, where do we get them from? Do we consult ceph-volume inventory?.. I pretty much forgot the solution we had here)..



### Migrate from $x_store to $y_store (or $x_setup to $y_setup)


This is a great chance to move to the new proposal-format. Nothing will change here.

