---- MODULE Contract ----
\* sync: 857030f7222960d61f2c398d7f31ed73a83b1980
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@857030f
\* anchor accepted: verification/model.k:5@857030f
\* anchor post: verification/model.k:5@857030f
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6,7,8,9,10,11,12,13,14}
Observed == {3,4,5,6,7,8,9,10,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@857030f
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
