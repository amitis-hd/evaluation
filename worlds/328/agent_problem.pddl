(define (problem web-328)
  (:domain everyday-agent)
  (:objects corkboard tape-measure toy-block fan lathe shoebox web - physobj
            bedroom - location
            web-removed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at corkboard bedroom) (placed-at tape-measure bedroom) (placed-at toy-block bedroom)
    (placed-at fan bedroom) (placed-at lathe bedroom) (placed-at shoebox bedroom) (placed-at web bedroom)
    (high web)                                            ; "well above your reach"
  )
  (:goal (achieved web-removed)))
