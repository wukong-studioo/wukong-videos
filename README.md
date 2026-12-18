# wukong-videos
Vidéos publiques de la série « Wukong le Roi Singe » (hébergement pour la publication YouTube automatique).
`file-attente.json` = file de publication YouTube, dans l'ordre. Champs : fichier, titre, description, tags, statut
(`a_publier` / `publie`), video_id et date une fois publié. Une seule vidéo publiée par jour (limite Windsor gratuit).
`idees-spectateurs.json` = idées/villes demandées en commentaire (TikTok + YouTube) avec leurs likes. La tâche de fabrication
prend l'idée « a_faire » la plus likée pour le prochain épisode (si elle colle à la série). Statuts : a_faire / fait (ép. N) / répondu / écartée.
`commentaires-repondus.json` = ids des commentaires auxquels le compte a déjà répondu (pour ne jamais répondre deux fois).
