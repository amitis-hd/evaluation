(define (problem wallpaper-1092)
  (:domain everyday-agent)
  (:objects tongs chair-a cutting-board broom weights rubber-bands hamper wallpaper chair-b - physobj
            room far-corner - location
            cutting-place - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tongs room) (placed-at chair-a room) (placed-at cutting-board room) (placed-at broom room) (placed-at weights room) (placed-at rubber-bands room) (placed-at hamper room) (placed-at wallpaper room)
    (placed-at chair-b far-corner) ; "the chairs are too distant"
  )
  (:goal (achieved cutting-place)))
