; 901: cleaning a dirty windshield without water or washer fluid.
(define (extension windshield-901)
  (:predicates
    (cleaner ?src - physobj)        ; poured on, it loosens the dirt
    (smears ?src - physobj)         ; poured on, it smears the glass
    (wetted ?s - physobj)
    (wipes ?w - physobj)
    (clean-goal ?s - physobj ?g - goal))
  (:refine pour
    :effect (and (when (cleaner ?src) (wetted ?dst)) (when (smears ?src) (in-state ?dst broken))))
  (:refine dab
    :effect (forall (?g - goal) (when (and (wipes ?o) (wetted ?s) (clean-goal ?s ?g)) (achieved ?g)))))
