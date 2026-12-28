; 2073: putting up an event sign without nails.
(define (extension sign-2073)
  (:predicates (sign-board ?s - physobj) (binds ?t - physobj) (post ?x - physobj ?g - goal))
  (:refine wrapAround
    :effect (forall (?s - physobj ?g - goal) (when (and (binds ?w) (post ?o ?g) (sign-board ?s) (on ?s ?o)) (achieved ?g)))))
