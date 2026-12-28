; 1677: removing heavy rust over a large curved surface.
(define (extension rust-1677)
  (:predicates (knocks ?t - physobj) (penetrant ?p - physobj) (scrubs ?b - physobj) (scaled ?x - physobj) (soaked ?x - physobj) (rust-goal ?x - physobj ?g - goal))
  (:refine dab
    :effect (and (when (knocks ?o) (scaled ?s))
                 (when (penetrant ?o) (soaked ?s))
                 (forall (?g - goal) (when (and (scrubs ?o) (scaled ?s) (soaked ?s) (rust-goal ?s ?g)) (achieved ?g))))))
