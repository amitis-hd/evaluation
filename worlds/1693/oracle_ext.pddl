; 1693: a steam bath without a steamer tray. Water is in the pot.
(define (extension steam-1693)
  (:predicates (rack ?r - physobj) (rack-when-modified ?r - physobj) (racked ?p - physobj) (lid-of ?l - physobj) (steam-goal ?p - physobj ?g - goal))
  (:refine putOn
    :effect (and (when (or (rack ?top) (and (rack-when-modified ?top) (in-state ?top modified))) (racked ?bottom))
                 (forall (?g - goal) (when (and (lid-of ?top) (racked ?bottom) (steam-goal ?bottom ?g)) (achieved ?g))))))
