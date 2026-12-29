# Whoever can solve the problem an algorithm rests on finds the secret key from the public one.
INSERT { ?who c:knows ?secret } WHERE { ?public c:publicHalfOf ?secret ; c:algorithm/c:restsOn/c:solvedBy ?capability .
  ?who c:knows ?public ; c:has ?capability };
