# Whoever knows a message knows what it contains.
INSERT { ?who c:knows ?part } WHERE { ?who c:knows ?m . ?m c:contains ?part };
