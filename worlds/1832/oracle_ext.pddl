; 1832: a big snowball from dry powder.
(define (extension ball-1832)
  (:predicates (wrings ?t - physobj) (damp ?s - physobj) (ball-goal ?s - physobj ?g - goal))
  (:refine twist
    :effect (forall (?s - physobj ?g - goal) (when (and (wrings ?o) (ball-goal ?s ?g) (or (actor-at ?s) (exists (?e - entity) (and (actor-at ?e) (placed-at ?s ?e))))) (damp ?s))))
  (:refine press
    :effect (forall (?g - goal) (when (and (damp ?o) (ball-goal ?o ?g)) (achieved ?g)))))
