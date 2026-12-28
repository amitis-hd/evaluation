; 831: cutting a hard-crust pizza without a pizza cutter.
(define (extension pizza-831)
  (:predicates
    (scores ?t - physobj ?x - physobj)        ; poked along the crust, it cuts through it
    (crust-cut ?x - physobj)
    (slices ?t - physobj ?x - physobj ?g - goal))   ; pressed down on ?x, its rim cuts through the soft topping
  (:refine poke
    :effect (when (scores ?t ?x) (crust-cut ?x)))
  (:refine dab
    :effect (forall (?g - goal) (when (and (slices ?o ?s ?g) (crust-cut ?s)) (achieved ?g)))))
