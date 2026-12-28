; 1842: feeding a dog with no bowl.
(define (extension dog-1842)
  (:predicates (dish ?d - physobj) (food ?f - physobj) (feed-goal ?g - goal))
  (:refine pour
    :effect (forall (?g - goal) (when (and (food ?src) (dish ?dst) (not (holding ?dst)) (forall (?w - physobj) (not (part-of ?dst ?w))) (feed-goal ?g)) (achieved ?g)))))
