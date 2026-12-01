;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.configuration.feature
(var GameFeatureFactory {})
(tset package.loaded "org.allbinary.game.configuration.feature.GameFeatureFactory" GameFeatureFactory)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Feature (java_lazy "org.allbinary.game.configuration.feature.Feature"))
(var GameFeature (java_lazy "org.allbinary.game.configuration.feature.GameFeature"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set GameFeatureFactory.__index GameFeatureFactory)
(set GameFeatureFactory.className "GameFeatureFactory")
(set GameFeatureFactory.javaClassName "org.allbinary.game.configuration.feature.GameFeatureFactory")
(fn GameFeatureFactory._init_fields [self]
  (set self.SOUND (GameFeature.new "Sound"))
  (set self.MUSIC (GameFeature.new "Music"))
  (set self.SCREEN_SHAKE (Feature.new "Screen Shake"))
  (set self.POST_IMAGE_LOADING_MODIFICATION (Feature.new "Post Image Loading Modification (Scaling, Rotation, or Other)"))
  (set self.HEALTH_BARS (GameFeature.new "Health Bars"))
  (set self.DAMAGE_FLOATERS (GameFeature.new "Damage Floaters"))
  (set self.GAME_INPUT_LAYER_PROCESSOR (GameFeature.new "Game Input Layer Processor"))
  (set self.ARTIFICIAL_INTELLEGENCE_PROCESSOR (GameFeature.new "Artificial Intelligence Layer Processor"))
  (set self.COLLIDABLE_INTERFACE_LAYER_PROCESSOR (GameFeature.new "Collidable Interface Layer Processor"))
  (set self.TICKABLE_LAYER_PROCESSOR (GameFeature.new "Tickable Layer Processor"))
  (set self.CHEATING (GameFeature.new "Cheating"))
  (set self.DROPPED_ITEMS (GameFeature.new "Drops"))
  (set self.DROPPED_ITEMS_FROM_DEATH (GameFeature.new "Drops from Dead"))
  (set self.TEST_DESTROYED_LAYER_PROCESSOR (GameFeature.new "Destroyed Layer Processor"))
  (set self.COLLISIONS_WITH_SOURCE (GameFeature.new "Allow Collisions With Source"))
  (set self.COLLISIONS_FORCED_TWO_DIMENSIONAL (GameFeature.new "Collisions Forced Two Dimensional")))
(fn GameFeatureFactory.getInstance []
  GameFeatureFactory.instance_f)
(fn GameFeatureFactory._jinit [self]
  (GameFeatureFactory._init_fields self)
  self)
(fn GameFeatureFactory.new [...]
  (var self (setmetatable {} GameFeatureFactory))
  (GameFeatureFactory._jinit self ...)
  self)
(set GameFeatureFactory.instance_f (GameFeatureFactory.new))
GameFeatureFactory

