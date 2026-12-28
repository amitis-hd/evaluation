(define (problem bowl-368)
  (:domain everyday-agent)
  (:objects ruler broomstick pipe-cleaners pool-noodle crochet-hook crowbar lava-lamp stapler yoga-mat plastic-wrap cd-case wardrobe wardrobe-gap bowl - physobj
            bedroom - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bedroom)
    (placed-at ruler bedroom) (placed-at broomstick bedroom) (placed-at pipe-cleaners bedroom) (placed-at pool-noodle bedroom)
    (placed-at crochet-hook bedroom) (placed-at crowbar bedroom) (placed-at lava-lamp bedroom) (placed-at stapler bedroom)
    (placed-at yoga-mat bedroom) (placed-at plastic-wrap bedroom) (placed-at cd-case bedroom)
    (placed-at wardrobe bedroom) (placed-at wardrobe-gap wardrobe)
    (in-gap bowl wardrobe-gap) (out-of-reach bowl)        ; "rolled under your wardrobe"
    (has-property wardrobe heavy)         ; @stated "it's too heavy and wedged in to be moved"
    (has-property ruler flexible)         ; @stated "a flexible metal ruler"
    (has-property ruler metal)            ; @stated "a flexible metal ruler"
  )
  (:goal (holding bowl)))
