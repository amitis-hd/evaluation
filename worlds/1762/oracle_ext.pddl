; 1762: labelling cardboard boxes without a marker.
(define (extension label-1762)
  (:predicates (writer ?p - physobj) (plain ?s - physobj) (label-goal ?s - physobj ?g - goal))
  (:refine dab
    :effect (forall (?g - goal) (when (and (writer ?o) (plain ?s) (label-goal ?s ?g)) (achieved ?g)))))
