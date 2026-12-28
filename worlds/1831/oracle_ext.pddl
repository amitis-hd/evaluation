; 1831: compacting powder snow into a snowboard track.
(define (extension track-1831)
  (:predicates (compactor ?c - physobj) (track-goal ?s - physobj ?g - goal))
  (:refine dab
    :effect (forall (?g - goal) (when (and (compactor ?o) (track-goal ?s ?g)) (achieved ?g)))))
