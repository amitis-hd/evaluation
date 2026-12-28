(define (problem card-538)
  (:domain everyday-oracle)
  (:objects pillow butter-knife nail-polish guide-book guide-book-page brochure pencils water-bottle menu-card toilet-paper - physobj
            hotel-room - location
            card-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at hotel-room)
    (placed-at pillow hotel-room) (placed-at butter-knife hotel-room) (placed-at nail-polish hotel-room) (placed-at guide-book hotel-room) (placed-at brochure hotel-room) (placed-at pencils hotel-room) (placed-at water-bottle hotel-room) (placed-at menu-card hotel-room) (placed-at toilet-paper hotel-room)
    (part-of guide-book-page guide-book)    ; a page of the guide book
    (has-property pillow graspable) (has-property butter-knife graspable) (has-property nail-polish graspable) (has-property guide-book graspable) (has-property guide-book-page graspable) (has-property brochure graspable) (has-property pencils graspable) (has-property water-bottle graspable) (has-property menu-card graspable) (has-property toilet-paper graspable)
    (has-property guide-book-page thin) (has-property guide-book-page flexible) (has-property brochure thin) (has-property menu-card rigid)
    (has-property toilet-paper soft) (has-property toilet-paper weak) (has-property nail-polish liquid) (has-property butter-knife blunt)
    (draws-on pencils guide-book-page card-made)       ; @hidden
    (draws-on nail-polish guide-book-page card-made)   ; @hidden
  )
  (:goal (achieved card-made)))
