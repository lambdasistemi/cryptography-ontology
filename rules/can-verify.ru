# Verifying takes the signature, what is signed and the public key.
INSERT { ?who c:canVerify ?s } WHERE { ?s c:signs ?v ; c:verifiesWith ?public . ?who c:knows ?s , ?v , ?public };
