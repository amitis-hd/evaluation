; 2170: eating at a rainy picnic with no usable plates.
(define (extension plates-2170)
  (:predicates (dish ?d - physobj) (eat-goal ?f - physobj ?g - goal))
  (:refine putOn
    :effect (forall (?g - goal) (when (and (dish ?bottom) (in-state ?bottom opened) (eat-goal ?top ?g)) (achieved ?g))))
  (:refine pour
    :effect (when (has-property ?src liquid) (in-state ?src broken))))
