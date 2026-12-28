; 1607: a legible letter with an empty pen.
(define (extension letter-1607)
  (:predicates (stylus ?s - physobj) (embossed ?p - physobj) (shader ?c - physobj ?p - physobj ?g - goal))
  (:refine dab
    :effect (and (when (stylus ?o) (embossed ?s))
                 (forall (?g - goal) (when (and (shader ?o ?s ?g) (embossed ?s)) (achieved ?g))))))
