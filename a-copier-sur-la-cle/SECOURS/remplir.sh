#!/usr/bin/env bash
# Remplit le dossier SECOURS de la clé, depuis l'ordinateur installé :
#   bash remplir.sh [fichiers à garder en plus]
# Écrit seulement dans ce dossier :
#   - entete-disque : copie de l'en-tête du disque chiffré. Sans la phrase du
#     disque, elle n'ouvre rien ;
#   - fiche.txt : nom de la machine et du disque ;
#   - les fichiers donnés après la commande, s'il y en a.
# N'écrit aucun mot de passe, n'efface rien, ne va pas sur internet.
# « sudo » ne sert qu'à lire l'en-tête du disque.
set -euo pipefail
[ "$(id -u)" != 0 ] || { echo "À lancer sans sudo : le mot de passe sera demandé."; exit 1; }
ici=$(cd "$(dirname "$0")" && pwd)
disque=$(lsblk -rpno NAME,FSTYPE | awk '$2 == "crypto_LUKS" { print $1; exit }')
[ -n "$disque" ] || { echo "Pas de disque chiffré ici. Rien n'a été écrit."; exit 1; }

travail=$(mktemp -d)
trap 'rm -rf "$travail"' EXIT
sudo cryptsetup luksHeaderBackup "$disque" --header-backup-file "$travail/entete"
sudo chown "$(id -u)" "$travail/entete"
cp "$travail/entete" "$ici/entete-disque"
{
  echo "Fiche écrite le $(date '+%d/%m/%Y')"
  echo "Machine : $(hostname)"
  echo "Compte : $(id -un)"
  echo "Disque chiffré : $disque"
  echo "Identifiant du disque : $(sudo cryptsetup luksUUID "$disque")"
} > "$ici/fiche.txt"
for f in "$@"; do cp -- "$f" "$ici/"; done
sync
cmp "$travail/entete" "$ici/entete-disque"
echo "Dossier de secours prêt :"
ls "$ici"
echo "Éjecter la clé, puis la ranger ailleurs que l'ordinateur."
