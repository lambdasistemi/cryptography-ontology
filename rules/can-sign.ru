# Whoever knows a secret key made for signing can sign as its public key.
INSERT { ?who c:canSignAs ?public } WHERE { ?public c:publicHalfOf ?secret ; c:algorithm/c:purpose c:signing . ?who c:knows ?secret };
