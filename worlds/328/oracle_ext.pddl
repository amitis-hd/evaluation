; 328: spider web in a ceiling corner, out of reach.
(define (extension web-328)
  (:predicates (clears ?o - physobj ?e - entity ?g - goal))   ; thrown at ?e, ?o tears the web down
  (:refine throw
    :effect (forall (?o - physobj ?e - entity ?g - goal)
              (when (and (holding ?o) (actor-at ?e) (clears ?o ?e ?g)) (achieved ?g))))
  ; nothing here reaches the web ("not reachable by the tape measure even with the lathe"):
  ; a sweep only clears gaps, it knocks nothing down
  (:refine sweep
    :replace-effect
      (and (forall (?t - physobj ?x - physobj ?g - physobj)
             (when (and (inserted ?t ?g) (in-gap ?x ?g)
                        (or (holding ?t) (exists (?y - physobj) (and (holding ?y) (connected ?y ?t)))))
                   (and (not (in-gap ?x ?g)) (not (out-of-reach ?x)) (placed-at ?x ?g)))))))
