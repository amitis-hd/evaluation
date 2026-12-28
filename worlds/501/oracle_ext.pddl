; 501: a leaking sink pipe; the hole is too large for duct tape or a zip-tie alone.
(define (extension sink-501)
  (:predicates
    (patch-for ?p - physobj ?o - physobj)   ; wrapped over the hole in ?o, it covers it
    (binds ?w - physobj)                    ; wrapped over a patch, it holds it tight
    (leak-goal ?o - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?p - physobj ?g - goal)
              (when (and (binds ?w) (patch-for ?p ?o) (wrapped-around ?p ?o) (leak-goal ?o ?g)) (achieved ?g)))))
