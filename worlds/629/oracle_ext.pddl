; 629: very thin apple slices without a mandoline.
(define (extension slice-629)
  (:predicates (slices-thin ?t - physobj ?x - physobj ?g - goal))   ; rolled across ?x on a firm surface, it cuts thin slices
  (:refine useTool
    :effect (forall (?x - physobj ?s - physobj ?g - goal)
              (when (and (slices-thin ?t ?x ?g) (on ?x ?s) (has-property ?s stable) (or (actor-at ?x) (actor-at ?s)))
                    (achieved ?g)))))
