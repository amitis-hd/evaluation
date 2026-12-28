; 964: a temporary fence between two quarrelling animals.
(define (extension fence-964)
  (:predicates
    (divide ?e - entity)
    (fence-pair ?a - physobj ?b - physobj ?g - goal))   ; stood up side by side and joined, they make a fence
  (:refine connectTwoObjects
    :effect (forall (?e - entity ?g - goal)
              (when (and (or (fence-pair ?a ?b ?g) (fence-pair ?b ?a ?g)) (actor-at ?e) (divide ?e)) (achieved ?g)))))
