(define (problem wallpaper-1092)
  (:domain everyday-oracle)
  (:objects tongs chair-a cutting-board broom weights rubber-bands hamper wallpaper chair-b - physobj
            room far-corner - location
            cutting-place - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at room)
    (placed-at tongs room) (placed-at chair-a room) (placed-at cutting-board room) (placed-at broom room) (placed-at weights room) (placed-at rubber-bands room) (placed-at hamper room) (placed-at wallpaper room)
    (has-property tongs graspable) (has-property chair-a graspable) (has-property cutting-board graspable) (has-property broom graspable) (has-property weights graspable) (has-property rubber-bands graspable) (has-property hamper graspable) (has-property wallpaper graspable)
    (placed-at chair-b far-corner) (has-property chair-b graspable)   ; "the chairs are too distant"
    (has-property chair-a supports-weight) (has-property chair-b supports-weight) (has-property cutting-board rigid) (has-property cutting-board large)
    (has-property broom long) (has-property weights heavy) (has-property wallpaper long) (has-property wallpaper flexible)
    (cut-surface cutting-board chair-a chair-b cutting-place)   ; @hidden
  )
  (:goal (achieved cutting-place)))
