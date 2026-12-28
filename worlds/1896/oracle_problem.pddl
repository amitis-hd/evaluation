(define (problem row-1896)
  (:domain everyday-oracle)
  (:objects hat cardboard scissors sticks newspaper yarn seeds soil - physobj
            garden - location
            seeds-planted - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at garden)
    (placed-at hat garden) (placed-at cardboard garden) (placed-at scissors garden) (placed-at sticks garden) (placed-at newspaper garden) (placed-at yarn garden) (placed-at seeds garden) (placed-at soil garden)
    (has-property hat graspable) (has-property cardboard graspable) (has-property scissors graspable) (has-property sticks graspable) (has-property newspaper graspable) (has-property yarn graspable) (has-property seeds graspable)
    (has-property newspaper flexible) (has-property seeds small) (has-property yarn flexible)
    (has-property hat soft)              ; @stated "a straw hat that loses its shape when wet"
    (has-property cardboard weak)        ; @stated "a wet cardboard box that is sagging in the middle"
    (has-property scissors blunt)        ; @stated "scissors with blunt ends"
    (has-property sticks fragile)        ; @stated "a pile of thin sticks that are too brittle"
    (has-property yarn short)            ; @stated "The yarn is too short to reach across the garden"
    (guide-when-twisted newspaper) (row-goal soil seeds-planted)   ; @hidden
  )
  (:goal (achieved seeds-planted)))
