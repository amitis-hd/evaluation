(define (problem ball-1874)
  (:domain everyday-oracle)
  (:objects tube wine-bottle yoga-mat curtain-rod tweezers belt console floor ball - physobj
            living-room - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at living-room)
    (placed-at tube living-room) (placed-at wine-bottle living-room) (placed-at yoga-mat living-room) (placed-at curtain-rod living-room) (placed-at tweezers living-room) (placed-at belt living-room) (placed-at console living-room) (placed-at floor living-room)
    (has-property tube graspable) (has-property wine-bottle graspable) (has-property yoga-mat graspable) (has-property curtain-rod graspable) (has-property tweezers graspable) (has-property belt graspable)
    (in-gap ball console) (out-of-reach ball)   ; "stuck under your heavy entertainment console"
    (has-property ball graspable) (has-property ball small) (has-property console has-gap) (has-property console heavy) (has-property tube long) (has-property belt flexible)
    (in-state tube broken)               ; @stated "a wrapping paper tube, but it's a bit squashed at one end"
    (has-property wine-bottle large)     ; @stated "too thick to slide under the console"
    (has-property yoga-mat rigid)        ; @stated "too rigid to bend into a tube shape small enough to fit under the console"
    (has-property curtain-rod long)      ; @stated "a curtain rod, which is too long to manipulate under the console"
    (has-property tweezers short)        ; @stated "a pair of tweezers but their reach is too short"
    (has-property belt metal)            ; @stated "a metal buckle that might scratch the floor"
    (fits-gap tube console) (fits-gap belt console) (scratches belt floor)   ; @hidden
  )
  (:goal (and (holding ball) (not (in-state floor broken)))))
