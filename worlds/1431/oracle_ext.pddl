; 1431: a pedicure without a foot soak or foot file.
(define (extension pedi-1431)
  (:predicates (soak-liquid ?w - physobj) (basin ?t - physobj ?f - physobj) (filled ?t - physobj) (softened ?f - physobj)
               (exfoliant ?o - physobj) (exfoliated ?f - physobj) (finisher ?o - physobj ?f - physobj ?g - goal))
  (:refine pour
    :effect (forall (?f - physobj) (when (and (soak-liquid ?src) (basin ?dst ?f)) (filled ?dst))))
  (:refine press
    :effect (forall (?f - physobj) (when (and (basin ?o ?f) (filled ?o)) (softened ?f))))
  (:refine dab
    :effect (and (when (and (exfoliant ?o) (softened ?s)) (exfoliated ?s))
                 (when (has-property ?o sharp) (in-state ?s broken))
                 (forall (?g - goal) (when (and (finisher ?o ?s ?g) (exfoliated ?s)) (achieved ?g))))))
