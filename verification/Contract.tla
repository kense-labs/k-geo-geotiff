---- MODULE Contract ----
\* sync: 3b73c180fc364560cd048745d3e516af8b1d2659
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3b73c18
\* anchor accepted: verification/model.k:5@3b73c18
\* anchor post: verification/model.k:5@3b73c18
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,8,9}
Observed == {2,3,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3b73c18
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
