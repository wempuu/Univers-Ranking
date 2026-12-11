# Guide des tags

Ce fichier dit **ce que veut dire chaque tag** et **quelles règles fixes** les données doivent respecter.
Il sert de référence pour attribuer des tags et des raretés (à la main ou par Claude), et les règles de la
partie 2 seront vérifiées automatiquement par un script.

Modifie-le librement : une définition fausse ici = des erreurs répétées sur tous les persos.

---

## 1. Grille de rareté (vaut pour tous les tags)

La rareté est propre à chaque perso : elle dit à quel point ce trait est **iconique pour lui**.

- **⭐⭐⭐ Très rare** : ce qu'on dirait en premier pour décrire le perso ; le trait le définit
  (le feu pour Ace, le chapeau de paille pour Luffy).
- **⭐⭐ Rare** : un trait connu et bien visible, mais pas le premier qui vient à l'esprit.
- **⭐ Commun** : vrai, mais secondaire ou ponctuel.

Repères :
- **Au moins 1 tag ⭐⭐⭐** par perso, hors catégorie Univers (règle OBLIGATOIRE plus bas). Si c'est
  incohérent ou impossible pour un perso dans les catégories Physique, Rôle, Combat et Caractère, voir
  d'abord si un tag Caractère peut passer ⭐⭐⭐, même s'il ne fait pas sa renommée. Si ce n'est toujours
  pas possible, ne pas forcer : prévenir l'utilisateur en citant le cas.
- **Au moins 3 tags** en Physique et **au moins 3 tags** en Caractère par perso (règles OBLIGATOIRE).
- Environ **5 tags ⭐⭐⭐** par perso, hors catégorie Univers (voir la règle CONSEIL plus bas).
- **10 tags maximum par catégorie** : garder les plus iconiques.
- Un tag partagé par **tout un groupe** n'est pas ⭐⭐⭐ pour chacun (ex. le tatouage d'araignée de la
  Brigade Fantôme = ⭐⭐). « Groupe » veut dire ici uniquement un groupe qui a son propre tag dans la
  catégorie Univers (Brigade Fantôme, Akatsuki, Espada, Sternritter, un équipage de One Piece…).
- Quand une rareté n'a pas de repère dans la définition d'un tag, suivre cette grille.

### Vocabulaire des définitions

- **Iconique, iconographie, renommée, connu** : mesurent à quel point le trait est mis en avant,
  **par l'auteur dans le manga** et **par la communauté des fans** de mangas et d'animes. Plus le trait
  est appuyé des deux côtés, plus il est iconique. Exemples :
  - le masque de Kakashi : son visage caché est un grand mystère dans le manga comme pour les fans =
    très iconique ;
  - le nez de Usopp : une blague dans le manga comme chez les fans = très iconique ;
  - le nez de Baggy : Baggy déteste qu'on s'en moque, mais les fans n'y voient qu'un nez de clown =
    iconique, mais moins.
- **Régulièrement, souvent, fréquemment, de façon récurrente** : se mesure en **proportion des combats
  montrés** du perso, pas en nombre absolu. Si on n'a vu qu'un combat d'un perso, une technique utilisée
  pendant ce combat l'a été dans 100 % de ses combats : elle est donc récurrente (ex. Hiruzen Sarutobi,
  dont on ne connaît qu'un combat).
- **Dans le manga, au sein de son manga** : selon l'avis des autres persos du manga ou ce que le manga
  dit du perso.

---

## 2. Règles fixes (vérifiées automatiquement)

Une règle par ligne, dans un format que le script sait lire. Les noms de persos et de tags doivent être
écrits **exactement** comme dans les données. Plusieurs tags peuvent être listés, séparés par des virgules.
Pour ajouter une exception à une règle : `(sauf : Nom, Nom)`.

Formats :
- `INTERDIT : TagA + TagB` : un perso ne peut pas avoir les deux.
- `MAX ⭐⭐ : Tag` : ce tag n'est jamais ⭐⭐⭐.
- `MIN ⭐⭐ : Tag` : ce tag n'est jamais ⭐.
- `UNIQUEMENT ⭐⭐ : Tag` (ou `UNIQUEMENT ⭐⭐⭐`) : ce tag n'existe qu'à cette rareté.
- `⭐⭐⭐ RÉSERVÉ : Tag → Nom, Nom` : seuls ces persos peuvent l'avoir en ⭐⭐⭐ (catégorie Univers uniquement).
- `SI TagA : TagB MAX ⭐` (ou `MAX ⭐⭐`) : quand le perso a TagA, TagB ne dépasse pas cette rareté.
- `SI TagA [rareté] : TagB rareté` (ou `TagB rareté OU TagC rareté`) : quand le perso a TagA (à cette
  rareté si elle est indiquée), il doit aussi avoir TagB (ou TagC) à cette rareté.
- `UN PAR MANGA : Tag` : un seul perso par manga peut avoir ce tag.
- `JAMAIS : Tag → Nom, Nom` : ces persos ne doivent pas avoir ce tag.
- `RÉSERVÉ DANS Manga : Tag → Nom, Nom` : dans ce manga, seuls ces persos ont ce tag.
- `OBLIGATOIRE : au moins N tags Catégorie` (chaque perso a au moins N tags dans cette catégorie) ;
  `OBLIGATOIRE : au moins 1 tag ⭐⭐⭐ hors Univers`.
- `SI TagA ⭐⭐ ou plus : …` : la condition vaut quand le perso a TagA à cette rareté ou au-dessus.
- `CONSEIL : …` : simple avertissement, jamais bloquant.

### Règles

Incompatibilités :
- INTERDIT : Armes à distance + Armes à feu
- INTERDIT : Femme + Cheveux longs
- INTERDIT : Animal anthropomorphe + Non-humain
- INTERDIT : Animal anthropomorphe + Nez remarquable
- INTERDIT : Peau mate + Peau colorée
- INTERDIT : Ennemi devenu allié + Antagoniste
- INTERDIT : Protagoniste + Allié
- INTERDIT : Capitaine + Chef militaire (sauf : Genryusai Yamamoto)

Raretés impossibles :
- MAX ⭐⭐ : Cheveux blonds, Cheveux rouges, Cheveux roux, Cheveux gris / blancs, Cheveux verts, Cheveux bleus, Cheveux roses, Cheveux violets
- MAX ⭐⭐ : Non-humain, Uniforme militaire, Tenue traditionnelle, Tatouage, Cernes
- MAX ⭐⭐ : Allié, Soldat, Marchand, Orphelin, Couple
- MAX ⭐⭐ : Vol, Projectiles
- MIN ⭐⭐ : Femme, Chauve, Moustache, Animal anthropomorphe, Démon, Cyborg / Robot, Cape, Maquillage, Peau mate
- MIN ⭐⭐ : Chef militaire, Roi / Reine, Espion, Scientifique, Conseiller, Musicien, Révolutionnaire, Fugitif, Dieu / Divinité, Mascotte, Samouraï, Ninja, Noble déchu, Garde du corps, Ermite / Sage, Mafia / Pègre
- MIN ⭐⭐ : Arts martiaux, Épée, Katana, Armes à feu, Armes à distance, Manipulation mentale, Téléportation, Illusion, Régénération, Contrôle du temps, Contrôle de l'espace, Barrière / Bouclier, Absorption d'énergie, Contrôle des animaux, Prémonition, Clones, Explosions, Contrôle de la gravité, Fils / Chaînes, Pouvoir élastique, Scellement, Pouvoir draconique, Modification corporelle, Contrôle corporel, Arme perçante, Pouvoir démoniaque, Contrôle de la météo, Combat aux jambes, Pouvoir divin, Marteau, Métamorphose, Battle IQ, Manipulation des âmes, Peur, Onde de choc, Pouvoir animal, Soin, Pièges / Ruses, Fantômes / Esprits, Lames multiples, Lance, Hache
- MIN ⭐⭐ : Manipulateur, Charismatique, Vengeur, Travailleur, Fanatique
- UNIQUEMENT ⭐⭐ : Peau colorée, Costume, Cheveux colorés, Maladie
- UNIQUEMENT ⭐⭐ : Assassin, Esclave / Opprimé
- UNIQUEMENT ⭐⭐ : Arme Tranchante, Bâton, Non combattant
- UNIQUEMENT ⭐⭐⭐ : Squelette, Homme-poisson
- UNIQUEMENT ⭐⭐⭐ : Protagoniste, Deutéragoniste, Tritagoniste, Cuisinier, Clown, Sniper
- UNIQUEMENT ⭐⭐⭐ : Invisibilité, Contrôle du son, Pouvoir musical, Magnétisme, Pétrification, Pouvoir Romantique, Chronomorphose, Séisme, Copie, Pouvoir culinaire
- UNIQUEMENT ⭐⭐⭐ : Pervers
- SI Vieillesse : Cheveux gris / blancs MAX ⭐ (sauf : King, Imu)

Liens obligatoires :
- SI Sniper ⭐⭐ ou plus : Armes à distance ⭐⭐⭐ OU Armes à feu ⭐⭐⭐ (sauf : )
- UN PAR MANGA : Protagoniste

Univers :
- UNIQUEMENT ⭐⭐⭐ : Nen : Renforcement, Nen : Émission, Nen : Transformation, Nen : Manipulation, Nen : Matérialisation, Nen : Spécialisation
- UNIQUEMENT ⭐⭐⭐ : Logia
- ⭐⭐⭐ RÉSERVÉ : Pirate → Monkey D. Luffy, Gol D. Roger, Marshall D. Teach (Barbe Noire), Baggy, Shiki

Persos exclus :
- JAMAIS : Fusion → Son Goku, Vegeta, Son Goten, Trunks, Caulifla, Kale
- JAMAIS : Extraterrestre → Son Gohan, Trunks, Son Goten, Piccolo, Hagoromo Otsutsuki
- JAMAIS : Barrière / Bouclier → Jozu
- JAMAIS : Séisme → Tsunade
- JAMAIS : Copie → Bon Clay
- RÉSERVÉ DANS Bleach : Cape → Yhwach

Minimums :
- OBLIGATOIRE : au moins 3 tags Physique
- OBLIGATOIRE : au moins 1 tag Rôle
- OBLIGATOIRE : au moins 3 tags Caractère
- OBLIGATOIRE : au moins 1 tag ⭐⭐⭐ hors Univers
- CONSEIL : un perso jamais vu combattre mais supposé combattant (ex. Assistant de Zeno) reçoit au moins 1 tag Combat, le plus associable à lui ; un perso connu pour ne pas combattre reçoit Non combattant
- CONSEIL : 5 tags ⭐⭐⭐ maximum hors Univers (sauf : persos qui ont Protagoniste, Deutéragoniste, Tritagoniste ou Antagoniste ⭐⭐⭐)

Règles déjà appliquées par les outils (rappel, pas besoin de les vérifier) : 10 tags maximum par
catégorie ; un tag n'existe que dans une seule catégorie ; les tags d'un perso sont rangés dans l'ordre
de la liste.

---

## 3. Définitions

Format, le même pour chaque tag :

- **Tag** : définition générale (exemples).
  - ⭐ : quand le perso a le tag en ⭐ (« Jamais. » si cette rareté est interdite).
  - ⭐⭐ : …
  - ⭐⭐⭐ : …
  - Cas particuliers : exceptions, liens avec d'autres tags.

Une rareté sans repère précis suit la grille de la partie 1. Les tags sans aucun repère de rareté tiennent
sur une ligne. Les exemples peuvent citer des persos de mangas pas encore présents sur le site.
Les tags des catégories Physique, Rôle, Combat et Caractère sont **génériques** (valables pour toutes les
séries) ; seuls ceux de la catégorie Univers sont propres à une série.

### Physique

- **Femme** : le perso est féminin (il n'y a pas de tag Homme).
  - ⭐ : jamais.
  - ⭐⭐ : cas général, ou la féminité est au cœur du perso.
  - ⭐⭐⭐ : le perso fait partie des personnages principaux (ex. Nami, Robin, Sakura, Bulma, Rukia,
    Orihime) ou est reconnu comme une femme iconique des mangas (ex. Boa Hancock, Mereoleona Vermillion ;
    cela reste très rare).
- **Enfant** : le perso est un enfant pendant la partie de l'histoire retenue.
  - ⭐⭐⭐ : c'est ce qui définit le perso (Pan, Goten).
- **Vieillesse** : le perso est un vieillard.
  - ⭐⭐⭐ : le perso est un maître âgé emblématique (Tortue Géniale, Netero).
- **Grand** : le perso est connu pour être grand au sein de son manga.
  - ⭐ : le perso mesure de 1,90 m à 2,20 m.
  - ⭐⭐ : le perso mesure plus de 2,20 m.
  - ⭐⭐⭐ : le perso est gigantesque au sein de son manga (ex. les races de géants, Shirahoshi, Shenron,
    Kurama). Les persos très grands mais pas gigantesques dans leur manga (ex. Jack, Kuma, Moria) = ⭐⭐.
- **Petit** : le perso est nettement plus petit qu'un humain adulte (sans être un enfant).
- **Muscle** : le perso a une carrure musclée qui se remarque.
  - ⭐ : le perso est sec et musclé, mais pas anormalement massif.
  - ⭐⭐ : le perso est trop baraqué et massif pour un humain.
  - ⭐⭐⭐ : le perso a au moins Super-force ⭐⭐, et être anormalement musclé et massif est très iconique
    pour lui (ex. Jesus Burgess, Yujiro Hanma de Baki).
- **Corpulence** : le perso est gros, rond.
- **Cheveux longs** : le perso a des cheveux longs marquants (hommes uniquement).
  - Cas particuliers : jamais pour les femmes (voir règles), sauf cas spéciaux.
- **Chauve** : le perso a le crâne rasé ou chauve.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est chauve.
  - ⭐⭐⭐ : le crâne chauve est l'iconographie principale du perso (ex. Saitama de One Punch Man).
**Couleurs de cheveux** : chaque perso a le tag de sa couleur de cheveux, sauf les cheveux noirs ou bruns
(pas de tag). Une couleur de cheveux n'est jamais ⭐⭐⭐. Un perso aux cheveux de deux couleurs a Cheveux colorés ⭐⭐ et le tag de chacune des deux
couleurs en ⭐ (ex. Uta : Cheveux colorés ⭐⭐, Cheveux rouges ⭐, Cheveux gris / blancs ⭐) ; cela passe
avant les repères ci-dessous.

- **Cheveux blonds** : le perso a les cheveux blonds.
  - ⭐ : le perso a eu les cheveux blonds dans le passé, ou les a lors d'une transformation, ou il est peu
    important pour l'histoire.
  - ⭐⭐ : le perso a les cheveux blonds (cas général).
  - ⭐⭐⭐ : jamais.
- **Cheveux gris / blancs** : le perso a les cheveux gris ou blancs.
  - ⭐ : le perso est âgé (voir règles), ou a eu ces cheveux dans le passé ou lors d'une transformation.
  - ⭐⭐ : le perso a les cheveux gris ou blancs.
  - ⭐⭐⭐ : jamais.

Même définition pour **Cheveux rouges** (rouge vif), **Cheveux roux** (orange), **Cheveux verts**,
**Cheveux bleus**, **Cheveux roses** et **Cheveux violets** :
- le perso a les cheveux de cette couleur.
  - ⭐ : le perso a eu cette couleur dans le passé (ex. un perso âgé autrefois roux, aux cheveux gris
    aujourd'hui), ou l'a lors d'une transformation (ex. Goku, Vegeta).
  - ⭐⭐ : le perso a les cheveux de cette couleur (ex. Nami pour Cheveux roux).
  - ⭐⭐⭐ : jamais.

- **Cheveux colorés** : le perso a des cheveux de deux couleurs ou plus (ex. Uta).
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
- **Barbe** : le perso porte la barbe.
  - ⭐ : le perso a un peu de barbe, qui ne change pas la forme de son visage.
  - ⭐⭐ : le perso a une barbe très fournie.
  - ⭐⭐⭐ : le perso a une barbe iconique ou géante.
- **Moustache** : le perso porte la moustache.
  - ⭐ : jamais ; si le perso n'a qu'un peu de moustache, il n'a pas le tag (ex. Shanks).
  - ⭐⭐ : le perso a une moustache très fournie.
  - ⭐⭐⭐ : le perso a une moustache iconique ou géante.
- **Lunettes** : le perso porte des lunettes de vue ou de soleil en permanence.
- **Cicatrice** : le perso a une cicatrice visible et connue.
  - ⭐ : la cicatrice est connue mais ne fait pas partie de l'iconographie du perso.
  - ⭐⭐ : la cicatrice est sur le visage et fait partie de l'histoire du perso (ex. Luffy, Shanks).
  - ⭐⭐⭐ : la cicatrice est le trait physique le plus iconique du perso.
  - Cas particuliers : Shanks reste ⭐⭐, ses cheveux étant plus iconiques que sa cicatrice.
- **Borgne** : le perso a perdu un œil ou en cache un en permanence.
  - ⭐⭐ : le perso cache un œil.
  - ⭐⭐⭐ : le perso a perdu un œil.
- **Tatouage** : le perso a un tatouage visible.
  - ⭐ : le tatouage est connu mais ne fait pas partie de l'iconographie du perso.
  - ⭐⭐ : le tatouage contribue à la renommée du manga (ex. la Brigade Fantôme), est sur le visage ou fait
    partie de l'histoire du perso.
  - ⭐⭐⭐ : jamais.
  - Cas particuliers : un tatouage commun à tout un groupe = ⭐⭐ (Brigade Fantôme) ; les numéros des
    Espada = ⭐.
- **Bijoux / Piercings** : le perso porte des boucles d'oreilles, des bagues ou des bijoux marquants.
  - ⭐ : le perso a une simple boucle d'oreille ou un simple piercing.
  - ⭐⭐ : le perso porte des bijoux remarquables (ex. Zoro, Boa Hancock).
  - ⭐⭐⭐ : le perso porte anormalement beaucoup de bijoux ou de piercings (ex. Pain), ou c'est son trait
    physique le plus iconique.
- **Ailes** : le perso a des ailes.
  - ⭐ : le perso a des ailes à un moment du manga (ex. Robin avec son pouvoir).
  - ⭐⭐ : le perso se transforme en créature ailée ou a un pouvoir qui fait apparaître des ailes.
  - ⭐⭐⭐ : le perso a des ailes naturelles (ex. King, Shaiapouf).
  - Cas particuliers : le pouvoir de Robin n'est pas un pouvoir ailé, donc elle reste ⭐.
- **Cornes** : le perso a des cornes.
  - ⭐ : de petites cornes font partie de la tenue du perso.
  - ⭐⭐ : de grosses cornes font partie de la tenue du perso (ex. Magellan, Jack), ou le perso a de
    petites cornes naturelles (ex. Ginyu), ou des cornes après une transformation.
  - ⭐⭐⭐ : le perso a de grosses cornes naturelles (ex. Kaido, Yamato).
- **Queue** : le perso a une queue.
  - ⭐ : une petite queue fait partie de la tenue du perso.
  - ⭐⭐ : une grosse queue fait partie de la tenue du perso, ou le perso a une petite queue naturelle,
    ou une queue après une transformation.
  - ⭐⭐⭐ : le perso a une grosse queue naturelle.
- **Non-humain** : le perso n'est pas humain (extraterrestre, démon, créature…).
  - ⭐⭐⭐ : jamais.
  - Cas particuliers : pas pour les persos qui ont Animal anthropomorphe.
- **Animal anthropomorphe** : le perso est un animal qui parle et vit comme un humain.
  - ⭐ : jamais.
  - ⭐⭐ : on ne reconnaît pas l'animal dont le perso est inspiré (ex. Dyspo, Plume).
  - ⭐⭐⭐ : on reconnaît facilement l'animal (ex. Chopper, Carrot, Beerus).
  - Cas particuliers : pas de Non-humain ni de Nez remarquable avec ce tag. Les Fourmis-chimères de Hunter x
    Hunter = ⭐⭐.
- **Démon** : le perso est un démon ou une créature démoniaque.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a un pouvoir de transformation en démon, ou il est à moitié démon ou oni.
  - ⭐⭐⭐ : le perso est un démon naturel ou la représentation du Diable au sein de son manga (ex. Dabra,
    Janemba, Kurama).
- **Cyborg / Robot** : le corps du perso est mécanique en tout ou en partie.
  - ⭐ : jamais.
  - ⭐⭐ : la robotisation du perso est minime, ou il le devient en cours d'histoire (ex. Tao Pai Pai).
  - ⭐⭐⭐ : le perso est un cyborg ou un robot dès sa première apparition dans le manga (ex. Franky, C-17,
    C-18).
- **Squelette** : le perso est un squelette (Brook).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Couvre-chef** : le perso porte un chapeau, un bandana qui couvre la tête ou un casque. Un bandeau (bande
  nouée autour du front ou de la tête, comme les bandeaux frontaux des ninjas de Naruto) ne compte pas.
  - ⭐ : le perso en a un mais le met rarement, ou c'est un simple bandana ou petit chapeau (ex. Zoro).
  - ⭐⭐ : le couvre-chef est original et imposant.
  - ⭐⭐⭐ : le couvre-chef est le signe distinctif du perso (ex. Luffy).
- **Masque** : le perso porte un masque.
  - ⭐ : le masque est porté très rarement ou lors d'une transformation.
  - ⭐⭐ : le masque est porté régulièrement, voire tout le temps.
  - ⭐⭐⭐ : l'identité ou le visage du perso est connu pour être gardé secret et le masque est iconique
    (ex. Kakashi, Killer, Obito).
- **Cape** : le perso porte une cape.
  - ⭐ : jamais.
  - ⭐⭐ : la cape est un trait iconique de sa tenue (ex. Yhwach, Gamma 1, Gamma 2).
  - ⭐⭐⭐ : le perso est très connu pour sa cape (très rare ; ex. Piccolo, Minato, Saitama de One Punch
    Man).
  - Cas particuliers : Shanks n'est pas connu pour sa cape, il n'a donc pas le tag.
- **Uniforme militaire** : le perso porte l'uniforme d'une armée ou d'une organisation.
  - ⭐ : cas général.
  - ⭐⭐ : le perso est très haut gradé au sein de son organisation (ex. les amiraux et au-dessus dans la
    Marine), ou sa tenue ressemble beaucoup à celle d'un soldat réel d'aujourd'hui.
  - ⭐⭐⭐ : jamais.
- **Yeux spéciaux** : le perso a des yeux d'aspect inhabituel.
  - ⭐ : les yeux du perso sont spéciaux mais sans pouvoir.
  - ⭐⭐ : les yeux du perso sont spéciaux et ont un pouvoir.
  - ⭐⭐⭐ : les yeux du perso ont un pouvoir iconique lié à un clan ou à un héritage familial (ex. les
    Uchiha, les Hyuga, le Rinnegan), ou le perso a un troisième œil.
  - Cas particuliers : pour le pouvoir lui-même, voir Pouvoir oculaire (Combat).
- **Prothèse / Membre manquant** : le perso a une prothèse ou a perdu un membre.
  - ⭐⭐ : le perso a perdu moins qu'un bras ou une jambe entière (ex. la main de Crocodile).
  - ⭐⭐⭐ : le perso a perdu un bras ou une jambe entière (ex. Shanks, Eustass Kid).
- **Tenue traditionnelle** : le perso porte un kimono, une tenue chinoise ou un habit traditionnel.
  - ⭐ : l'origine du perso est inconnue, ou il n'a pas vécu dans un pays où ces tenues sont
    traditionnelles.
  - ⭐⭐ : le perso est originaire d'un pays asiatique ou d'un pays inspiré de l'Asie (ex. Wano).
  - ⭐⭐⭐ : jamais.
- **Peau colorée** : le perso a une peau d'une couleur non humaine (bleue, verte, violette…).
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : une peau noire ou métisse n'est pas une couleur non humaine (voir Peau mate).
- **Fumeur** : le perso fume la cigarette, le cigare ou la pipe.
  - ⭐ : le perso a fumé très rarement.
  - ⭐⭐ : le perso est connu pour fumer régulièrement.
  - ⭐⭐⭐ : fumer est iconique pour le perso (ex. Sanji, Smoker, Asuma).
- **Homme-poisson** : le perso est une créature marine humanoïde (Jinbe, Arlong).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Aveugle** : le perso est aveugle.
  - ⭐⭐ : le perso devient aveugle en cours d'histoire.
  - ⭐⭐⭐ : le perso est aveugle dès le début de l'histoire.
- **Maquillage** : le perso porte un maquillage marquant.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est presque tout le temps maquillé.
  - ⭐⭐⭐ : le maquillage est iconique pour le perso ou couvre tout son visage.
- **Costume** : le perso porte un costume-cravate ou une tenue de majordome (Sanji, Gotoh).
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
- **Nez remarquable** : le perso a un nez qui le caractérise.
  - ⭐⭐ : le nez du perso n'est pas normal.
  - ⭐⭐⭐ : le nez fait partie de l'iconographie du perso (ex. Usopp, Baggy).
  - Cas particuliers : les persos qui ont Animal anthropomorphe ne peuvent pas avoir ce tag.
- **Maladie** : le perso a une maladie incurable, ou a été malade plus de 3 fois dans le manga (ex. Barbe
  Blanche, Ukitake).
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : pas pour le protagoniste.
- **Peau mate** : le perso est noir ou métisse.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a la peau mate mais ses origines sont inconnues (ex. Usopp, Barbe Noire).
  - ⭐⭐⭐ : le perso a la peau mate et ses origines sont connues (ex. la plupart des persos de Kumo dans
    Naruto, les Lunariens dans One Piece).
  - Cas particuliers : incompatible avec Peau colorée.
- **Cernes** : le perso a des cernes dans son chara design principal (ex. Yuta).
  - ⭐ : le perso a des cernes, mais elles ne font pas partie de son iconographie ou ne sont pas très
    marquées (ex. Itachi).
  - ⭐⭐ : le chara design du perso est connu pour ses cernes bien visibles (ex. Yuta, Gaara).
  - ⭐⭐⭐ : jamais.

### Rôle

- **Protagoniste** : le perso est le héros principal de sa série.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : toujours.
  - Cas particuliers : un seul par manga ; ne prend pas Allié.
- **Deutéragoniste** : le perso est l'homme le plus important après le protagoniste (ex. Sasuke, Zoro). Il
  peut y en avoir deux (ex. dans Bleach, Ishida et Renji).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : toujours.
- **Tritagoniste** : le perso est la femme la plus importante du manga, sauf si c'est le protagoniste (ex.
  Sakura, Nami). Il peut y en avoir deux (ex. dans Fairy Tail, Erza et Lucy).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : toujours.
- **Antagoniste** : le perso est un ennemi du héros.
  - ⭐ : le perso est l'antagoniste d'un arc mineur, ou le héros ne l'a rencontré que peu de fois, ou le
    perso est sous les ordres d'un antagoniste plus important (sauf s'il a affronté le protagoniste dans
    un combat plutôt important : voir ⭐⭐).
  - ⭐⭐ : le perso est l'antagoniste d'un arc majeur et a affronté le protagoniste, un deutéragoniste ou
    un perso « gentil » important pour l'histoire (ex. Akainu, qui a affronté Barbe Blanche) ; ou le perso
    est sous les ordres d'un antagoniste plus important et a affronté le protagoniste dans un combat plutôt
    important (ex. Katakuri).
  - ⭐⭐⭐ : le perso est un antagoniste principal de l'histoire (ex. Imu, Barbe Noire, Madara, Kaguya),
    ou l'un des plus iconiques pour la communauté (ex. Doflamingo, Orochimaru).
  - Cas particuliers : incompatible avec Ennemi devenu allié : garder celui des deux qui décrit le plus longtemps le perso (ex. Baggy, Crocodile, Grimmjow : Antagoniste).
- **Allié** : le perso aide le héros sans être le héros.
  - ⭐ : cas général.
  - ⭐⭐ : le perso fait partie de l'équipe principale du héros (ex. l'équipage du Chapeau de paille,
    l'équipe 7, les Guerriers Z, le groupe d'amis d'Ichigo).
  - ⭐⭐⭐ : jamais.
- **Rival** : le perso est le rival déclaré du héros ou d'un autre perso.
  - ⭐ : le perso n'a pas de rivalité directe, mais un lien le met en opposition avec le héros (la race,
    la génération…).
  - ⭐⭐ : la rivalité est très identifiable mais pas centrale dans le développement des deux persos.
  - ⭐⭐⭐ : la rivalité est centrale dans l'histoire ; le perso construit son écriture et sa façon d'agir
    par rapport au héros (ex. Vegeta, Bakugo et Todoroki de My Hero Academia).
- **Leader** : le perso dirige un groupe.
  - ⭐ : le perso peut donner des ordres à un certain nombre de personnes, mais n'a pas assez d'impact
    sur l'histoire (ex. le Gorosei dans One Piece).
  - ⭐⭐ : le perso est capitaine ou chef d'un groupe assez représenté dans le manga (ex. les capitaines
    d'équipages pirates de One Piece, Empereurs compris ; les capitaines de Bleach).
  - ⭐⭐⭐ : le perso est le chef d'une très grande organisation (ex. les Kage, les chefs d'armée).
- **Bras droit** : le perso est le second d'un chef. La rareté dépend de celle du tag Leader de son chef.
  - ⭐ : le perso est directement sous les ordres d'un Leader ⭐ ou ⭐⭐ (ex. Killer).
  - ⭐⭐ : le perso est sous les ordres d'un Leader ⭐⭐⭐ (ex. Sabo).
  - ⭐⭐⭐ : le perso est sous les ordres d'un Leader ⭐⭐ ou ⭐⭐⭐ et a un gros impact sur l'histoire ou
    sur son univers (ex. les seconds d'Empereurs dans One Piece, Renji).
- **Maître / Mentor** : le perso forme ou guide d'autres persos.
  - ⭐ : le perso est connu comme entraîneur ou mentor, mais pas de persos importants.
  - ⭐⭐ : le perso est un entraîneur ou mentor important, mais pas du protagoniste ; ou du protagoniste,
    mais il le voit rarement (ex. Mihawk, Zeff, Shanks).
  - ⭐⭐⭐ : le perso a entraîné le protagoniste sur une période conséquente (ex. All Might, Rayleigh,
    Kakashi, Jiraiya).
- **Élève** : le perso apprend auprès d'un maître. Mêmes repères que Maître / Mentor, vus côté élève.
  - ⭐ : le perso est connu pour avoir appris auprès d'un maître sur une période conséquente.
  - ⭐⭐ : le perso est protagoniste, deutéragoniste ou rival, et connu pour avoir appris auprès d'un
    maître sur une période conséquente.
  - ⭐⭐⭐ : le perso est l'élève du héros (ex. Uub).
- **Médecin** : le perso a le titre de médecin ou de soigneur au sein de son manga.
  - ⭐ : le perso sait soigner des blessures grâce à ses connaissances ou ses pouvoirs, mais n'est pas
    médecin de métier.
  - ⭐⭐ : le perso est médecin de métier.
  - ⭐⭐⭐ : le perso est médecin de métier et a déjà soigné le héros (ex. Sakura, Tsunade, Chopper,
    Trafalgar Law), ou est simplement proche du héros (ex. Leorio), ou n'a pas d'autre compétence connue, comme le
    combat (ex. Dr. Hiriluk).
- **Assassin** : le perso tue sur contrat ou par métier (famille Zoldyck).
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
- **Soldat** : le perso est membre d'une armée.
  - ⭐ : le perso a été membre d'une armée.
  - ⭐⭐ : le perso consacre sa vie à cette armée (ex. les Marines de One Piece, les soldats de l'armée
    de Freezer).
  - ⭐⭐⭐ : jamais.
- **Chef militaire** : le perso commande une armée ou une organisation de type milice, police ou armée
  (ex. Sengoku).
  - ⭐ : jamais.
  - ⭐⭐ : le perso est haut gradé de l'armée ou de l'organisation (ex. Jugram Haschwalth, les amiraux de
    One Piece, Garp).
  - ⭐⭐⭐ : le perso est le chef suprême de l'armée ou de l'organisation (ex. Sengoku, Yhwach, Akainu,
    Magellan, Gaara).
  - Cas particuliers : une armée de pirates ne compte pas (Barbe Blanche n'a pas le tag) ; les capitaines
    du Gotei 13 ne l'ont pas (sauf Yamamoto).
- **Roi / Reine** : le perso est roi ou reine, empereur ou impératrice, ou dieu ou déesse d'un peuple.
  - ⭐ : jamais.
  - ⭐⭐ : le perso dirige un pays.
  - ⭐⭐⭐ : le perso dirige un monde, un univers ou une race entière (ex. Imu, Zeno, Meruem, Boa Hancock
    avec Amazon Lily).
- **Héritier / Héritière** : le perso est l'héritier d'un trône, d'un clan ou d'une famille importante.
  - ⭐ : le perso est l'héritier d'un peuple ou d'un clan secondaire ou peu important pour l'histoire.
  - ⭐⭐ : le perso est le prince d'un pays, d'un peuple ou d'un clan important pour l'histoire (ex. Loki,
    Hinata, Momonosuke).
  - ⭐⭐⭐ : le perso est une princesse d'un pays important qui a interagi avec le héros (ex. Vivi,
    Rebecca), ou le perso est le prince d'un peuple important directement lié aux personnages principaux
    (ex. Vegeta).
  - Cas particuliers : princes et princesses n'ont pas les mêmes repères (voir ⭐⭐ et ⭐⭐⭐).
- **Espion** : le perso est un agent secret recruté par le gouvernement d'un pays, d'un peuple ou d'un
  village, ou par un groupe ou une organisation.
  - ⭐ : jamais.
  - ⭐⭐ : le perso n'est pas connu principalement pour ça.
  - ⭐⭐⭐ : le perso n'est connu que pour ça, ou passe une grande partie de ses apparitions en mission.
- **Criminel** : le perso est hors-la-loi.
  - ⭐ : le perso est hors-la-loi dans son manga mais ne participe pas à des activités criminelles (ex.
    les pirates « gentils » de One Piece).
  - ⭐⭐ : le perso participe à des activités criminelles : vol, meurtre, pillage (ex. la Brigade Fantôme,
    l'équipage de Rocks, l'équipage de Barbe Noire).
  - ⭐⭐⭐ : le perso dirige une organisation criminelle (ex. Chrollo Lucilfer, Xebec).
- **Prisonnier** : le perso est ou a été emprisonné de façon marquante.
  - ⭐ : le perso a déjà été prisonnier.
  - ⭐⭐ : le perso est un prisonnier important pour l'histoire (ex. Ace, Rukia, Bon Clay).
  - ⭐⭐⭐ : le perso porte une tenue de prisonnier ou reste en prison tout au long de l'histoire.
- **Gardien** : le perso protège un lieu, un peuple ou un ordre, par métier.
  - ⭐ : le perso garde un lieu ou un peuple, mais ses apparitions ne le montrent pas (ex. Dyspo, Toppo).
  - ⭐⭐ : le perso est ou a été gardien de métier, et le manga le montre.
  - ⭐⭐⭐ : le perso est le chef d'un groupe de gardiens (ex. Magellan).
- **Scientifique** : le perso est intelligent et inventeur.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a déjà inventé une technologie impressionnante (ex. Franky, Usopp).
  - ⭐⭐⭐ : le perso est un scientifique de renom au sein du manga et a réalisé des prouesses
    technologiques.
- **Marchand** : le perso a créé un commerce, à plus ou moins grande échelle.
  - ⭐ : le perso tient un magasin (ex. Sakamoto de Sakamoto Days).
  - ⭐⭐ : le perso fait du commerce à grande échelle (ex. Doflamingo).
  - ⭐⭐⭐ : jamais.
- **Religieux** : le perso est croyant, prêtre, moine ou chef d'un culte.
  - ⭐ : le perso a déjà prié.
  - ⭐⭐ : le perso est prêtre ou moine (ex. Kuma).
  - ⭐⭐⭐ : le perso est chef d'un culte, ou passionné par son culte ou sa religion.
- **Traître** : le perso a trahi les siens.
  - ⭐ : le perso a changé de camp sans causer de problème, à part de la déception.
  - ⭐⭐ : la trahison du perso est importante et a eu un impact sur le groupe trahi.
  - ⭐⭐⭐ : le perso a tué un ancien ami ou un membre de sa famille pour ses objectifs personnels, ou a
    déclaré la guerre à son ancien groupe (ex. Itachi, Barbe Noire, Aizen).
- **Conseiller** : le perso conseille un dirigeant.
  - ⭐ : jamais.
  - ⭐⭐ : le perso conseille un grand leader ou un perso important (ex. Whis, le Gorosei).
  - ⭐⭐⭐ : le perso est l'unique conseiller d'un leader important de son manga ; sa loyauté est souvent
    mise en doute (ex. Pariston, Daishinkan).
- **Cuisinier** : le perso est le cuisinier officiel d'un groupe ou d'une organisation (ex. Sanji, Zeff).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Musicien** : le perso joue d'un instrument ou chante.
  - ⭐ : jamais.
  - ⭐⭐ : on connaît le perso pour ça, mais ce n'est pas un trait iconique.
  - ⭐⭐⭐ : la musique est un trait iconique du perso.
- **Navigateur** : le perso est navigateur.
  - ⭐⭐ : le perso est connu pour être navigateur.
  - ⭐⭐⭐ : le perso a déjà été le navigateur des héros (ex. Nami).
- **Orphelin** : le perso a été vu enfant et n'a pas ou plus de parents.
  - ⭐ : le perso a perdu un seul parent, ou les deux mais l'a bien vécu, sans souffrance (ex. Luffy).
  - ⭐⭐ : le perso a un passé triste lié à l'absence de parents.
  - ⭐⭐⭐ : jamais.
  - Cas particuliers : pas pour un orphelin adulte dont on n'a pas vu le passé.
- **Esclave / Opprimé** : le perso est ou a été esclave.
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
- **Révolutionnaire** : le perso fait partie d'un mouvement de révolte ou révolutionnaire.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est membre du mouvement.
  - ⭐⭐⭐ : le perso est le chef ou un haut gradé du mouvement.
- **Fugitif** : le perso est poursuivi ou en fuite.
  - ⭐ : jamais.
  - ⭐⭐ : cas général.
  - ⭐⭐⭐ : le perso est important pour l'histoire et pour le héros, et a été fugitif une grande partie
    de sa vie (ex. Sasuke, Robin).
- **Ennemi devenu allié** : le perso a d'abord été un ennemi, puis un allié du héros.
  - ⭐ : le perso a été méchant sans être un antagoniste, puis est devenu gentil (ex. Temari, Franky).
  - ⭐⭐ : le perso a été un antagoniste, puis a aidé les héros d'une certaine manière.
  - ⭐⭐⭐ : le perso a été un antagoniste, puis a sauvé le héros ou est devenu l'un de ses meilleurs amis
    (ex. Vegeta, Bon Clay).
  - Cas particuliers : incompatible avec Antagoniste : garder celui des deux qui décrit le plus longtemps le perso (ex. Vegeta, Smoker : Ennemi devenu allié, car ils ont passé plus de temps en allié qu'en antagoniste ; Baggy, Crocodile, Grimmjow : Antagoniste).
- **Dieu / Divinité** : le perso est un dieu ou a des pouvoirs divins.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est un dieu qui n'est pas tout en haut de la hiérarchie divine (ex. Beerus, Whis), ou
    n'est pas un dieu mais a des pouvoirs divins (ex. Luffy, Imu).
  - ⭐⭐⭐ : le perso est le dieu suprême d'un monde, d'un univers ou plus (ex. Zeno), ou tout un peuple le
    voit comme un dieu (ex. Ener).
- **Mascotte** : le perso est un petit compagnon comique ou mignon.
  - ⭐ : jamais.
  - ⭐⭐ : le perso n'est pas la mascotte principale du manga (ex. Bepo, Plume).
  - ⭐⭐⭐ : le perso est la mascotte du manga (ex. Chopper, Kon).
- **Clown** : le perso a l'apparence d'un bouffon ou d'un clown.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Samouraï** : le perso a le titre de samouraï, ou porte une tenue représentative des samouraïs de son
  époque et un katana.
  - ⭐ : jamais.
  - ⭐⭐ : cas général.
  - ⭐⭐⭐ : être samouraï est le trait principal du perso et il est important pour l'histoire (ex. Oden),
    ou le perso a les caractéristiques d'un samouraï dans un univers où l'on n'en voit pas d'autre (ex.
    Nobunaga Hazama).
- **Ninja** : le perso a le titre de ninja (shinobi), ou en porte la tenue et en utilise les techniques et
  les armes.
  - ⭐ : jamais.
  - ⭐⭐ : cas général (ex. tous les shinobis de Naruto).
  - ⭐⭐⭐ : être ninja est le trait principal du perso et il est important pour l'histoire, ou le perso a
    les caractéristiques d'un ninja dans un univers où l'on n'en voit pas d'autre.
- **Parent** : le perso est père ou mère.
  - ⭐ : le perso est connu pour avoir des enfants, sans que ce soit important pour l'histoire (ex.
    Krilin).
  - ⭐⭐ : le perso ou ses enfants sont importants pour l'histoire.
  - ⭐⭐⭐ : le perso est un protagoniste qui a des enfants, un parent du protagoniste ou du
    deutéragoniste, ou un grand-parent du protagoniste (ex. Garp).
- **Frère / Soeur** : le perso a un frère ou une sœur.
  - ⭐ : le perso est connu pour avoir un frère ou une sœur, sans que ce soit important pour l'histoire.
  - ⭐⭐ : le perso ou sa fratrie sont importants pour l'histoire.
  - ⭐⭐⭐ : le perso est le frère ou la sœur du protagoniste, du deutéragoniste ou du tritagoniste
    (ex. Ace, Itachi, Illumi). Le protagoniste et le deutéragoniste eux-mêmes n'ont pas ⭐⭐⭐.
  - Cas particuliers : si deux membres d'une même fratrie ne peuvent pas tomber ensemble dans Undercover,
    leur donner ⭐⭐⭐ (ex. Champa et Beerus).
- **Sniper** : le perso est un tireur d'élite.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : le perso a aussi Armes à distance ⭐⭐⭐ ou Armes à feu ⭐⭐⭐ (selon leurs
    définitions). Un perso qui n'a que Projectiles, sans Armes à distance ni Armes à feu, n'a pas Sniper, sauf
    cas particulier (ex. le perso a le titre de sniper dans le manga).
- **Noble** : le perso appartient à une famille de la noblesse.
  - ⭐ : le perso est issu d'une famille noble peu importante dans le manga (ex. Vivi, Sanji).
  - ⭐⭐ : le perso est issu de la noblesse principale du manga (ex. les Dragons célestes dans One Piece).
- **Noble déchu** : le perso est un noble qui a quitté sa famille ou n'y est plus associé.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est un ancien noble d'une famille peu importante (ex. Sanji, Sabo).
  - ⭐⭐⭐ : le perso est un ancien noble de la noblesse principale du manga (ex. Shanks, Doflamingo,
    Corazón).
- **Garde du corps** : le perso protège une personne ; le tag couvre aussi les serviteurs.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est le garde du corps ou le serviteur d'une personne assez importante (ex. Kurapika,
    Neferpitou).
  - ⭐⭐⭐ : le perso est le garde du corps ou le serviteur d'une personne extrêmement importante (ex.
    Whis, Assistant de Zeno), ou c'est son métier et il n'est connu que pour ça (ex. Gotoh).
- **Organisation** : le perso est membre d'un groupe organisé d'antagonistes.
  - ⭐ : le groupe n'apparaît que pendant un seul arc.
  - ⭐⭐ : le groupe est assez important pour l'histoire.
  - ⭐⭐⭐ : le groupe est un groupe d'antagonistes principal, présent presque tout au long de l'histoire
    (ex. Akatsuki, Brigade Fantôme).
- **Ermite / Sage** : le perso vit retiré et détient une sagesse ou un savoir ancien.
  - ⭐ : jamais.
  - ⭐⭐ : le perso vit seul et retiré, mais reste lié à un peuple ou à un pays (ex. Jiraiya).
  - ⭐⭐⭐ : le perso vit seul et retiré, et n'a de lien qu'avec les héros.
- **Mafia / Pègre** : le perso est lié au crime organisé.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est lié à la mafia ou à la pègre (ex. Kurapika).
  - ⭐⭐⭐ : le perso est un chef ou une figure importante de la mafia ou de la pègre (ex. Doflamingo).
- **Extraterrestre** : le perso est né sur une autre planète.
  - ⭐ : le perso est né ailleurs mais a été élevé sur Terre (ex. Goku).
  - ⭐⭐ : le perso n'a jamais essayé d'envahir une autre planète (ex. Jiren), ou vit maintenant sur Terre
    (ex. Vegeta).
  - ⭐⭐⭐ : le perso a essayé d'envahir une autre planète, ou y est parvenu (ex. Freezer).
  - Cas particuliers : un perso né sur Terre ne l'a pas, même avec des parents extraterrestres ; les dieux
    et les Kaio ne l'ont pas.
- **Fusion** : le perso est lié à une fusion.
  - ⭐ : le perso a absorbé d'autres persos (ex. Cell, Boo).
  - ⭐⭐ : le perso a fusionné en cours d'histoire (ex. Piccolo).
  - ⭐⭐⭐ : le perso est le résultat d'une fusion (ex. Gotenks, Vegeto).
  - Cas particuliers : pas pour les simples composants d'une fusion (Goku, Vegeta, Goten, Trunks).
- **Couple** : le perso est connu pour être en couple (ex. Krilin).
  - ⭐ : le perso est connu pour être en couple, ou est en couple avec un autre perso connu du manga (ex.
    Sai et Ino).
  - ⭐⭐ : le couple est emblématique du manga (ex. Krilin et C-18).
  - ⭐⭐⭐ : jamais.

### Combat

- **Combat à mains nues** : le perso se bat surtout avec les poings.
  - ⭐ : le perso se bat à mains nues mais pas seulement (ex. Big Mom, Naruto, Sabo), ou a des capacités
    qui changent son style de combat (ex. Sengoku, Robin, Jinbe, Barbe Blanche, Kuma).
  - ⭐⭐ : le perso se bat à mains nues et a des capacités qui améliorent son combat au corps à corps (ex.
    Luffy, Bellamy).
  - ⭐⭐⭐ : le perso se bat uniquement à mains nues et n'a que des capacités de renforcement, sans
    transformation ni modification du corps (ex. Sakura, Garp).
  - Cas particuliers : Jozu et Bepo restent ⭐⭐.
- **Arts martiaux** : le perso maîtrise un art martial ou une école de combat.
  - ⭐ : jamais.
  - ⭐⭐ : le perso maîtrise un art martial inspiré d'arts martiaux réels (ex. Jinbe ; les persos de
    Dragon Ball, le ki étant central dans beaucoup d'arts martiaux).
  - ⭐⭐⭐ : le perso maîtrise excellemment un art martial nommé dans le manga (ex. Might Guy et le
    taijutsu).
- **Épée** : le perso utilise une épée occidentale ou un sabre.
  - ⭐ : jamais.
  - ⭐⭐ : le perso possède une épée et l'utilise (ex. Trunks).
  - ⭐⭐⭐ : la renommée du perso repose sur sa maîtrise de l'épée (ex. Mihawk, Zoro et tous les persos de
    One Piece qui ont le titre d'épéiste, Ichigo, Kenpachi et beaucoup de persos de Bleach).
- **Katana** : le perso possède un katana et l'utilise.
  - ⭐ : jamais.
  - ⭐⭐ : le katana n'a pas une forme traditionnelle, ou peut changer de forme (ex. les zanpakuto de
    Bleach).
  - ⭐⭐⭐ : le perso maîtrise le katana de façon traditionnelle.
  - Cas particuliers : si le perso est extrêmement connu pour son katana, il passe ⭐⭐⭐ (ex. Ichigo,
    Kenpachi).
- **Arme Tranchante** : le perso utilise une autre arme coupante (couteau, faux, guandao…). Une hache relève de Hache.
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
- **Armes à feu** : le perso utilise de façon récurrente un pistolet, un fusil ou un canon.
  - ⭐ : jamais.
  - ⭐⭐ : le perso utilise une arme à feu mais n'est pas connu pour ça.
  - ⭐⭐⭐ : la renommée du perso repose sur son arme à feu.
  - Cas particuliers : jamais avec Armes à distance. Un perso qui a Sniper a Armes à feu ⭐⭐⭐ ou Armes à
    distance ⭐⭐⭐.
- **Armes à distance** : le perso utilise de façon récurrente une arme à distance (arc, lance-pierre…).
  - ⭐ : jamais.
  - ⭐⭐ : le perso utilise une arme à distance mais n'est pas connu pour ça.
  - ⭐⭐⭐ : la renommée du perso repose sur son arme à distance.
  - Cas particuliers : jamais avec Armes à feu. Un perso qui a Sniper a Armes à distance ⭐⭐⭐ ou Armes à
    feu ⭐⭐⭐. Des projectiles lancés sans arme relèvent de Projectiles.
- **Arme contondante** : le perso utilise une massue, un poing américain…
  - ⭐ : un bâton ou une arme plutôt fine (ex. Nami, Smoker).
  - ⭐⭐ : un marteau, un poing américain ou une autre arme de ce type (ex. Loki).
  - ⭐⭐⭐ : une massue ou un gourdin (ex. Kaido, Yamato).
- **Magie** : le perso utilise la magie.
  - ⭐ : le perso lance de simples sorts, de façon peu récurrente.
  - ⭐⭐ : le perso se bat avec la magie et d'autres armes ou capacités (ex. Erza de Fairy Tail).
  - ⭐⭐⭐ : le perso ne se bat qu'avec la magie (ex. Natsu de Fairy Tail).
- **Manipulation mentale** : le perso contrôle l'esprit des autres.
  - ⭐ : jamais.
  - ⭐⭐ : le perso manipule les émotions, la volonté ou la mémoire des autres (ex. Boa Hancock, Perona,
    Pudding).
  - ⭐⭐⭐ : le perso peut prendre le contrôle de l'esprit de quelqu'un (ex. Ino, Imu).
- **Télékinésie** : le perso peut déplacer la matière par la pensée.
  - ⭐ : grâce à un pouvoir de gravité (ex. Fujitora).
  - ⭐⭐ : grâce à un pouvoir qui n'est pas directement de la télékinésie, comme le magnétisme (ex.
    Eustass Kid).
  - ⭐⭐⭐ : le pouvoir du perso est la télékinésie elle-même (ex. Shiki).
- **Téléportation** : le perso peut se téléporter.
  - ⭐ : jamais.
  - ⭐⭐ : le perso peut se téléporter, mais le fait très rarement en combat (ex. Knov).
  - ⭐⭐⭐ : le perso est connu pour se téléporter et le fait souvent en combat (ex. Kuma, Minato).
- **Illusion** : le perso peut créer des illusions ou changer la perception de la réalité des autres
  (ex. Itachi).
  - ⭐ : jamais.
  - ⭐⭐ : le perso fait apparaître des illusions qui perturbent ses adversaires (ex. Killingham).
  - ⭐⭐⭐ : le perso plonge ses adversaires dans des illusions où leur perception du temps et de l'espace
    est modifiée (ex. Itachi, Sasuke).
- **Invocation** : le perso appelle des créatures ou des objets.
  - ⭐ : les invocations ne se battent pas, ou sont liées par contrat (ex. les invocations de Naruto).
  - ⭐⭐ : le perso invoque des créatures qui se battent, mais a d'autres capacités ou armes.
  - ⭐⭐⭐ : le perso se bat presque uniquement avec des invocations (ex. Perona), ou est très connu pour
    ses invocations (ex. Big Mom, Killingham).
- **Transformation** : le perso change de forme pour gagner en puissance.
  - ⭐ : le perso ne s'est transformé qu'une fois dans le manga.
  - ⭐⭐ : le perso utilise de 2 à 4 transformations différentes dans le manga (ex. les Zoan de One Piece).
  - ⭐⭐⭐ : le perso se transforme dans presque tous ses combats et a plus de 4 transformations
    différentes (ex. Chopper, Goku, Vegeta).
- **Régénération** : le perso se soigne lui-même.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a une régénération normale (ex. Marco, le Gorosei).
  - ⭐⭐⭐ : le perso a une régénération rapide et importante (ex. Boo et Cell, qui font repousser des
    membres très vite).
  - Cas particuliers : pour soigner les autres, voir Soin.
- **Vol** : le perso vole par lui-même.
  - ⭐ : le perso vole grâce à une transformation ou à l'activation de son pouvoir (ex. Luffy, Loki).
  - ⭐⭐ : le perso sait voler de base, sans l'aide d'un pouvoir (ex. Goku et Vegeta, qui n'utilisent que
    le ki).
  - ⭐⭐⭐ : jamais.
- **Invisibilité** : le perso peut se rendre invisible.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.

**Contrôle des éléments** (même définition pour tous) :
**Poison**, **Contrôle du feu**, **Contrôle de l'eau**, **Contrôle de la glace**, **Contrôle de la foudre**, **Contrôle du vent**, **Contrôle des ténèbres**, **Contrôle de la lumière**, **Contrôle des plantes**, **Contrôle du sable**, **Contrôle de la fumée**, **Contrôle de la terre**, **Manipulation du sang**.
- le perso produit ou contrôle cet élément.
  - ⭐ : le perso peut produire l'élément grâce à des capacités ou des armes, mais l'utilise rarement
    (ex. Hiruzen Sarutobi pour le feu et l'eau) ou en soutien (ex. Luffy et Sanji pour le feu).
  - ⭐⭐ : le perso utilise régulièrement des techniques basées sur l'élément (ex. Madara et Itachi pour le
    feu, Tobirama pour l'eau, Usopp pour les plantes, Naruto pour le vent).
  - ⭐⭐⭐ : le perso a un pouvoir dédié à cet élément et l'utilise tout le temps (ex. Sabo, Ace,
    Yamamoto et Akainu pour le feu, Crocodile pour le sable, Kisame pour l'eau, Yamato pour les plantes).
  - Cas particuliers : la maîtrise des ombres compte dans Contrôle des ténèbres (ex. Moria).

- **Contrôle du temps** : le perso peut arrêter ou ralentir le temps, ou voyager dans le passé ou le
  futur.
  - ⭐ : jamais.
  - ⭐⭐ : le perso peut agir sur le temps.
  - ⭐⭐⭐ : le pouvoir principal du perso repose sur le contrôle du temps et il est connu pour ça.
- **Contrôle de l'espace** : le perso peut modifier l'espace.
  - ⭐ : jamais.
  - ⭐⭐ : le perso n'a qu'une technique ou capacité liée à l'espace (ex. Obito, Kakashi).
  - ⭐⭐⭐ : le pouvoir du perso lui permet de modifier l'espace de plusieurs façons différentes (ex.
    Law).
- **Barrière / Bouclier** : le perso peut faire apparaître une barrière ou un bouclier grâce à un pouvoir,
  en dehors de son corps.
  - ⭐ : jamais.
  - ⭐⭐ : le bouclier est fait d'une matière particulière (ex. le Doton dans Naruto).
  - ⭐⭐⭐ : le bouclier est fait d'énergie (ex. Bartolomeo, C-17).
  - Cas particuliers : un corps durci ne compte pas (Jozu n'a pas le tag).
- **Absorption d'énergie** : le perso peut absorber l'énergie des autres.
  - ⭐ : jamais.
  - ⭐⭐ : le perso absorbe l'énergie des autres pour augmenter ses capacités.
  - ⭐⭐⭐ : le perso absorbe entièrement son adversaire pour devenir plus fort (ex. Cell).
- **Contrôle des animaux** : le perso commande ou se bat avec des animaux.
  - ⭐ : jamais.
  - ⭐⭐ : le perso peut parler aux animaux (ex. Shirahoshi), ou invoque un ou plusieurs animaux pour se
    battre (ex. Kakashi, Jiraiya, Orochimaru).
  - ⭐⭐⭐ : le perso se bat principalement avec un ou plusieurs animaux (ex. Kiba, Shino).
  - Cas particuliers : à distinguer de Pouvoir animal.
- **Prémonition** : le perso voit l'avenir.
  - ⭐ : jamais.
  - ⭐⭐ : le perso voit quelques secondes dans le futur et s'en sert en combat, mais n'est pas connu pour
    ça (ex. Luffy, Katakuri).
  - ⭐⭐⭐ : le perso voit le futur sur une longue période (ex. Yhwach).
- **Clones** : le perso peut se cloner grâce à ses propres capacités.
  - ⭐ : jamais.
  - ⭐⭐ : le perso fait apparaître des parties de son corps (ex. Robin), ou des clones qui ne sont pas
    identiques (ex. Cell, Shaiapouf).
  - ⭐⭐⭐ : le perso peut se cloner parfaitement et le fait régulièrement (ex. Naruto, Ten Shin Han).
- **Explosions** : le perso provoque des explosions.
  - ⭐ : jamais.
  - ⭐⭐ : le perso provoque des explosions grâce à une arme (ex. Baggy, C-16, Konan).
  - ⭐⭐⭐ : le pouvoir du perso est directement lié aux explosions (ex. Bambietta, Deidara, Bakugo de My
    Hero Academia).
- **Contrôle de la gravité** : le perso peut modifier la gravité elle-même, ou celle d'objets ou de
  personnes.
  - ⭐ : jamais.
  - ⭐⭐ : grâce à une arme, ou à un pouvoir qui n'est pas directement celui de la gravité.
  - ⭐⭐⭐ : le perso contrôle directement la gravité (ex. Fujitora, Pain).
- **Contrôle du son** : le perso a un pouvoir directement lié au son.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Fils / Chaînes** : le perso se bat avec des fils, des chaînes ou d'autres liens.
  - ⭐ : jamais.
  - ⭐⭐ : des chaînes ou d'autres liens (ex. Gunko, Hanta Sero de My Hero Academia).
  - ⭐⭐⭐ : des fils.
- **Pouvoir élastique** : le perso peut allonger ou étirer son corps, ou maîtrise une matière élastique.
  - ⭐ : jamais.
  - ⭐⭐ : grâce à une matière élastique (ex. Hisoka, Katakuri).
  - ⭐⭐⭐ : le perso a le pouvoir d'allonger et d'étirer son corps (ex. Luffy).
- **Scellement** : le perso enferme ou scelle des êtres ou des pouvoirs.
  - ⭐ : jamais.
  - ⭐⭐ : le pouvoir du perso entrave les mouvements et les pouvoirs de l'adversaire.
  - ⭐⭐⭐ : la cible scellée ne peut plus rien faire et doit être libérée de l'extérieur (ex. Kenjaku de
    Jujutsu Kaisen).
- **Pouvoir draconique** : le perso utilise les pouvoirs d'un ou de plusieurs dragons.
  - ⭐ : jamais.
  - ⭐⭐ : le perso se bat avec les pouvoirs d'un ou de plusieurs dragons.
  - ⭐⭐⭐ : en plus de ces pouvoirs, le perso peut se transformer totalement ou partiellement en dragon
    (ex. Kaido).
- **Modification corporelle** : le perso modifie son propre corps, et seulement le sien (étirement,
  division, absorption de formes).
  - ⭐ : jamais.
  - ⭐⭐ : le perso peut modifier des éléments ou des parties de son propre corps (ex. Ivankov, Boo).
  - ⭐⭐⭐ : le perso peut faire grossir ou grandir des parties de son corps pour augmenter sa force (ex.
    Choji, Menthuthuyoupi).
- **Contrôle corporel** : le perso contrôle le corps de ses adversaires.
  - ⭐ : jamais.
  - ⭐⭐ : le perso ne peut contrôler que certaines parties du corps des autres.
  - ⭐⭐⭐ : le perso peut manipuler entièrement le corps de quelqu'un d'autre (ex. Doflamingo, Imu, Ino).
- **Arme perçante** : le perso utilise une arme de corps à corps pointue (ex. trident). Les armes de lancer ne
  comptent pas.
  - ⭐ : jamais.
  - ⭐⭐ : une arme perçante qui n'a pas une apparence longue comme une lance ou un trident (ex. Crocodile).
  - ⭐⭐⭐ : une lance ou un trident.
- **Pouvoir démoniaque** : le perso a un pouvoir qui vient d'un démon ou en a l'aspect.
  - ⭐ : jamais.
  - ⭐⭐ : le pouvoir vient d'un démon mais n'en a pas l'aspect visuel (ex. Uta), ou le perso n'a pas de
    pouvoir démoniaque mais utilise des techniques qui ont l'aspect visuel d'un démon (ex. Zoro, Robin).
  - ⭐⭐⭐ : le pouvoir démoniaque du perso en a l'aspect visuel (ex. Imu).
- **Contrôle de la météo** : le perso peut modifier la météo ou utilise des compétences liées à la
  météo.
  - ⭐ : jamais.
  - ⭐⭐ et ⭐⭐⭐ : selon ce qui est connu du perso, suivre la grille générale (ex. Nami ⭐⭐⭐, Monkey D.
    Dragon ⭐⭐).
- **Combat aux jambes** : le perso se bat surtout avec les pieds.
  - ⭐ : jamais.
  - ⭐⭐ : le perso se bat avec les pieds mais utilise d'autres compétences ou pouvoirs (ex. Boa Hancock,
    Kizaru).
  - ⭐⭐⭐ : le perso ne se bat qu'avec les jambes (ex. Sanji, Zeff, les adeptes du taekwondo).
- **Laser** : le perso tire des rayons laser.
  - ⭐ : le perso a déjà tiré des lasers grâce à une arme ou un pouvoir, mais n'est pas connu pour ça.
  - ⭐⭐ : le perso utilise régulièrement des lasers en combat.
  - ⭐⭐⭐ : son pouvoir est lié au laser (ex. Kizaru), hors ki et reiatsu, ou son arme principale génère des
    lasers.
- **Pouvoir musical** : le pouvoir principal du perso est lié à la musique (ex. Brook, Uta, Melody).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Magnétisme** : le perso contrôle le magnétisme et le métal (ex. Eustass Kid, Magneto de X-Men).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Pouvoir divin** : le perso a un pouvoir réservé aux dieux ou venant d'un dieu.
  - ⭐ : jamais.
  - ⭐⭐ : le pouvoir vient d'un dieu (ex. Luffy).
  - ⭐⭐⭐ : le pouvoir est réservé aux dieux (ex. Beerus).
- **Bâton** : le perso se bat avec un bâton ou une arme qui s'en approche (ex. Nami, Kaido).
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
- **Marteau** : le perso se bat avec un marteau.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a déjà utilisé un marteau en combat, mais rarement (ex. Usopp).
  - ⭐⭐⭐ : le perso possède un marteau et s'en sert pour se battre (ex. Loki).
- **Pétrification** : le perso peut changer les gens en pierre.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Pouvoir Romantique** : le perso a un pouvoir qui fait tomber les autres amoureux (ex. Boa Hancock).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Chronomorphose** : le perso change l'âge des autres ou les fait vieillir.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : il faut plus d'une utilisation pour avoir le tag.
- **Métamorphose** : le perso prend l'apparence d'autres êtres.
  - ⭐ : jamais.
  - ⭐⭐ : le perso ne peut prendre l'apparence que d'un seul autre être (ex. Yoruichi).
  - ⭐⭐⭐ : le perso peut prendre l'apparence de plusieurs êtres différents (ex. Bon Clay).
- **Super-force** : le perso a une force surhumaine.
  - ⭐ : le perso a une force surhumaine, mais n'est pas du tout connu pour elle.
  - ⭐⭐ : le perso est connu pour sa force, mais n'a pas de pouvoir lié à elle (ex. Barbe Blanche, Goku).
  - ⭐⭐⭐ : un pouvoir augmente la force du perso et c'est sa capacité de combat la plus connue (ex. Jesus
    Burgess).
- **Séisme** : le perso a un pouvoir qui génère des séismes.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : Tsunade n'a pas le tag, elle n'utilise que sa force.
- **Super-vitesse** : le perso a une vitesse surhumaine.
  - ⭐ : le perso a une vitesse surhumaine, mais n'est pas du tout connu pour elle (ex. Killer, Uub).
  - ⭐⭐ : le perso est connu pour sa vitesse, mais n'a pas de pouvoir lié à elle (ex. Sanji, Luffy).
  - ⭐⭐⭐ : un pouvoir augmente la vitesse du perso et c'est sa capacité de combat la plus connue (ex.
    Kizaru, Dyspo).
- **Durabilité** : le perso encaisse énormément.
  - ⭐ : le perso a une résistance surhumaine, mais n'est pas du tout connu pour elle (ex. Zoro, Goku).
  - ⭐⭐ : le perso est connu pour sa résistance, mais n'a pas de pouvoir lié à elle (ex. Kaido, Barbe
    Blanche).
  - ⭐⭐⭐ : un pouvoir augmente la résistance du perso et c'est sa capacité de combat la plus connue (ex.
    Jozu, Uvogin).
- **Battle IQ** : le perso est intelligent au combat.
  - ⭐ : jamais.
  - ⭐⭐ : le perso est connu pour être intelligent en combat (ex. Sasuke, Meruem).
  - ⭐⭐⭐ : le perso est un génie qui invente un grand nombre de stratégies de combat (ex. Shikamaru,
    Chrollo Lucilfer).
- **Manipulation des âmes** : le perso contrôle et manipule l'âme des autres, ou donne une âme à des
  objets.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a un pouvoir lié à l'âme, mais n'est pas connu pour ça (ex. Brook).
  - ⭐⭐⭐ : le pouvoir du perso lui permet de manipuler l'âme des autres ou de donner une âme à un objet
    (ex. Big Mom).
- **Pouvoir culinaire** : le perso contrôle un aliment et s'en sert pour se battre (ex. Katakuri,
  Perospero).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : un pouvoir qui permet de manger des gens ou des objets relève de Dévoration.
- **Peur** : le perso inspire ou manipule la peur.
  - ⭐ : jamais.
  - ⭐⭐ : le pouvoir du perso n'est pas directement lié à la peur, mais peut l'inspirer (ex. Moria, Big
    Mom).
  - ⭐⭐⭐ : le pouvoir du perso est directement lié à la peur ou aux cauchemars (ex. Killingham, As Nodt).
- **Onde de choc** : le perso crée des ondes de choc.
  - ⭐ : jamais.
  - ⭐⭐ : grâce à une arme, un pouvoir qui n'est pas lié aux ondes de choc, ou ses capacités physiques
    (ex. Barbe Noire, Barbe Blanche).
  - ⭐⭐⭐ : le pouvoir du perso est directement lié aux ondes de choc (ex. Sengoku).
- **Pouvoir animal** : le perso a des pouvoirs tirés d'un animal.
  - ⭐ : jamais.
  - ⭐⭐ : les armes ou le pouvoir du perso sont inspirés d'un animal (ex. Shamrock, Kuma), ou c'est un
    pouvoir de dinosaure (ex. King, Queen).
  - ⭐⭐⭐ : le pouvoir du perso est lié à un animal qui existe (ex. Jack, Lucci, Karasu).
  - Cas particuliers : à distinguer de Contrôle des animaux.
- **Copie** : le perso copie ou vole les techniques des autres et est connu pour ça (ex. Kakashi,
  Chrollo).
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : Bon Clay n'a pas le tag, il copie l'apparence et non les techniques (voir
    Métamorphose).
- **Pouvoir oculaire** : le perso a un pouvoir lié aux yeux.
  - ⭐ : le perso a un troisième œil et des pouvoirs qui y sont liés.
  - ⭐⭐ : le pouvoir oculaire du perso n'est pas lié à un clan (ex. Kakashi, Yhwach).
  - ⭐⭐⭐ : le pouvoir oculaire du perso est lié à un clan (ex. les Uchiha, les Hyuga, Kurapika).
- **Soin** : le perso soigne les autres.
  - ⭐ : jamais.
  - ⭐⭐ : le perso soigne sans pouvoir, grâce à un objet ou un médicament (ex. les haricots magiques de
    Dragon Ball).
  - ⭐⭐⭐ : le perso a des pouvoirs de soin (ex. Sakura, Orihime).
  - Cas particuliers : pour se soigner soi-même, voir Régénération.
- **Pièges / Ruses** : le perso se bat en utilisant des pièges.
  - ⭐ : jamais.
  - ⭐⭐ : le perso met en place des pièges, mais ne se bat pas que comme ça (ex. Genthru, Shikamaru).
  - ⭐⭐⭐ : le perso se bat principalement en mettant en place des pièges (ex. Usopp, Zora de Black
    Clover).
- **Fantômes / Esprits** : le perso a un pouvoir lié aux fantômes.
  - ⭐ : jamais.
  - ⭐⭐ : le perso peut invoquer ou contrôler des fantômes, ou se transformer en fantôme (ex. Brook, Kon,
    Gotenks).
  - ⭐⭐⭐ : les fantômes sont la principale façon de se battre du perso (ex. Perona).
- **Projectiles** : le perso lance des projectiles à la main ou grâce à une compétence, sans arme.
  - ⭐ : le perso sait lancer des projectiles, mais seulement comme compétence secondaire (ex. la plupart
    des shinobis de Naruto).
  - ⭐⭐ : lancer des projectiles est la principale capacité du perso (ex. Tenten, Gotoh).
  - ⭐⭐⭐ : jamais.
  - Cas particuliers : à distinguer de Armes à distance et Armes à feu, qui demandent une arme ; un perso
    peut avoir les deux, mais Tenten et Gotoh n'ont que Projectiles. Sans Armes à distance ni Armes à feu,
    pas de Sniper (voir Sniper).
- **Non combattant** : le perso est connu pour ne pas être un combattant.
  - ⭐ et ⭐⭐⭐ : jamais.
  - ⭐⭐ : tous les persos qui ont le tag.
  - Cas particuliers : un perso jamais vu combattre mais supposé combattant (ex. Assistant de Zeno) n'a
    pas ce tag : il reçoit au moins 1 tag Combat, le plus associable à lui.
- **Dévoration** : le pouvoir du perso lui permet de manger des gens ou des objets (ex. Wapol, Gluttony
  de Fullmetal Alchemist).
  - ⭐ : le perso mange seulement son élément pour reprendre des forces (ex. les Chasseurs de dragons de Fairy Tail).
  - ⭐⭐ : jamais.
  - ⭐⭐⭐ : le perso mange des gens ou des objets (ex. Wapol, Gluttony).
- **Lames multiples** : le perso est un épéiste qui se bat avec deux épées ou plus.
  - ⭐ : jamais.
  - ⭐⭐ : le perso s'est déjà battu avec plusieurs lames (ex. Killer Bee).
  - ⭐⭐⭐ : se battre avec plusieurs lames est le style principal du perso (ex. Zoro, Jushiro Ukitake).
- **Lance** : le perso utilise une lance.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a déjà utilisé plusieurs fois une lance en combat.
  - ⭐⭐⭐ : l'arme principale du perso est une lance (ex. Barbe Blanche, Weevil).
- **Hache** : le perso utilise une hache.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a déjà utilisé plusieurs fois une hache en combat.
  - ⭐⭐⭐ : l'arme principale du perso est une hache (ex. Scopper Gaban).

### Caractère

**Raretés communes** à tous les tags Caractère, sauf Manipulateur, Charismatique, Mystérieux, Vengeur,
Pervers, Fêtard, Travailleur et Fanatique (qui ont leurs propres repères plus bas) :
- ⭐ : le perso a ce trait de caractère, mais n'est pas du tout connu pour lui (ex.
  Arrogant pour Lucci).
- ⭐⭐ : le perso est connu pour ce trait, mais il ne fait pas partie de son iconographie (ex. Arrogant
  pour Cell).
- ⭐⭐⭐ : c'est l'un des traits qui ont fait la renommée du perso (ex. Paresseux pour Zoro, Joyeux ou
  Gourmand pour Luffy).

Tags qui suivent les raretés communes :
- **Joyeux**
- **Sérieux**
- **Calme**
- **Colérique**
- **Arrogant**
- **Timide**
- **Courageux**
- **Peureux**
- **Intelligent**
- **Naïf**
- **Menteur**
- **Sadique**
- **Égoïste**
- **Altruiste**
- **Loyal** : les membres de la Brigade Fantôme (sauf Hisoka) l'ont en ⭐⭐.
- **Déterminé**
- **Paresseux**
- **Gourmand**
- **Curieux**
- **Impulsif**
- **Stratège**
- **Solitaire**
- **Protecteur**
- **Pessimiste**
- **Optimiste**
- **Perfectionniste**
- **Excentrique**
- **Froid**
- **Romantique**
- **Provocateur**
- **Nonchalant**
- **Cupide** : le perso aime l'argent ou les trésors (Nami).
- **Blagueur**

Tags qui ont leurs propres repères :
- **Manipulateur** : le perso manipule les gens.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a déjà manipulé des gens pour atteindre ses objectifs et est plutôt connu pour ça (ex.
    Crocodile, Barbe Noire).
  - ⭐⭐⭐ : le perso manipule régulièrement les gens pour arriver à ses fins et la communauté le voit
    comme un grand manipulateur (ex. Aizen).
  - Cas particuliers : pour un pouvoir, voir Manipulation mentale et Contrôle corporel (Combat).
- **Charismatique** : le perso en impose par son charisme ou rassemble les gens.
  - ⭐ : jamais.
  - ⭐⭐ : le perso a ce charisme mais n'est pas vraiment connu pour ça (ex. Monkey D. Dragon, Pain).
  - ⭐⭐⭐ : en plus, la communauté le compte parmi les persos les plus charismatiques des mangas (ex.
    Shanks, Madara, Barbe Blanche, Xebec).
- **Mystérieux** : on ignore une partie de l'histoire du perso.
  - ⭐ : on ne connaît pas certains détails de son histoire.
  - ⭐⭐ : on ne connaît pas la moitié de son histoire.
  - ⭐⭐⭐ : on ne connaît que quelques informations sur lui (ex. Monkey D. Dragon, Imu).
- **Vengeur** : le perso cherche à se venger.
  - ⭐ : jamais.
  - ⭐⭐ : le perso cherche ou a cherché à se venger d'une ou de plusieurs personnes, mais ce n'est pas au
    centre de son histoire.
  - ⭐⭐⭐ : la vengeance est l'objectif principal du perso et son histoire repose dessus (ex. Sasuke,
    Kurapika, Thorfinn de Vinland Saga).
- **Pervers** : le perso a déjà saigné du nez en voyant des femmes ou en pensant à elles, ou a eu des
  demandes ou des gestes déplacés envers elles.
  - ⭐ et ⭐⭐ : jamais.
  - ⭐⭐⭐ : tous les persos qui ont le tag.
- **Fêtard** : le perso aime faire la fête.
  - ⭐ : le perso aime faire la fête.
  - ⭐⭐ : le perso a déjà participé à des fêtes ou des banquets et s'y est beaucoup amusé (ex. Luffy,
    Usopp).
  - ⭐⭐⭐ : le perso est connu pour aimer faire la fête et boire beaucoup d'alcool (ex. Zoro, Kaido).
- **Travailleur** : le perso s'entraîne beaucoup.
  - ⭐ : jamais.
  - ⭐⭐ : on a vu le perso s'entraîner à plusieurs périodes du manga (ex. Luffy, Koby).
  - ⭐⭐⭐ : le perso s'entraîne en permanence et est très connu pour ça (ex. Rock Lee, Might Guy, Zoro).
- **Fanatique** : le perso voue une dévotion aveugle à une cause ou à une personne.
  - ⭐ : jamais.
  - ⭐⭐ : la dévotion du perso pour une personne, un dieu ou une cause est importante, mais ne le rend pas
    fou.
  - ⭐⭐⭐ : la dévotion du perso le rend fou et c'est son principal trait de caractère (ex. Shaiapouf,
    Hidan).

### Univers

Seule catégorie où les tags propres à une série sont autorisés.

**Pour chaque nouveau manga**, donner à chaque perso :
- un tag par groupe dont le perso est membre ;
- un tag par type de pouvoir du perso, si le manga a plusieurs types de pouvoirs ;
- un tag pour sa race, si le manga en a plusieurs.

Exemple : Midoriya (My Hero Academia) aurait Classe 1-A et Héros ; pas de tag de pouvoir (le manga n'a
que les Alters, au plus One for All) ni de race.

**One Piece**
- **Pirate** : membre d'un équipage pirate. ⭐⭐ en général ; ⭐⭐⭐ réservé (liste dans les règles).
- **Empereur** : un des quatre Empereurs (One Piece uniquement).
- **Corsaire** : ancien ou actuel Grand Corsaire.
- **Amiral**
- **Chevalier divin**
- **Logia** : fruit du démon de type Logia (fruits canon seulement) ; toujours ⭐⭐⭐.
- **Paramecia** : ⭐ en général.
- **Zoan** : ⭐⭐.
- **Zoan mythique** : ⭐⭐⭐. Les fruits non confirmés (formes des Doyens) ne sont pas tagués.
- **Volonté du D.** : porte l'initiale D.
- **Haki des rois** : utilisateurs confirmés seulement.
- **Supernova**
- **Marine**
- **Dragon céleste**
- **Gorosei** : les Doyens.
- **Wano** : originaire du pays des Wa.
- **Mink**
- **Géant**
- **Lunarien**
- **Équipage du Chapeau de paille**, **Équipage de Barbe Blanche**, **Équipage aux Cent Bêtes**, **Équipage de Big Mom**, **Équipage de Barbe Noire**, **Équipage du Heart**, **Équipage de Roger**, **Équipage du Roux**, **Équipage de Rocks**, **Baroque Works** : membre (actuel ou ancien) de cet équipage ou groupe.

**Dragon Ball**
- **Saiyan** : de race saiyan (même en partie).
- **Super Saiyan** : atteint le Super Saiyan.
- **Namek**
- **Androïde**
- **Majin** : créé ou contrôlé par la magie de Babidi, ou de la lignée de Boo.
- **Armée de Freezer**
- **Red Ribbon**
- **Kaioshin**
- **Dieu de la destruction**
- **Ange**
- **Univers 6**, **Univers 10**, **Univers 11** : ⭐⭐⭐ (ou ⭐⭐) pour leurs rares représentants.
- **Univers 7** : ⭐ pour tous les autres persos de Dragon Ball (sauf Zeno, au-dessus des univers).
- **Z Team** : membre de la Z Team, aussi appelée Z Fighters ou Dragon Team. ⭐⭐⭐ si l'appartenance fait
  partie de l'identité du perso (membres de la première heure qui combattent avec l'équipe) ; ⭐⭐ pour un
  membre important mais moins associé à l'équipe (ex. Vegeta, qui la rejoint à contrecœur) ; ⭐ pour un
  membre tardif ou ponctuel (ex. C-17, Pan).

**Naruto**
- **Kage** : chef d'un village (Hokage, Kazekage…).
- **Akatsuki**
- **Jinchuriki** : porte un démon à queues.
- **Sannin**
- **ANBU**
- **Uchiha**, **Senju**, **Hyuga**, **Uzumaki**, **Otsutsuki** : membre de ce clan.

**Bleach**
- **Shinigami**
- **Capitaine** : capitaine du Gotei 13.
- **Vice-capitaine**
- **Vizard**
- **Espada**
- **Quincy**
- **Sternritter**
- **Fullbringer**

**Hunter × Hunter**
- **Hunter** : possède la licence de Hunter.
- **Zodiaque** : membre des Douze du Zodiaque.
- **Brigade Fantôme**
- **Zoldyck**
- **Fourmi-chimère**
- **Garde royal**
- **Kuruta**
- **Nen : Renforcement**, **Nen : Émission**, **Nen : Transformation**, **Nen : Manipulation**, **Nen : Matérialisation**, **Nen : Spécialisation** : type de Nen, seulement s'il est confirmé ou se déduit d'une capacité montrée ; toujours ⭐⭐⭐.

**Fairy Tail**
- **Fairy Tail**, **Sabertooth**, **Lamia Scale**, **Blue Pegasus**, **Mermaid Heel**, **Crime Sorcière**, **Phantom Lord**, **Grimoire Heart**, **Oración Seis**, **Tartaros**, **Spriggan 12** : membre (actuel ou ancien) de cette guilde ou de ce groupe. ⭐⭐⭐ si l'appartenance fait partie de l'identité du perso ; ⭐⭐ pour un membre important mais moins associé à ce groupe ; ⭐ pour un ancien membre passé brièvement.
- **Chasseur de dragons** (Dragon Slayer), **Chasseur de démons** (Devil Slayer), **Mage stellaire** (magie des esprits célestes), **Take Over**, **Magie de création** (Ice Make…) : type de magie du perso. ⭐⭐⭐ si c'est sa magie principale ; ⭐⭐ si c'est une magie secondaire qu'il utilise souvent ; ⭐ s'il ne l'utilise que rarement.

**Jujutsu Kaisen**
- **Lycée de Tokyo**, **Lycée de Kyoto** : élève, professeur ou ancien élève de cette école d'exorcisme. ⭐⭐⭐ si l'école fait partie de l'identité du perso ; ⭐⭐ pour un membre moins associé à l'école ; ⭐ pour un ancien élève qui l'a quittée.
- **Clan Zenin**, **Clan Gojo**, **Clan Kamo** : membre de ce clan d'exorcistes par le sang. ⭐⭐⭐ si le clan est au cœur de l'histoire du perso ; ⭐⭐ sinon ; ⭐ s'il en est issu sans que ça compte dans son histoire.
- **Fléau** : esprit maudit né des émotions négatives (Mahito, Jogo). ⭐⭐⭐ pour un fléau à part entière ; ⭐⭐ pour un perso à moitié fléau (Choso) ou un humain devenu fléau.
- **Exorciste** : perso qui pratique l'exorcisme (sorcier du jujutsu). ⭐⭐ pour un exorciste en activité ; ⭐ pour un perso qui a quitté le métier ou qui n'exorcise presque pas.
- **Exorciste maudit** : sorcier qui utilise son énergie occulte contre les autres, du côté des fléaux (Geto, Kenjaku). ⭐⭐⭐ si c'est son identité ; ⭐⭐ s'il l'a été un temps.
- **Réceptacle** : perso dont le corps accueille un fléau ou un autre esprit (Yuji, Megumi). ⭐⭐⭐ si c'est central dans son histoire ; ⭐⭐ sinon.
- **Extension du territoire** : le perso a déjà déployé une extension du territoire. ⭐⭐⭐ si elle est iconique (Gojo, Sukuna) ; ⭐⭐ sinon ; ⭐ pour une extension incomplète ou simple.
- **Grade spécial** : exorciste, fléau ou objet maudit de grade spécial. ⭐⭐⭐ pour tous ceux qui ont le tag.

**My Hero Academia**
- **Yuei** : élève ou professeur du lycée Yuei. ⭐⭐⭐ si le lycée fait partie de l'identité du perso ; ⭐⭐ pour un membre moins associé au lycée ; ⭐ pour un ancien élève ou un passage bref.
- **Classe 1-A** : élève ou professeur principal de la classe 1-A. ⭐⭐⭐ pour les élèves au cœur de l'histoire ; ⭐⭐ pour les autres élèves et le professeur principal.
- **Big 3** : membre des Big 3 de Yuei (Mirio, Tamaki, Nejire). ⭐⭐⭐ pour tous ceux qui ont le tag.
- **Ligue des vilains** : membre de la Ligue des vilains (et du Front de libération du paranormal qui lui succède). ⭐⭐⭐ si c'est son identité ; ⭐⭐ pour un membre moins associé ; ⭐ pour un allié ou un passage bref.
- **Huit Préceptes de la Mort** : membre de ce groupe yakuza (Overhaul). ⭐⭐⭐ pour son chef ; ⭐⭐ pour les autres membres.
- **Héros pro** : héros professionnel avec une licence. ⭐⭐⭐ si c'est central dans l'histoire du perso (ex. All Might) ; ⭐⭐ pour un héros pro en activité ; ⭐ pour un héros à la retraite ou un élève qui le devient à la fin.
- **Vilain** : perso qui utilise son pouvoir pour commettre des crimes. ⭐⭐⭐ si c'est son identité ; ⭐⭐ pour un vilain moins marquant ; ⭐ pour un ancien vilain.
- **Sans-Alter** : perso né sans Alter. ⭐⭐⭐ si c'est central dans son histoire (ex. Izuku) ; ⭐⭐ sinon.

**Tokyo Ghoul**
- **Goule** : perso né goule. ⭐⭐⭐ si être une goule est au cœur de son identité et de son histoire ; ⭐⭐ pour une goule dont ce n'est pas le trait principal ; ⭐ pour une goule qu'on voit peu en tant que telle.
- **Mi-goule** : perso à moitié goule : humain transformé (opération, Quinx) ou né d'une goule et d'un humain (goule borgne). ⭐⭐⭐ si c'est central dans son histoire (ex. Kaneki) ; ⭐⭐ sinon.
- **Anteiku** : membre ou habitué du café Anteiku (et du café :re qui lui succède). ⭐⭐⭐ si c'est son identité ; ⭐⭐ pour un membre moins associé ; ⭐ pour un passage bref.
- **Arbre Aogiri** : membre de l'organisation de goules Arbre Aogiri. ⭐⭐⭐ pour ses chefs et membres emblématiques ; ⭐⭐ pour les autres ; ⭐ pour un allié ou un passage bref.
- **CCG** : enquêteur ou membre de la Commission de contre-mesures anti-goules. ⭐⭐⭐ si c'est son identité ; ⭐⭐ pour un membre moins associé ; ⭐ pour un passage bref.
- **Quinx** : membre de l'escouade Quinx (humains dotés d'un kagune). ⭐⭐⭐ pour ses membres ; ⭐⭐ pour leur mentor.

**Demon Slayer**
- **Pourfendeur** : membre du Corps des pourfendeurs de démons. ⭐⭐⭐ si c'est son identité (Tanjiro, les Piliers) ; ⭐⭐ pour un membre moins associé au Corps ; ⭐ pour un ancien membre ou un allié proche (ex. Nezuko).
- **Pilier** : un des Piliers, les pourfendeurs les plus forts du Corps. ⭐⭐⭐ pour tous ceux qui ont le tag.
- **Lune supérieure** : démon des six Lunes supérieures de Muzan. ⭐⭐⭐ pour tous ceux qui ont le tag.
- **Lune inférieure** : démon des six Lunes inférieures de Muzan. ⭐⭐⭐ pour tous ceux qui ont le tag.
- **Marque du pourfendeur** : perso qui a éveillé la marque du pourfendeur. ⭐⭐⭐ si la marque est centrale pour lui (ex. Yoriichi, Tanjiro) ; ⭐⭐ sinon.

**Attack on Titan**
- **Bataillon d'exploration** : membre du Bataillon d'exploration. ⭐⭐⭐ si c'est son identité (ex. Livaï, Erwin) ; ⭐⭐ pour un membre moins associé au Bataillon ; ⭐ pour un passage bref ou un ancien membre.
- **Garnison** : membre de la Garnison (troupes qui gardent les murs). ⭐⭐⭐ si c'est son identité (ex. Pixis) ; ⭐⭐ pour un membre moins associé ; ⭐ pour un passage bref.
- **Brigade spéciale** : membre de la Brigade spéciale (police militaire) ou de ses escouades. ⭐⭐⭐ si c'est son identité ; ⭐⭐ pour un membre moins associé ; ⭐ pour un passage bref.
- **Guerriers de Mahr** : membre ou candidat de l'unité des Guerriers de Mahr. ⭐⭐⭐ si c'est son identité (ex. Reiner, Gabi) ; ⭐⭐ pour un membre moins associé.
- **Yeageristes** : membre ou partisan des Yeageristes. ⭐⭐⭐ pour leurs meneurs (ex. Floch, Yelena) ; ⭐⭐ pour les autres membres ; ⭐ pour un partisan bref.
- **Titan** : détenteur d'un des Neuf Titans (ou perso qui se transforme en Titan conscient). ⭐⭐⭐ si le Titan est central pour le perso (ex. Eren, Reiner) ; ⭐⭐ s'il l'a détenu moins longtemps ou si ce n'est pas son trait principal ; ⭐ pour un Titan pur ou une transformation brève.

**JoJo's Bizarre Adventure**
- **Manieur de Stand** : le perso a un Stand. ⭐⭐⭐ si son Stand est au cœur de son identité et de ses combats (ex. Jotaro, Giorno) ; ⭐⭐ s'il a un Stand mais se bat aussi beaucoup autrement (ex. Johnny avec la Rotation) ; ⭐ s'il obtient un Stand tard ou s'en sert peu.
- **Onde** : le perso maîtrise l'Onde (Hamon). ⭐⭐⭐ si c'est son pouvoir principal (ex. Jonathan, Caesar) ; ⭐⭐ s'il la maîtrise mais n'en est pas connu en premier ; ⭐ pour un usage bref.
- **Rotation** : le perso maîtrise la Rotation des Zeppeli. ⭐⭐⭐ si c'est son pouvoir principal (ex. Gyro) ; ⭐⭐ s'il l'apprend et s'en sert souvent ; ⭐ pour un usage bref.
- **Joestar** : membre de la lignée Joestar (ou porteur de la tache de naissance en étoile). ⭐⭐⭐ pour les JoJo ; ⭐⭐ pour un membre de la famille moins central ; ⭐ pour un lien de sang lointain ou inattendu.
- **Passione** : membre de la Passione. ⭐⭐⭐ si c'est son identité (ex. Bucciarati, Diavolo) ; ⭐⭐ pour un membre moins associé ; ⭐ pour un lien bref.
- **Phantom Blood**, **Battle Tendency**, **Stardust Crusaders**, **Diamond is Unbreakable**, **Golden Wind**, **Stone Ocean**, **Steel Ball Run**, **JoJolion** : la partie où le perso apparaît. ⭐⭐⭐ pour sa partie principale ; ⭐⭐ pour une autre partie où il a un rôle important ; ⭐ pour une apparition brève dans une autre partie.

**Kingdom**
- **Qin**, **Zhao**, **Wei** : le royaume que sert le perso. ⭐⭐⭐ si ce royaume fait partie de son identité (ex. Ei Sei pour Qin, Ri Boku pour Zhao) ; ⭐⭐ pour un perso au service de ce royaume sans en être une figure ; ⭐ pour un royaume servi brièvement ou par le passé.
- **Six Grands Généraux de Qin** : membre des Six Grands Généraux de Qin, anciens ou nouveaux. ⭐⭐⭐ si le titre fait son identité (ex. Ouki) ; ⭐⭐ pour un membre moins associé au titre.
- **Trois Grands Célestes de Zhao** : membre des Trois Grands Célestes de Zhao. ⭐⭐⭐ si le titre fait son identité (ex. Ri Boku, Ren Pa) ; ⭐⭐ pour un membre moins associé.
- **Quatre Rois Célestes de Wei** : membre des Quatre Rois Célestes de Ren Pa. ⭐⭐⭐ si le titre fait son identité ; ⭐⭐ pour un membre moins associé.
- **Unité Hi Shin** : membre de l'unité Hi Shin de Shin. ⭐⭐⭐ pour ses figures (ex. Shin, Kyou Kai) ; ⭐⭐ pour un membre moins central ; ⭐ pour un lien bref.
- **Tribus des montagnes** : membre d'une tribu des montagnes (peuple de Yotanwa). ⭐⭐⭐ si c'est son identité (ex. Yotanwa) ; ⭐⭐ pour un membre moins associé ; ⭐ pour une origine peu montrée.
