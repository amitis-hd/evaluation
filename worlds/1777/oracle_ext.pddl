; 1777: a quick party game.
(define (extension game-1777)
  (:predicates (hide-item ?k - physobj) (hideout ?b - physobj) (game-goal ?g - goal))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (hide-item ?top) (hideout ?bottom) (game-goal ?g)) (achieved ?g)))))
