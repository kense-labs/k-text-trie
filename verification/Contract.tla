---- MODULE Contract ----
\* sync: 015af3b1a9aa3bad00460063306b11ac0c8c7593
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@015af3b
\* anchor accepted: verification/model.k:5@015af3b
\* anchor post: verification/model.k:5@015af3b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,7,8,9,10,11}
Observed == {1,2,3,4,5,6,7,8,9,10,11}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@015af3b
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
