; 2131: measuring 10 ft with a bent one-foot ruler.
(define (extension measure-2131)
  (:predicates (gauge ?g - physobj) (marker ?m - physobj) (paced ?s - physobj) (measure-goal ?s - physobj ?g - goal))
  (:refine dab
    :effect (when (gauge ?o) (paced ?s)))
  (:refine putdown
    :effect (forall (?s - physobj ?g - goal) (when (and (marker ?o) (paced ?s) (measure-goal ?s ?g)) (achieved ?g)))))
