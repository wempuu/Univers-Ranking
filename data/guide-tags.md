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
- Environ **5 tags ⭐⭐⭐** par perso, hors catégorie Univers (voir la règle CONSEIL plus bas).
- **10 tags maximum par catégorie** : garder les plus iconiques.
- Un tag partagé par **tout un groupe** n'est pas ⭐⭐⭐ pour chacun (ex. le tatouage d'araignée de la
  Brigade Fantôme = ⭐⭐). « Groupe » veut dire ici uniquement un groupe qui a son propre tag dans la
  catégorie Univers (Brigade Fantôme, Akatsuki, Espada, Sternritter, un équipage de One Piece…).

---

## 2. Règles fixes (vérifiées automatiquement)

Une règle par ligne, dans un format que le script sait lire. Les noms de persos et de tags doivent être
écrits **exactement** comme dans les données. Pour ajouter une exception à une règle : `(sauf : Nom, Nom)`.

Formats :
- `INTERDIT : TagA + TagB` : un perso ne peut pas avoir les deux.
- `MAX ⭐⭐ : Tag` : ce tag n'est jamais ⭐⭐⭐.
- `⭐⭐⭐ RÉSERVÉ : Tag → Nom, Nom` : seuls ces persos peuvent l'avoir en ⭐⭐⭐.
- `SI TagA : TagB MAX ⭐` (ou `MAX ⭐⭐`) : quand le perso a TagA, TagB ne dépasse pas cette rareté.
- `JAMAIS : Tag → Nom, Nom` : ces persos ne doivent pas avoir ce tag.
- `RÉSERVÉ DANS Manga : Tag → Nom, Nom` : dans ce manga, seuls ces persos ont ce tag.
- `OBLIGATOIRE : au moins 1 tag Catégorie` (une ligne par catégorie : chaque perso a au moins un tag dans
  chaque catégorie, sauf Univers).
- `CONSEIL : …` : simple avertissement, jamais bloquant.

### Règles

- INTERDIT : Armes à distance + Armes à feu
- INTERDIT : Femme + Cheveux longs
- INTERDIT : Animal anthropomorphe + Non-humain
- INTERDIT : Ennemi devenu allié + Antagoniste
- INTERDIT : Protagoniste + Allié
- INTERDIT : Akatsuki + Cape
- SI Âgé : Cheveux gris / blancs MAX ⭐ (sauf : King, Imu)
- MAX ⭐⭐ : Cheveux blonds
- ⭐⭐⭐ RÉSERVÉ : Grand → Kaido, Jack, Charlotte Linlin (Big Mom), Charlotte Smoothie, Shirahoshi, Loki, Shenron, Kurama (Kyubi), Yammy Llargo, Gerard Valkyrie
- ⭐⭐⭐ RÉSERVÉ : Prothèse / Membre manquant → Shanks, Eustass Kid, Sasuke Uchiha, A (Raikage)
- ⭐⭐⭐ RÉSERVÉ : Pirate → Monkey D. Luffy, Gol D. Roger, Marshall D. Teach (Barbe Noire), Baggy, Shiki
- ⭐⭐⭐ RÉSERVÉ : Leader → Monkey D. Luffy, Gol D. Roger, Imu, Sakazuki (Akainu), Sengoku, Monkey D. Dragon, Freezer, Tsunade, Minato Namikaze, Hiruzen Sarutobi, Hashirama Senju, Tobirama Senju, Pain (Nagato), Gaara, A (Raikage), Genryusai Yamamoto, Yhwach, Isaac Netero, Chrollo Lucilfer
- ⭐⭐⭐ RÉSERVÉ : Épée → Roronoa Zoro, Dracule Mihawk, Shiryu, Saint Figarland Shamrock, Tashigi, Kozuki Oden
- ⭐⭐⭐ RÉSERVÉ : Orphelin → Nico Robin, Naruto Uzumaki
- ⭐⭐⭐ RÉSERVÉ : Combat à mains nues → Sakura Haruno
- ⭐⭐⭐ RÉSERVÉ : Antagoniste → Marshall D. Teach (Barbe Noire), Donquixote Doflamingo, Imu, Freezer, Cell, Janemba, Cooler, Madara Uchiha, Sosuke Aizen
- JAMAIS : Fusion → Son Goku, Vegeta, Son Goten, Trunks, Caulifla, Kale
- JAMAIS : Extraterrestre → Son Gohan, Trunks, Son Goten, Piccolo, Hagoromo Otsutsuki
- RÉSERVÉ DANS Bleach : Cape → Yhwach
- OBLIGATOIRE : au moins 1 tag Physique
- OBLIGATOIRE : au moins 1 tag Rôle
- OBLIGATOIRE : au moins 1 tag Combat
- OBLIGATOIRE : au moins 1 tag Caractère
- CONSEIL : 5 tags ⭐⭐⭐ maximum hors Univers (sauf : persos qui ont Protagoniste, Deutéragoniste, Tritagoniste ou Antagoniste ⭐⭐⭐)

Règles déjà appliquées par les outils (rappel, pas besoin de les vérifier) : 10 tags maximum par
catégorie ; un tag n'existe que dans une seule catégorie ; les tags d'un perso sont rangés dans l'ordre
de la liste.

---

## 3. Définitions

Format : **Tag** : définition. Repères de rareté et exemples quand c'est utile.
Les tags des catégories Physique, Rôle, Combat et Caractère sont **génériques** (valables pour toutes les
séries) ; seuls ceux de la catégorie Univers sont propres à une série.

### Physique

- **Femme** : personnage féminin (il n'y a pas de tag Homme). ⭐ en général ; ⭐⭐ si la féminité est au cœur du perso.
- **Enfant** : enfant pendant la partie de l'histoire retenue. ⭐⭐⭐ si c'est ce qui le définit (Pan, Goten).
- **Âgé** : vieillard. ⭐⭐⭐ pour les maîtres âgés emblématiques (Tortue Géniale, Netero).
- **Grand** : nettement plus grand qu'un humain. ⭐⭐⭐ seulement à partir de la taille d'une maison (≈ 7 m : Big Mom, Kaido, Kurama).
- **Petit** : nettement plus petit qu'un humain adulte (sans être un enfant).
- **Musclé** : carrure musclée qui se remarque. ⭐⭐⭐ si c'est son image (Jiren).
- **Corpulent** : gros, rond.
- **Cheveux longs** : cheveux longs marquants, pour les hommes. Jamais pour les femmes (voir règles), sauf cas spéciaux.
- **Chauve** : crâne rasé ou chauve.
- **Cheveux blonds** : ⭐⭐ maximum. Les cheveux noirs ou bruns n'ont pas de tag.
- **Cheveux rouges** : rouge vif.
- **Cheveux roux** : orange (comme Nami).
- **Cheveux gris / blancs** : ⭐ pour les persos âgés, ⭐⭐ pour les plus jeunes dont c'est la couleur naturelle.
- **Cheveux verts**
- **Cheveux bleus**
- **Cheveux roses**
- **Cheveux violets**
- **Cheveux colorés** : trois couleurs ou plus.
- **Barbu**
- **Moustachu**
- **Lunettes** : lunettes de vue ou de soleil portées en permanence.
- **Cicatrice** : cicatrice visible et connue (Zoro, Yamcha).
- **Borgne** : a perdu un œil ou en cache un en permanence.
- **Tatoué** : tatouage visible. Tatouage commun à tout un groupe = ⭐⭐ (Brigade Fantôme) ; numéros des Espada = ⭐.
- **Bijoux / Piercings** : boucles d'oreilles, bagues ou bijoux marquants (Potaras, bagues de l'Akatsuki).
- **Ailes**
- **Cornes**
- **Queue**
- **Non-humain** : n'est pas humain (extraterrestre, démon, créature…). Pas pour les persos qui ont Animal anthropomorphe.
- **Animal anthropomorphe** : animal qui parle et vit comme un humain (Chopper, Beerus, Oolong).
- **Démon** : démon ou créature démoniaque.
- **Cyborg / Robot** : corps mécanique en tout ou partie (C-16, Franky).
- **Squelette** : (Brook).
- **Couvre-chef** : chapeau, bandana ou casque porté en permanence. ⭐⭐⭐ si c'est son signe distinctif (Luffy).
- **Masque**
- **Cape**
- **Uniforme militaire** : uniforme d'une armée ou d'une organisation (Marine, Sternritter = ⭐).
- **Yeux spéciaux** : yeux d'aspect inhabituel. Pour un pouvoir lié aux yeux, voir Pouvoir oculaire (Combat).
- **Prothèse / Membre manquant** : ⭐⭐⭐ seulement pour un bras ou une jambe entière perdue (Shanks, Kid) ; ⭐⭐ pour moins (main de Crocodile).
- **Tenue traditionnelle** : kimono, tenue chinoise ou habit traditionnel.
- **Peau colorée** : peau d'une couleur non humaine (bleue, verte, violette…).
- **Fumeur** : cigarette, cigare ou pipe en permanence.
- **Homme-poisson** : (Jinbe, Arlong).
- **Aveugle**
- **Maquillage** : maquillage marquant (Hisoka, Baggy).
- **Costume** : costume-cravate ou tenue de majordome (Sanji, Gotoh).
- **Nez remarquable** : nez qui le caractérise (Usopp, Baggy).

### Rôle

- **Protagoniste** : héros principal de sa série. Ne prend pas Allié.
- **Deutéragoniste** : second personnage principal (Sasuke).
- **Tritagoniste** : troisième personnage principal.
- **Antagoniste** : ennemi du héros. ⭐⭐⭐ réservé aux grands méchants (liste dans les règles). Un perso qui a Ennemi devenu allié ne le garde pas.
- **Allié** : aide le héros sans être le héros.
- **Rival** : rival déclaré du héros ou d'un autre perso.
- **Leader** : dirige un groupe. ⭐⭐⭐ seulement pour les chefs d'une très grande organisation (empereurs, Kage, chefs d'armée), sinon ⭐⭐ au plus.
- **Bras droit** : second d'un chef.
- **Maître / Mentor** : forme ou guide d'autres persos.
- **Élève** : apprend auprès d'un maître.
- **Médecin**
- **Assassin** : tue sur contrat ou par métier (famille Zoldyck).
- **Soldat** : membre d'une armée.
- **Chef militaire** : commande une armée (amiraux, Yamamoto). Les capitaines du Gotei 13 ne l'ont pas.
- **Roi / Reine**
- **Héritier / Héritière** : héritier d'un trône, d'un clan ou d'une famille importante.
- **Espion**
- **Criminel** : hors-la-loi. Les membres de la Brigade Fantôme, de l'Akatsuki et de Baroque Works l'ont en ⭐⭐ (leurs chefs gardent leur rareté).
- **Prisonnier** : est ou a été emprisonné de façon marquante.
- **Gardien** : protège un lieu, un peuple ou un ordre.
- **Scientifique**
- **Marchand**
- **Religieux** : prêtre, moine ou chef d'un culte.
- **Traître** : a trahi les siens.
- **Conseiller** : conseille un dirigeant (Doyens, Grand Prêtre).
- **Cuisinier**
- **Musicien**
- **Navigateur**
- **Orphelin** : ⭐⭐ en général ; ⭐⭐⭐ réservé (liste dans les règles).
- **Esclave / Opprimé**
- **Révolutionnaire**
- **Fugitif** : poursuivi ou en fuite.
- **Ennemi devenu allié** : d'abord ennemi, puis allié du héros. Ne garde pas Antagoniste.
- **Dieu / Divinité**
- **Mascotte** : petit compagnon comique ou mignon.
- **Clown** : bouffon ou clown (Baggy, Hisoka).
- **Samouraï**
- **Parent** : son rôle de père ou de mère compte dans l'histoire.
- **Frère / Soeur** : son lien de fratrie compte dans l'histoire (Champa et Beerus = ⭐⭐⭐).
- **Sniper** : tireur d'élite.
- **Noble**
- **Noble déchu**
- **Garde du corps** : protège une personne ; couvre aussi les serviteurs (Gotoh ⭐⭐⭐).
- **Organisation** : membre d'un groupe organisé (Brigade Fantôme et Akatsuki ⭐⭐⭐ ; Baroque Works, Red Ribbon, Armée de Freezer ⭐⭐ ou ⭐ selon le rôle).
- **Ninja** : tous les shinobis de Naruto ⭐⭐ ; Hanzo ⭐⭐⭐.
- **Ermite / Sage** : vit retiré, détient une sagesse ou un savoir ancien.
- **Mafia / Pègre** : lié au crime organisé.
- **Extraterrestre** : né sur une autre planète. Un perso né sur Terre ne l'a pas, même avec des parents extraterrestres ; né ailleurs mais élevé sur Terre = ⭐ (Goku). Les dieux et Kaio ne l'ont pas.
- **Fusion** : résultat d'une fusion (Gotenks, Vegeto ⭐⭐⭐) ou perso qui a fusionné en cours d'histoire (Piccolo ⭐⭐). Pas pour les simples composants (Goku, Vegeta, Goten, Trunks).

### Combat

- **Combat à mains nues** : se bat surtout avec les poings. ⭐⭐ au plus (sauf Sakura).
- **Arts martiaux** : maîtrise un art martial ou une école de combat.
- **Épée** : épée occidentale ou sabre. ⭐⭐ au plus, sauf les grands sabreurs (liste dans les règles).
- **Katana**
- **Arme Tranchante** : autre arme coupante (couteau, faux, griffes, lame d'énergie).
- **Armes à feu** : pistolet, fusil, canon. Jamais avec Armes à distance.
- **Armes à distance** : arc, lance-pierre, projectiles. Jamais avec Armes à feu.
- **Arme contondante** : massue, poing américain…
- **Magie**
- **Manipulation mentale** : contrôle l'esprit des autres.
- **Télékinésie**
- **Téléportation**
- **Illusion**
- **Invocation** : appelle des créatures ou des objets.
- **Transformation** : change de forme pour gagner en puissance (Super Saiyan, résurrection).
- **Régénération** : se soigne soi-même. Pour soigner les autres, voir Soin.
- **Vol** : vole par lui-même.
- **Invisibilité**
- **Poison**
- **Contrôle du feu**
- **Contrôle de l'eau**
- **Contrôle de la glace**
- **Contrôle de la foudre**
- **Contrôle du vent**
- **Contrôle des ténèbres**
- **Contrôle de la lumière**
- **Contrôle du temps**
- **Contrôle de l'espace**
- **Barrière / Bouclier**
- **Absorption d'énergie**
- **Contrôle des animaux**
- **Prémonition** : voit l'avenir.
- **Clones**
- **Explosions**
- **Contrôle de la gravité**
- **Contrôle du son**
- **Fils / Chaînes**
- **Pouvoir élastique**
- **Scellement** : enferme ou scelle des êtres ou des pouvoirs.
- **Pouvoir draconique**
- **Manipulation corporelle** : modifie son corps (étirement, division, absorption de formes).
- **Arme perçante** : lance, trident…
- **Pouvoir démoniaque**
- **Contrôle de la météo**
- **Contrôle des plantes**
- **Contrôle du sable**
- **Combat aux jambes** : se bat surtout avec les pieds (Sanji).
- **Laser** : rayons ou boules d'énergie (ki).
- **Pouvoir musical**
- **Magnétisme**
- **Pouvoir divin** : pouvoir réservé aux dieux (destruction, création).
- **Bâton**
- **Marteau**
- **Pétrification**
- **Pouvoir Romantique**
- **Chronomorphose** : change l'âge ou fait vieillir.
- **Métamorphose** : prend l'apparence d'autres êtres.
- **Super-force**
- **Séisme**
- **Super-vitesse**
- **Durabilité** : encaisse énormément.
- **Battle IQ** : intelligence au combat.
- **Manipulation des âmes**
- **Pouvoir culinaire**
- **Peur** : inspire ou manipule la peur.
- **Onde de choc**
- **Contrôle de la fumée**
- **Pouvoir animal** : pouvoirs tirés d'un animal (fruit Zoan, Mink).
- **Copie** : copie les techniques des autres (Kakashi, Chrollo ⭐⭐⭐).
- **Pouvoir oculaire** : pouvoir lié aux yeux (Sharingan, Byakugan, Rinnegan, yeux écarlates de Kurapika).
- **Soin** : soigne les autres (Orihime, Sakura, Dendé).
- **Pièges / Ruses**
- **Fantômes / Esprits**
- **Contrôle de la terre** : manipule la roche et le sol (Doton).

### Caractère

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
- **Manipulateur** : manipule les gens (Doflamingo). Pour un pouvoir psychique, voir Manipulation mentale (Combat).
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
- **Charismatique**
- **Mystérieux**
- **Solitaire**
- **Protecteur**
- **Pessimiste**
- **Optimiste**
- **Perfectionniste**
- **Vengeur**
- **Excentrique**
- **Froid**
- **Romantique**
- **Pervers**
- **Fêtard** : aime faire la fête et boire.
- **Provocateur**
- **Nonchalant**
- **Cupide** : aime l'argent ou les trésors (Nami).
- **Travailleur** : s'entraîne beaucoup (Rock Lee, Might Guy).
- **Blagueur**
- **Fanatique** : dévotion aveugle à une cause ou à une personne.

### Univers

Seule catégorie où les tags propres à une série sont autorisés.

**One Piece**
- **Pirate** : membre d'un équipage pirate. ⭐⭐ en général ; ⭐⭐⭐ réservé (liste dans les règles).
- **Empereur** : un des quatre Empereurs (One Piece uniquement).
- **Corsaire** : ancien ou actuel Grand Corsaire.
- **Amiral**
- **Chevalier divin**
- **Logia** : fruit du démon de type Logia (fruits canon seulement) ; ⭐⭐⭐ pour les maîtres d'un élément.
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
- **Nen : Renforcement**, **Nen : Émission**, **Nen : Transformation**, **Nen : Manipulation**, **Nen : Matérialisation**, **Nen : Spécialisation** : type de Nen, seulement s'il est confirmé ou se déduit d'une capacité montrée.
