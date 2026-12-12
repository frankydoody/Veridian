# Diagrammes UML de Veridian

Diagrammes de l'état final de l'application. Ils sont tirés du code et du schéma réel de la base (10 migrations appliquées). Chaque diagramme est un fichier LaTeX/TikZ autonome : il se compile seul en PDF, puis s'inclut dans les rapports.

| Fichier | Diagramme |
|---|---|
| `01-cas-utilisation` | Cas d'utilisation : utilisateur, système IA (Whisper, Gemini), serveur de courriel |
| `02-classes` | Classes du domaine persistant : 14 tables, associations et multiplicités |
| `03-activite` | Activité : traitement d'une réunion, du navigateur à l'arrière-plan |
| `04-etats` | États du traitement d'une réunion (`transcription_status`, `analysis_status`) |
| `05-sequence-pipeline` | Séquence : envoi audio, Whisper, analyse Gemini, courriels |
| `06-composants` | Composants : frontend, couches du backend, services, systèmes externes |
| `07-deploiement` | Déploiement : poste de l'utilisateur, conteneurs Docker, services externes |

Les styles communs (classes, cas d'utilisation, acteurs, états, composants) sont dans `uml-styles.tex`.

## Compiler

Il faut une distribution LaTeX avec TikZ et `pgf-umlsd` (MiKTeX sous Windows, TeX Live sous Linux), plus `pdftoppm` (Poppler) pour les images PNG.

```bash
cd Documentations/uml
bash compiler.sh 0*.tex          # tous les diagrammes
bash compiler.sh 02-classes.tex  # un seul
```

Sous Windows, sans bash : `pdflatex 02-classes.tex` dans ce dossier produit le PDF.

`Carte de brainstorm Veridian.mm` est la carte mentale du début du projet (FreeMind).
