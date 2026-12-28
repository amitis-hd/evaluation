; 960: moving a hay bale into the barn without a wheelbarrow.
(define (extension hay-960)
  (:predicates (drags ?b - physobj ?x - physobj))   ; wrapped round ?x and pulled, ?b drags it along
  (:refine moveTo
    :effect (forall (?b - physobj ?x - physobj ?f - entity)
              (when (and (holding ?b) (drags ?b ?x) (wrapped-around ?b ?x) (placed-at ?x ?f) (not (= ?f ?e)))
                    (and (not (placed-at ?x ?f)) (placed-at ?x ?e))))))
