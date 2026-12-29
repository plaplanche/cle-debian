# Clé USB d'installation et de secours Debian

Une clé USB qui installe Debian 13 sur un ordinateur (disque chiffré, bureau
GNOME, en français) et qui sert ensuite à le réparer. Elle se fabrique depuis
Windows, avec l'image officielle de Debian et quatre petits fichiers lisibles.

**Pour la fabriquer :** faire lire [CONSIGNES.md](CONSIGNES.md) à son assistant,
ou suivre ces consignes soi-même. Une fois Debian installée : [SUITE.md](SUITE.md).

| Ajouté à Debian | Rôle |
|---|---|
| `boot/grub/grub.cfg` | menu de démarrage : ne rien changer, réparer, installer |
| `preseed/installation.cfg` | réponses données d'avance à l'installateur |
| `SECOURS/LISEZ-MOI.txt` | mode d'emploi en cas de panne |
| `SECOURS/remplir.sh` | à lancer après l'installation : copie l'en-tête du disque |

**Pour un autre ordinateur :** le compte, la langue et les logiciels se changent
dans `preseed/installation.cfg`. Toute modification change sa somme MD5 :
la remplacer dans `grub.cfg` (`preseed/file/checksum=`), sinon l'installation
s'arrête.

Il faut un ordinateur 64 bits qui démarre en UEFI, relié à internet par câble.
Le Secure Boot peut rester actif : aucun fichier signé n'est modifié.
