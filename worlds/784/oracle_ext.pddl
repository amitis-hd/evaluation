; 784: a key lost somewhere in the sand of a playground.
(define (extension key-784)
  (:predicates
    (buried ?x - physobj ?e - entity)
    (digs-sand ?t - physobj))           ; scoops sand well
  (:refine dig
    :precondition (exists (?t - physobj) (and (holding ?t) (digs-sand ?t)))
    :effect (forall (?x - physobj ?e - entity)
              (when (and (actor-at ?e) (buried ?x ?e)) (and (not (buried ?x ?e)) (not (out-of-reach ?x)) (placed-at ?x ?e))))))
