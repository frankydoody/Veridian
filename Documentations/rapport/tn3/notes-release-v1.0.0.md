# Veridian v1.0.0 — produit final (INF1430)

Veridian garde la mémoire des réunions d'une équipe. Une réunion enregistrée dans le navigateur, téléversée ou collée est transcrite sur le poste (Whisper), puis analysée (Gemini) : projets, décisions, tâches par personne avec échéance, contradictions avec les décisions passées, risques. Chaque personne reçoit ses tâches par courriel, et la mémoire du projet reste interrogeable en langage naturel.

## Contenu

- Application complète : serveur Node.js/Express, interface React, PostgreSQL 16 + pgvector.
- Installation en une commande : `Demarrer.bat` (Windows) ou `./start.sh` (Ubuntu 22.04/24.04), avec vérification intégrée (`-Verifier` / `--verifier`, 12 points).
- Boîte courriel de test locale (Mailpit) : les courriels sont réellement envoyés, sans quitter le poste.
- Données de test facultatives (`-DonneesTest` / `--donnees-test`).
- Documentation : rapport final (TN4), document de remise (TN3), 7 diagrammes UML, guide de développement, journal des bugs.

## Qualité

- 353 tests du serveur (unitaires et d'API sur une vraie base de test) et 36 tests de l'interface, tous réussis.
- Couverture des lignes du serveur : 92,9 %.
- Installation vérifiée sur un Ubuntu 24.04 vierge ; réunion audio traitée de bout en bout.

## Pour essayer

1. Cloner le dépôt à cette étiquette : `git clone https://github.com/frankydoody/Veridian.git && cd Veridian && git checkout v1.0.0`
2. Placer le fichier `.env` transmis à part dans `Projet/Backend/` (il n'est pas dans ce dépôt public).
3. Windows : double-cliquer sur `Demarrer.bat`. Ubuntu : `./start.sh --donnees-test`.
4. Ouvrir http://localhost:5173 et se connecter avec `admin@example.com` / `12345678`.

Rapport final : `Documentations/rapport/tn4/rapport-final.pdf`
