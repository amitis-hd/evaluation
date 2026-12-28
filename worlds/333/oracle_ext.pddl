; 333: a curtain rod not locked in its bracket.
(define (extension rod-333)
  (:predicates (wedges-when-folded ?i - physobj ?gap - physobj ?g - goal))  ; folded, it shims the gap tight
  (:refine insertObjectIntoGap
    :effect (forall (?g - goal)
              (when (and (in-state ?i folded) (wedges-when-folded ?i ?obstacle ?g)) (achieved ?g)))))
