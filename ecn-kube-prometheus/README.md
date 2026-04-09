NOTE: I made a change to the template located below from lines 48 through 59 : 
  - ecn-kube-prometheus/charts/kube-prometheus/templates/_helpers.tpl

Prometheus only WITH Thanos Sidecar (client clusters)
 - helm template thanos . -f values.yaml -f values-ecn-base.yaml -f values-ecn-only-prometheus.yaml -f values-cluster-ecn-sandbox.yaml -n prometheus 

Prometheus only WITHOUT Thanos Sidecar (client clusters) 
 - helm template thanos . -f values.yaml -f values-ecn-base.yaml -f values-ecn-only-prometheus.yaml -f values-cluster-ecn-sandbox.yaml -f values-ecn-no-thanos-sidecar.yaml-n prometheus 

Thanos Master Cluster install
 - helm template thanos . -f values.yaml -f values-ecn-base.yaml -f values-ecn-thanos-master-cluster.yaml -f values-cluster-ecn-sandbox.yaml -n prometheus 

Sealed Secrets are all Cluster-Wide:

  More infomration: 
  
   * https://incomm-payments.atlassian.net/wiki/spaces/ECN/pages/62297079911/Thanos+Helm+Chart+-+Sealed+Secrets

 # cat ecn-obj-store-config.yaml | kubeseal --controller-namespace sealed-secrets --raw --from-file /dev/stdin --scope cluster-wide  

 # cat ecn-grafana-ini-config.yaml | kubeseal --controller-namespace sealed-secrets --raw --from-file /dev/stdin --scope cluster-wide

NOTE: you need '--server-side=true" when applying as the Grafana 'Dashboards' as configmaps are very large objects
