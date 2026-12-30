# Cryptography, by what each thing depends on

An RDF vocabulary that says what each cryptographic value is made of and what it takes to open it, and rules that work out the rest: who can read what, who can sign as whom, and what a signature covers.

- `vocab/cryptography.ttl`: the general terms. Keys and proofs are linked to the W3C [Security Vocabulary](https://w3id.org/security), which names them but does not say who can work out what.
- `vocab/groups.ttl`: groups only their members can read, as [kelgroups](https://github.com/paolino/kelgroups/blob/main/docs/docs/locked-groups.md) has them, on top of the general terms.
- `rules/`: one rule a file, in SPARQL.
- `shapes/`: what a description must state, or the answers would be wrong in silence.
- `examples/letter`: a letter under two locks, from Alice to Bob.
- `examples/newcomer`: Dora leaves a group and Carla joins it. The facts are written by hand, not read from a real history. The signature of an admin is the next action they sign, and more than half of the admins make it enough: [who signs for a newcomer's keys](https://github.com/paolino/kelgroups/blob/main/docs/docs/locked-groups.md).
- `questions/` in each example: every question with its answer, written by hand.

`./check letter` and `./check newcomer` work out who knows what and compare the answers. `./check-can-fail` leaves out each rule, makes the examples wrong in seven ways, and expects a difference each time. Both need Apache Jena, which the flake brings: `nix develop -c ./check letter`.

## What an answer means

"Can read" means that the value follows from what somebody starts with, by these rules. "Cannot" means only that these rules do not find it: algorithms are taken as perfect, and a fact left out of a description, or a way of attack no rule tells, is not found. Guessing a password, timing, or a random number used twice are not described. It is a map of a design, not a proof of it.

## Licence

Apache License 2.0, in [LICENSE](LICENSE).
