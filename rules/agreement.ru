# One secret key and the public key of the other reach the shared secret.
INSERT { ?who c:knows ?s } WHERE { ?s c:agreedBetween ?mine , ?other . FILTER (?mine != ?other)
  ?mine c:publicHalfOf ?secret . ?who c:knows ?secret , ?other };
