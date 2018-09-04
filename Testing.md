# Tiers

We organize the tests in 'tiers'.

## Tier 1)

Spins a cluster and runs the existing functional tests on it.

## Tier 2)

Runs tests for all major components:

* mds
* igw
* nfs-ganesha
* openattic
* rgw

All tests are based on a health-ok test that just spins up a cluster and checks for it's health/sanity. This includes checking that "ceph -s" shows HEALTH_OK. In addition, for clusters with mds role it includes mounting cephfs and touching a file. Clusters with igw, nfs-ganesha, and rgw roles are subjected to similar, minimal "sanity" tests of the respective components.

In addition to testing base components we also have tests for operations:

* stage.5 (Removal of a node )
* restart (mds, rgw, mon, mgr)
* keyring creation
* quiescent
* apparmor
* tuned
* remove
* replace
* openstack

The idea is for Tier 1 to hold only those tests that are known to reliably produce meaningful results within a relatively short time.

## Tier 3)

Tier two holds a set of tests that provide more in-depth coverage, but are not suitable for inclusion in the Tier 1 CI because they either take too long to run or are prone to failure (for various reasons).

A prime candidate for this tier are the profile-deployment tests. These tests are designed to test _all_ possible manifestations of OSD configurations (bluestore, filestore, dedicated wal, dedicated db, etc.). A list of those can be found [here](https://github.com/SUSE/DeepSea/tree/master/qa/osd-config/ovh).

Another example for a tier two test is the migration functional tests. The objective for those tests is to test Deepsea's migration feature in all possible combinations. (Filestore to Bluestore, Bluestore to Filestore, etc.)
Due to issues with the VMs we are testing on ( 2018-08-27 ) we expect unpredictable failures in some of the tests.


# How to trigger

If you want to run tests against your pullrequest you can leverage Jenkins+Teuthology for this.

You can leave a comment on the pullrequest to trigger the tests. `@susebot` listens to specific commands such as.

`@susebot run teuthology`

This would run all tier1 tests on the pullrequest. You can however also be more fine-grained if you only want to run specific tests. For example you can write:

`@susebot run teuthology suse/tier1/functional`

To only run the functional tests

`@susebot run teuthology suse/tier1/health-ok`

Triggers only a basic health-ok test

`@susebot run teuthology suse/tier1/rgw`

Triggers an rgw test suite.

`@susebot run teuthology suse/tier2/all-osd-configs`

Runs Tier2's all-osd-config tests.
