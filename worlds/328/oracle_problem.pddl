(define (problem web-328)
  (:domain everyday-oracle)
  (:objects corkboard tape-measure toy-block fan lathe shoebox web - physobj
            bedroom - location
            web-removed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at corkboard bedroom) (placed-at tape-measure bedroom) (placed-at toy-block bedroom)
    (placed-at fan bedroom) (placed-at lathe bedroom) (placed-at shoebox bedroom) (placed-at web bedroom)
    (high web)                                            ; "well above your reach"
    (has-property corkboard graspable) (has-property tape-measure graspable) (has-property toy-block graspable)
    (has-property fan graspable) (has-property shoebox graspable)
    (has-property tape-measure long) (has-property tape-measure flexible) (has-property toy-block small)
    (has-property lathe heavy) (has-property lathe supports-weight) (has-property fan electric)
    (has-property web sticky) (has-property corkboard rigid) (has-property shoebox container)
    (clears corkboard web web-removed)                    ; @hidden
    (clears shoebox web web-removed)                      ; @hidden
  )
  (:goal (achieved web-removed)))
