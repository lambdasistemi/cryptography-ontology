# Cryptography, by what each thing depends on

An RDF vocabulary that says what each cryptographic value is made of and what it takes to open it, and rules that work out the rest: who can read what, who can sign as whom, and what a signature covers.

- `vocab/cryptography.ttl`: the terms. Keys and proofs are linked to the W3C [Security Vocabulary](https://w3id.org/security), which names them but does not say who can work out what.
- `rules/`: one rule a file, in SPARQL.
- `shapes/`: what a description must state, or the answers would be wrong in silence.
- `examples/`: a letter under two locks, from Alice to Bob.
- `questions/`: each question with its answer, written by hand.

`./check` works out who knows what in the example and compares the answers. `./check-can-fail` leaves out each rule and each lock in turn and expects a difference. Both need Apache Jena on the path: `nix shell nixpkgs#apache-jena -c ./check`.

## What an answer means

"Can read" means that the value follows from what somebody starts with, by these rules. "Cannot" means only that these rules do not find it: algorithms are taken as perfect, and a fact left out of a description, or a way of attack no rule tells, is not found. Guessing a password, timing, or a random number used twice are not described. It is a map of a design, not a proof of it.
