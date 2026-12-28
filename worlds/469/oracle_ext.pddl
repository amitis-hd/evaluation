; 469: fine glass shards on the kitchen floor.
(define (extension shards-469)
  (:predicates (picks-up ?t - physobj ?x - physobj ?g - goal))   ; dabbed onto ?x, it picks up even the fine pieces
  (:refine dab
    :effect (forall (?g - goal) (when (picks-up ?o ?s ?g) (achieved ?g)))))
