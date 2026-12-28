; 2147: turning on a lamp with a broken switch, safely.
(define (extension lamp-2147)
  (:predicates (insulated ?t - physobj) (conducts ?c - physobj) (switch-goal ?s - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?s - physobj ?g - goal) (when (and (insulated ?t) (actor-at ?s) (switch-goal ?s ?g)) (achieved ?g))))
  (:refine wrapAround
    :effect (when (conducts ?w) (in-state ?w broken)))
  (:refine dab
    :effect (when (has-property ?s fragile) (in-state ?s broken))))
