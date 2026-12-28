; 1316: containing and cleaning up a soup spill.
(define (extension spill-1316)
  (:predicates (dam-when-modified ?o - physobj) (dam ?o - physobj) (scoop ?o - physobj) (spill-goals ?x - physobj ?c - goal ?k - goal))
  (:refine putOn
    :effect (forall (?c - goal ?k - goal)
              (when (and (spill-goals ?bottom ?c ?k) (or (dam ?top) (and (dam-when-modified ?top) (in-state ?top modified)))) (achieved ?c))))
  (:refine dab
    :effect (forall (?c - goal ?k - goal)
              (when (and (scoop ?o) (spill-goals ?s ?c ?k) (achieved ?c)) (achieved ?k)))))
