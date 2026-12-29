# Lab Active Directory Tiering, PKI/LDAPS & Keycloak IAM

## Architecture & Périmètre
* **Tiering AD (`lab.local`) :** segmentation `_Admin` (`Tier 0`, `Tier 1`, `Tier 2`) avec GPO dédiées (`ALL-C-Baseline-Securite-v1`, `T0-C-DC-Durcissement-v1`, `T0-C-Restriction-Logon-v1`, `T1-C-Restriction-Logon-V1`, `T2-C-Restriction-Logon-V1`, `T2-C-Securite-Poste-V1`).
* **PKI & LDAPS :** autorité interne AD CS sur `DC01.lab.local`, certificat public dans `certs/lab-ca-root.cer`, vérification port `636/TCP`.
* **Keycloak IAM :** fédération LDAP via `ldaps://DC01.lab.local:636` avec validation Truststore.
* **Audit PowerShell :** script en lecture seule `scripts/Audit-AD-Baseline.ps1`.

## Preuves visuelles
* `-ad-tiering-gpo.png` — Arborescence OU & GPO
* `-pki-ldaps-check.png` — Export CA & test LDAPS (636)
* `-keycloak-iam-mfa.png` — Connexion Keycloak → LDAPS
* `-ad-audit-output.png` — Sortie de l'audit AD
