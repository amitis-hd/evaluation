; 1836: animal footprints on a path without walking on it.
(define (extension prints-1836)
  (:predicates (stamp ?s - physobj) (mounted ?p - physobj) (fresh-snow ?p - physobj) (print-goal ?p - physobj ?g - goal))
  (:refine moveTo
    :effect (forall (?p - physobj) (when (and (= ?p ?e) (fresh-snow ?p)) (in-state ?p broken))))
  (:refine poke
    :effect (when (and (stamp ?x) (in-state ?x modified) (has-property ?t long)) (mounted ?t)))
  (:refine dab
    :effect (forall (?g - goal) (when (and (mounted ?o) (print-goal ?s ?g)) (achieved ?g)))))
