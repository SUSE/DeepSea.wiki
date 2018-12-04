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
  # and other c-v flags