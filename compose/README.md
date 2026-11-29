Docker compose files and Makefile to run the infrastructure as a composition - without minikube.
It relies on the different `compose` modules subdirectories.

The common, basic configuration includes the following services:
- nginx proxy (emulates the k8s ingress)
- `gw-spring-cloud` as a gateway
- `yatc-kafka` for messaging
- `yatc-keycloak` for authentication
- `yatc-mongo` as nosql database
- `yatc-postgres` as sql database
- `yatc-redis` for session caching

Other services can be included via Makefile (TO BE DEFINED).
