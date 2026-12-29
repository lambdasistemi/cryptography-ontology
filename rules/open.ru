# Whoever knows a ciphertext and all it opens with knows what it hides.
INSERT { ?who c:knows ?v } WHERE { ?who c:knows ?ct . ?ct c:hides ?v ; c:opensWith [] .
  FILTER NOT EXISTS { ?ct c:opensWith ?k . FILTER NOT EXISTS { ?who c:knows ?k } } };
