@"# EW IT Kubernetes Demo - Scalara Aufgabe

 So startest du (5 Minuten)

1. PowerShell als Admin öffnen (Win+R -> powershell -> Ctrl+Shift+Enter)
2. Folgendes reinkopieren und Enter drücken:

git clone https://github.com/EW-lab-it/ew-it-k8s-demo
cd ew-it-k8s-demo
minikube start --driver=docker
kubectl apply -f *.yaml
minikube service nginx-lb-service --url

Browser öffnet automatisch - fertig!

 Was läuft?
http://127.0.0.1:30080 - Seite mit Container-ID (wechselt beim Refresh)

Tests

Load Balancing: F12 drücken -> Network -> 10x F5 -> X-Backend Header wechselt
Failover: kubectl get pods | findstr web-demo -> kubectl delete pod web-demo-xxx --now (lädt trotzdem)
HTTPS: https://127.0.0.1:30080 (Erweitert klicken)

Status checken
kubectl get all

Beenden
kubectl delete all --all
minikube stop

Aufgabe erfüllt
- Minikube gestartet
- Docker Image mit ENV Variable + Healthcheck  
- 2 Instanzen mit Probes
- NGINX Load Balancer (Round Robin + Failover)
- HTTPS self-signed
- GitHub Repo + README

## Meine Arbeit mit KI
2h Plan angefragt und selber ausgeführt
NGINX Startfehler (BOM) selbst erkannt und gefixt
Kubernetes DNS Problem -> dnsPolicy eingestellt
Git Push Probleme -> Repository neu initialisiert
Load Balancing und Failover selber getestet

Enrico Wirz
