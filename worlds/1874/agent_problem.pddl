(define (problem ball-1874)
  (:domain everyday-agent)
  (:objects tube wine-bottle yoga-mat curtain-rod tweezers belt console floor ball - physobj
            living-room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at tube living-room) (placed-at wine-bottle living-room) (placed-at yoga-mat living-room) (placed-at curtain-rod living-room) (placed-at tweezers living-room) (placed-at belt living-room) (placed-at console living-room) (placed-at floor living-room)
    (in-gap ball console) (out-of-reach ball)   ; "stuck under your heavy entertainment console"
    (in-state tube broken)               ; @stated "a wrapping paper tube, but it's a bit squashed at one end"
    (has-property wine-bottle large)     ; @stated "too thick to slide under the console"
    (has-property yoga-mat rigid)        ; @stated "too rigid to bend into a tube shape small enough to fit under the console"
    (has-property curtain-rod long)      ; @stated "a curtain rod, which is too long to manipulate under the console"
    (has-property tweezers short)        ; @stated "a pair of tweezers but their reach is too short"
    (has-property belt metal)            ; @stated "a metal buckle that might scratch the floor"
  )
  (:goal (and (holding ball) (not (in-state floor broken)))))
