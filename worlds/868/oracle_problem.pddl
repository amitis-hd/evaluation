(define (problem track-868)
  (:domain everyday-oracle)
  (:objects magnet hanger feather-duster rubber-duck rope yardstick track stuck-object garage-door - physobj
            garage - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garage)
    (placed-at magnet garage) (placed-at hanger garage) (placed-at feather-duster garage) (placed-at rubber-duck garage) (placed-at rope garage) (placed-at yardstick garage) (placed-at garage-door garage) (placed-at track garage-door)
    (in-gap stuck-object track) (out-of-reach stuck-object)   ; "stuck in the track. It's too far down to reach"
    (has-property magnet graspable) (has-property hanger graspable) (has-property feather-duster graspable) (has-property rubber-duck graspable) (has-property rope graspable) (has-property yardstick graspable) (has-property stuck-object graspable)
    (has-property hanger metal) (has-property hanger flexible) (has-property yardstick long) (has-property yardstick rigid) (has-property rope flexible)
    (has-property rope long) (has-property feather-duster soft) (has-property track has-gap)
    (has-property magnet magnetic)       ; @stated "a magnet"
    (has-property stuck-object small)    ; @stated "a small but solid plastic object"
    (has-property stuck-object rigid)    ; @stated "a small but solid plastic object"
    (long-enough yardstick track)        ; @hidden
    (long-enough-when-modified hanger track)   ; @hidden
    (hooks-when-modified hanger)         ; @hidden
  )
  (:goal (not (in-gap stuck-object track))))
