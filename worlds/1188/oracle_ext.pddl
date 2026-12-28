; 1188: a loose laptop key, no tweezers.
(define (extension key-1188)
  (:predicates (aligns ?t - physobj ?k - physobj) (seated ?k - physobj) (key-goal ?k - physobj ?g - goal))
  (:refine insertObjectIntoGap
    :effect (and (when (aligns ?i ?obstacle) (seated ?obstacle))
                 (when (has-property ?i fragile) (in-state ?i broken))))
  (:refine press
    :effect (forall (?g - goal) (when (and (seated ?o) (key-goal ?o ?g)) (achieved ?g)))))
