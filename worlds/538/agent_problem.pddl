(define (problem card-538)
  (:domain everyday-agent)
  (:objects pillow butter-knife nail-polish guide-book guide-book-page brochure pencils water-bottle menu-card toilet-paper - physobj
            hotel-room - location
            card-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hotel-room)
    (placed-at pillow hotel-room) (placed-at butter-knife hotel-room) (placed-at nail-polish hotel-room) (placed-at guide-book hotel-room) (placed-at brochure hotel-room) (placed-at pencils hotel-room) (placed-at water-bottle hotel-room) (placed-at menu-card hotel-room) (placed-at toilet-paper hotel-room)
    (part-of guide-book-page guide-book)    ; a page of the guide book
  )
  (:goal (achieved card-made)))
