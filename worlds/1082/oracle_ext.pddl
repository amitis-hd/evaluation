; 1082: a DIY bedside table.
(define (extension table-1082)
  (:predicates (glues ?t - physobj ?x - physobj) (tabletop ?top - physobj ?base - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?x - physobj)
              (when (and (glues ?t ?x) (or (actor-at ?x) (exists (?e - entity) (and (actor-at ?e) (placed-at ?x ?e))))) (in-state ?x steadied))))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (tabletop ?top ?bottom ?g) (in-state ?bottom steadied)) (achieved ?g)))))
