; 937: grinding very hard peppercorns without a mill.
(define (extension pepper-937)
  (:predicates (crushes ?o - physobj ?x - physobj ?g - goal))   ; pressed and rolled over ?x on a hard surface, it grinds it
  (:refine dab
    :effect (forall (?b - physobj ?g - goal)
              (when (and (crushes ?o ?s ?g) (on ?s ?b) (not (= ?b ?o)) (not (holding ?b)) (has-property ?b rigid)) (achieved ?g)))))
