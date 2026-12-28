(define (problem squeak-659)
  (:domain everyday-oracle)
  (:objects soap coins superglue poker-card newspaper talc double-tape spoon floorboard - physobj
            bedroom - location
            squeak-gone - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at soap bedroom) (placed-at coins bedroom) (placed-at superglue bedroom) (placed-at poker-card bedroom) (placed-at newspaper bedroom) (placed-at talc bedroom) (placed-at double-tape bedroom) (placed-at spoon bedroom) (placed-at floorboard bedroom)
    (has-property soap graspable) (has-property coins graspable) (has-property superglue graspable) (has-property poker-card graspable) (has-property newspaper graspable) (has-property talc graspable) (has-property double-tape graspable) (has-property spoon graspable)
    (has-property superglue sticky) (has-property superglue liquid) (has-property double-tape sticky) (has-property poker-card thin)
    (has-property poker-card rigid) (has-property talc container) (has-property newspaper thin) (has-property newspaper flexible)
    (has-property floorboard has-gap) (has-property floorboard rigid)
    (has-property talc granular)         ; @stated "a bottle of talcum powder"
    (lubricates talc floorboard squeak-gone)   ; @hidden
    (shims poker-card floorboard squeak-gone)  ; @hidden
  )
  (:goal (achieved squeak-gone)))
