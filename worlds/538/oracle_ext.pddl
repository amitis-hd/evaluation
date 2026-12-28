; 538: a birthday card from what is in a hotel room.
(define (extension card-538)
  (:predicates (draws-on ?t - physobj ?c - physobj ?g - goal))   ; used on a folded ?c held in the other hand, it makes a card
  (:refine useTool
    :effect (forall (?c - physobj ?g - goal)
              (when (and (draws-on ?t ?c ?g) (holding ?c) (in-state ?c folded)) (achieved ?g)))))
