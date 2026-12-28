; 1668: an outlet box fallen into a plaster wall. The power is off at the breaker.
(define (extension outlet-1668)
  (:predicates (spreader ?k - physobj) (filler ?c - physobj) (loaded ?k - physobj) (fixer ?t - physobj) (secured ?o - physobj)
               (fix-goals ?h - physobj ?o - physobj ?g - goal))
  (:refine useTool
    :effect (forall (?h - physobj ?o - physobj ?g - goal)
              (when (and (fixer ?t) (fix-goals ?h ?o ?g) (placed-at ?o ?h)) (secured ?o))))
  (:refine dab
    :effect (and (when (and (spreader ?o) (filler ?s)) (loaded ?o))
                 (forall (?x - physobj ?g - goal) (when (and (loaded ?o) (fix-goals ?s ?x ?g) (secured ?x)) (achieved ?g))))))
