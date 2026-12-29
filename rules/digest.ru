# Whoever knows a value can compute its digest. Never the other way round.
INSERT { ?who c:knows ?d } WHERE { ?d c:digestOf ?v . ?who c:knows ?v };
