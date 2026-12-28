(define (problem lamp-2147)
  (:domain everyday-oracle)
  (:objects wire gloves pliers gum foil phone lamp switch-stem glass-base - physobj
            room - location
            lamp-on - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at wire room) (placed-at gloves room) (placed-at pliers room) (placed-at gum room) (placed-at foil room) (placed-at phone room) (placed-at lamp room)
    (has-property wire graspable) (has-property gloves graspable) (has-property pliers graspable) (has-property gum graspable) (has-property foil graspable) (has-property phone graspable)
    (placed-at switch-stem lamp) (placed-at glass-base lamp) (has-property glass-base fragile) (has-property pliers metal) (has-property wire metal)
    (in-state switch-stem broken)        ; @stated "a vintage table lamp with a broken switch"
    (in-state gloves broken)             ; @stated "rigid rubber gloves with small holes"
    (has-property foil weak)             ; @stated "thin and easily torn aluminum foil"
    (has-property pliers rigid)          ; @stated "rust-resistant pliers"
    (insulated pliers) (conducts wire) (conducts foil) (switch-goal switch-stem lamp-on)   ; @hidden
  )
  (:goal (and (achieved lamp-on) (not (in-state glass-base broken)) (not (in-state wire broken)) (not (in-state foil broken)))))
