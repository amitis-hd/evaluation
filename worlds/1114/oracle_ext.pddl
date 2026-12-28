; 1114: stopping a pencil rolling off a smooth table.
(define (extension pencil-1114)
  (:predicates (stops-roll ?w - physobj ?p - physobj ?g - goal))   ; coiled round ?p, it gives it a bulge that will not roll
  (:refine putOn
    :effect (forall (?w - physobj ?g - goal) (when (and (stops-roll ?w ?top ?g) (wrapped-around ?w ?top) (has-property ?bottom supports-weight)) (achieved ?g)))))
