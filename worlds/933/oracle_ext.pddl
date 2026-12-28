; 933: a makeshift level from a marble.
(define (extension level-933)
  (:predicates
    (rolls ?m - physobj)
    (track ?t - physobj)                 ; smooth and true, a marble rolls straight in it
    (track-when-folded ?t - physobj)     ; only once folded into a V-channel
    (tilted ?s - physobj)
    (tilt-shown ?s - physobj)
    (level-goal ?s - physobj ?g - goal))
  (:refine putOn
    :effect (forall (?s - physobj)
              (when (and (rolls ?top) (on ?bottom ?s) (tilted ?s)
                         (or (track ?bottom) (and (track-when-folded ?bottom) (in-state ?bottom folded))))
                    (tilt-shown ?s))))
  (:refine press
    :effect (forall (?g - goal) (when (and (tilt-shown ?o) (level-goal ?o ?g)) (achieved ?g)))))
