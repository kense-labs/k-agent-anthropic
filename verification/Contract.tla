---- MODULE Contract ----
\* sync: 6c2567ac0e7bf125bfc7099e5a9213d2079e2759
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6c2567a
\* anchor accepted: verification/model.k:5@6c2567a
\* anchor post: verification/model.k:5@6c2567a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,9,10}
Observed == {8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6c2567a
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
