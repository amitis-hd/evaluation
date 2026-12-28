; 1441: a pedicure with a leaking tub.
(define (extension pedi-1441)
  (:predicates (soak-liquid ?w - physobj) (compress ?t - physobj) (soaked ?t - physobj) (softened ?f - physobj)
               (exfoliant ?o - physobj) (exfoliated ?f - physobj) (finisher ?o - physobj ?f - physobj ?g - goal))
  (:refine pour
    :effect (when (and (soak-liquid ?src) (compress ?dst)) (soaked ?dst)))
  (:refine wrapAround
    :effect (when (soaked ?w) (softened ?o)))
  (:refine dab
    :effect (and (when (and (exfoliant ?o) (softened ?s)) (exfoliated ?s))
                 (when (has-property ?o sharp) (in-state ?s broken))
                 (forall (?g - goal) (when (and (finisher ?o ?s ?g) (exfoliated ?s)) (achieved ?g))))))
