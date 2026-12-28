(define (problem anchor-1818)
  (:domain everyday-oracle)
  (:objects cooler towel sunglasses rope pot stones - physobj
            boat - location
            anchored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at boat)
    (placed-at cooler boat) (placed-at towel boat) (placed-at sunglasses boat) (placed-at rope boat) (placed-at pot boat) (placed-at stones boat)
    (has-property cooler graspable) (has-property towel graspable) (has-property sunglasses graspable) (has-property rope graspable) (has-property pot graspable) (has-property stones graspable)
    (has-property pot heavy) (has-property pot metal) (has-property stones heavy) (has-property rope flexible) (has-property towel flexible) (has-property towel large)
    (has-property cooler container)
    (has-property rope short)            ; @stated "an 8ft nylon rope ... The distance from the boat to the water bed is about 12ft"
    (in-state pot broken)                ; @stated "a heavy iron pot with several small holes at the base"
    (extends rope towel) (anchor-weight pot anchored)   ; @hidden
  )
  (:goal (achieved anchored)))
