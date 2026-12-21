---- MODULE Contract ----
\* sync: 5bd52ee44400f31995da5607f8f0a552b8811bf4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5bd52ee
\* anchor accepted: verification/model.k:5@5bd52ee
\* anchor post: verification/model.k:5@5bd52ee
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3,5,7,9,11,13,15}
Observed == {1,3,5,7,9,11,13,15}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5bd52ee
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
