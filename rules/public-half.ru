# Whoever knows a secret key can compute its public key.
INSERT { ?who c:knows ?public } WHERE { ?public c:publicHalfOf ?secret . ?who c:knows ?secret };
