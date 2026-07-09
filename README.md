# Mémoire

Mémoire de fin d'études pour l'école des Gobelins (DPNUX 2023).

## Organisation des sources

Dossiers :
- _chapters_ contient les chapitres ;
- _etcreport_ contient la classe du mémoire ;
- _images_ contient les ressources graphiques.

Paquets :
- _etcfrench.sty_ améliore le support des conventions françaises de babel ;
- _etcreport.cls_ définit l'aspect graphique du mémoire.

## Compilation

Avec make.
LuaLaTeX est indispensable.

Options de compilation :
- `make` pour effectuer une simple passe de compilation ;
- `make ref` pour établir les références (double compilation) ;
- `make all` pour compiler l'intégralité du mémoire ;
- `make bib` pour la bibliographie uniquement ;
- `make glo` pour le glossaire uniquement ;
- `make clean` pour supprimer les fichiers de compilation sauf le pdf.

Le pdf est produit à la racine des sources.
