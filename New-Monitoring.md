## Pillar variables
``` yaml
monitoring:
  prometheus:
    '*':
      rule_files: []
      scrape_interval:
        ceph: 10
        node: 10
        prometheus: 10
        grafana: 10
      relabel_config:
        ceph: ''
        node: ''
        prometheus: ''
        grafana: ''
      metric_relabel_config:
        ceph: ''
        node: ''
        prometheus: ''
        grafana: ''
```