; 899: a makeshift phone stand.
(define (extension stand-899)
  (:predicates
    (props-up ?s - physobj ?p - physobj ?g - goal)               ; ?p leaned on it stands at a viewing angle
    (props-up-when-folded ?s - physobj ?p - physobj ?g - goal))  ; only once opened and folded back into a tent
  (:refine putOn
    :effect (forall (?g - goal)
              (when (or (props-up ?bottom ?top ?g) (and (in-state ?bottom folded) (props-up-when-folded ?bottom ?top ?g)))
                    (achieved ?g)))))
