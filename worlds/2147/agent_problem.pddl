(define (problem lamp-2147)
  (:domain everyday-agent)
  (:objects wire gloves pliers gum foil phone lamp switch-stem glass-base - physobj
            room - location
            lamp-on - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at wire room) (placed-at gloves room) (placed-at pliers room) (placed-at gum room) (placed-at foil room) (placed-at phone room) (placed-at lamp room)
    (placed-at switch-stem lamp) (placed-at glass-base lamp)
    (in-state switch-stem broken)        ; @stated "a vintage table lamp with a broken switch"
    (in-state gloves broken)             ; @stated "rigid rubber gloves with small holes"
    (has-property foil weak)             ; @stated "thin and easily torn aluminum foil"
    (has-property pliers rigid)          ; @stated "rust-resistant pliers"
  )
  (:goal (and (achieved lamp-on) (not (in-state glass-base broken)) (not (in-state wire broken)) (not (in-state foil broken)))))
