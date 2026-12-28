; 749: getting to the car in heavy rain without an umbrella.
(define (extension rain-749)
  (:predicates
    (wet)
    (outdoors ?e - entity)
    (rain-cover ?c - physobj)                  ; held over the head, it keeps the rain off (if it has no holes)
    (patches ?w - physobj ?c - physobj)
    (patched ?c - physobj))
  (:refine wrapAround
    :effect (when (patches ?w ?o) (patched ?o)))
  (:refine moveTo
    :effect (when (and (outdoors ?e)
                       (not (exists (?c - physobj)
                              (and (holding ?c) (rain-cover ?c) (or (not (in-state ?c broken)) (patched ?c))))))
                  (wet))))
