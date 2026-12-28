(define (problem sweater-2150)
  (:domain everyday-oracle)
  (:objects paper-clip floss straw pen sharpie safety-pin sweater loose-thread - physobj
            room - location
            thread-secured - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at paper-clip room) (placed-at floss room) (placed-at straw room) (placed-at pen room) (placed-at sharpie room) (placed-at safety-pin room) (placed-at sweater room)
    (has-property paper-clip graspable) (has-property floss graspable) (has-property straw graspable) (has-property pen graspable) (has-property sharpie graspable) (has-property safety-pin graspable)
    (placed-at loose-thread sweater) (has-property paper-clip metal) (has-property sweater soft) (has-property floss flexible)
    (has-property paper-clip flexible)   ; @stated "a sturdy yet flexible paper clip"
    (has-property floss weak)            ; @stated "waxed dental floss that's too slippery for a knot"
    (has-property safety-pin small)      ; @stated "a tiny safety pin that's too small to be used as a needle"
    (latch-when-modified paper-clip) (thread-goal loose-thread thread-secured)   ; @hidden
  )
  (:goal (achieved thread-secured)))
