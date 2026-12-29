# Whoever knows everything a value is made from can compute it.
INSERT { ?who c:knows ?v } WHERE { ?who a c:Agent . ?v c:madeFrom [] .
  FILTER NOT EXISTS { ?v c:madeFrom ?x . FILTER NOT EXISTS { ?who c:knows ?x } } };
