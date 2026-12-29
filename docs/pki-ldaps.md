# PKI interne & LDAPS (Port 636)

## Autorité de certification (CA)
* **Serveur hébergeant AD CS :** `DC01.lab.local`
* **Certificat public :** `certs/lab-ca-root.cer` (clé publique uniquement, aucun `.pfx`/`.key`)

## Modèles de certificats & LDAPS
* **Certificat serveur DC (LDAPS) :** modèle `Domain Controller` / `Kerberos Authentication`
* **Port d'écoute :** `636/TCP` (LDAPS chiffré TLS)
* **Validation :** `Test-NetConnection -ComputerName DC01 -Port 636` -> `TcpTestSucceeded : True`

## Intégration Keycloak / clients
* **Confiance TLS :** import de `lab-ca-root.cer` dans le truststore Keycloak / client
* **Vérification :** correspondance FQDN/SAN avec `ldaps://DC01.lab.local:636`
* **Limite du lab :** CA interne sans HSM ; rotation et CRL/OCSP à durcir en production
