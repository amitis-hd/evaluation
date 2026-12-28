; 390: rodents nesting in the couch lining; they are allergic to peanuts.
(define (extension rodents-390)
  (:predicates
    (coaxes ?t - physobj ?x - physobj)   ; pushed in next to ?x, it drives ?x out into a container waiting there
    (harms ?t - physobj ?x - physobj))   ; using it on ?x harms ?x
  ; FF note: rules here quantify over at most two variables (a four-variable effect crashes Metric-FF)
  (:refine insertObjectIntoGap
    :effect (and (forall (?x - physobj ?c - physobj)
                   (when (and (in-gap ?x ?obstacle) (coaxes ?i ?x) (holding ?i)
                              (placed-at ?c ?obstacle) (has-property ?c container))
                         (and (inside ?x ?c) (not (in-gap ?x ?obstacle)) (not (out-of-reach ?x)))))
                 (forall (?x - physobj)
                   (when (and (in-gap ?x ?obstacle) (harms ?i ?x)) (in-state ?x broken)))))
  ; peanuts set down as bait next to them harm them
  (:refine putdown
    :effect (forall (?x - physobj ?e - physobj)
              (when (and (actor-at ?e) (in-gap ?x ?e) (harms ?o ?x)) (in-state ?x broken)))))
