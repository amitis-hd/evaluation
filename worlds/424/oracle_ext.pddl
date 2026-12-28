; 424: a leaking garden hose; the hole is too large for a rubber band and a bag.
(define (extension hose-424)
  (:predicates
    (needs-cutting ?o - physobj)                   ; can only be reshaped with something sharp in the other hand
    (patch-for ?p - physobj ?o - physobj)          ; cut to a patch, it covers the hole in ?o
    (binds ?w - physobj)                           ; wrapped over a patch, it holds it tight
    (leak-goal ?o - physobj ?g - goal))
  (:refine modifyForm
    :precondition (or (not (needs-cutting ?o))
                      (exists (?s - physobj) (and (holding ?s) (has-property ?s sharp)))))
  (:refine wrapAround
    :effect (forall (?p - physobj ?g - goal)
              (when (and (binds ?w) (patch-for ?p ?o) (in-state ?p modified) (wrapped-around ?p ?o) (leak-goal ?o ?g))
                    (achieved ?g)))))
