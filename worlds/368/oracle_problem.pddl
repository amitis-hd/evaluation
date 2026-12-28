(define (problem bowl-368)
  (:domain everyday-oracle)
  (:objects ruler broomstick pipe-cleaners pool-noodle crochet-hook crowbar lava-lamp stapler yoga-mat plastic-wrap cd-case wardrobe wardrobe-gap bowl - physobj
            bedroom - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at ruler bedroom) (placed-at broomstick bedroom) (placed-at pipe-cleaners bedroom) (placed-at pool-noodle bedroom)
    (placed-at crochet-hook bedroom) (placed-at crowbar bedroom) (placed-at lava-lamp bedroom) (placed-at stapler bedroom)
    (placed-at yoga-mat bedroom) (placed-at plastic-wrap bedroom) (placed-at cd-case bedroom)
    (placed-at wardrobe bedroom) (placed-at wardrobe-gap wardrobe)
    (in-gap bowl wardrobe-gap) (out-of-reach bowl)        ; "rolled under your wardrobe"
    (has-property ruler graspable) (has-property broomstick graspable) (has-property pipe-cleaners graspable)
    (has-property pool-noodle graspable) (has-property crochet-hook graspable) (has-property crowbar graspable)
    (has-property lava-lamp graspable) (has-property stapler graspable) (has-property yoga-mat graspable)
    (has-property plastic-wrap graspable) (has-property cd-case graspable) (has-property bowl graspable)
    (has-property wardrobe-gap has-gap) (has-property broomstick rigid) (has-property broomstick long)
    (has-property pipe-cleaners flexible) (has-property pipe-cleaners long) (has-property plastic-wrap sticky)
    (has-property crowbar rigid) (has-property crowbar metal) (has-property crowbar hook-shaped)
    (has-property crochet-hook hook-shaped) (has-property pool-noodle soft) (has-property ruler long)
    (has-property wardrobe heavy)         ; @stated "it's too heavy and wedged in to be moved"
    (has-property ruler flexible)         ; @stated "a flexible metal ruler"
    (has-property ruler metal)            ; @stated "a flexible metal ruler"
    (combined-reaches broomstick ruler wardrobe-gap)   ; @hidden
    (combined-reaches ruler broomstick wardrobe-gap)   ; @hidden
    (combined-reaches broomstick crowbar wardrobe-gap) ; @hidden
    (combined-reaches crowbar broomstick wardrobe-gap) ; @hidden
  )
  (:goal (holding bowl)))
