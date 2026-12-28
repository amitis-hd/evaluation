; 632: skinning tomatoes without blanching them.
(define (extension tomato-632)
  (:predicates
    (blisters ?heat - physobj ?x - physobj)   ; ?x set on it is heated until the skin splits
    (skin-loose ?x - physobj)
    (skin-goal ?x - physobj ?g - goal))
  (:refine putOn
    :effect (when (blisters ?bottom ?top) (skin-loose ?top)))
  (:refine modifyForm
    :effect (forall (?g - goal) (when (and (skin-loose ?o) (skin-goal ?o ?g)) (achieved ?g)))))
