; 1310: brushing without a toothbrush or clean water.
(define (extension teeth-1310)
  (:predicates (paste ?p - physobj) (scrubber ?c - physobj) (clean-goal ?g - goal))
  (:refine wiggleHand
    :effect (forall (?c - physobj ?p - physobj ?g - goal)
              (when (and (holding ?c) (scrubber ?c) (paste ?p) (dabbed ?p ?c) (clean-goal ?g)) (achieved ?g)))))
