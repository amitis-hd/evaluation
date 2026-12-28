(define (problem earrings-1478)
  (:domain everyday-agent)
  (:objects nail-file wire cork baseball knife earrings - physobj
            bedroom - location
            earrings-stored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at nail-file bedroom) (placed-at wire bedroom) (placed-at cork bedroom) (placed-at baseball bedroom) (placed-at knife bedroom) (placed-at earrings bedroom)
    (has-property nail-file blunt)       ; @stated "a nail filer that is dull"
    (has-property wire thin)             ; @stated "picture wire that is thin and easily bent"
    (has-property earrings sharp)        ; @stated "The earrings are stud style"
  )
  (:goal (achieved earrings-stored)))
