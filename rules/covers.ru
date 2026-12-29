# A signature covers what is signed, what that contains, and what a digest in it recognises.
INSERT { ?s c:covers ?v } WHERE { ?s c:signs/(c:contains|c:digestOf)* ?v };
