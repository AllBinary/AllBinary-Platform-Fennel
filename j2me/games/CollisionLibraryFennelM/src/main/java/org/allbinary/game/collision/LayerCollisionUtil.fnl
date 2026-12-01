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
;; package org.allbinary.game.collision
(var LayerCollisionUtil {})
(tset package.loaded "org.allbinary.game.collision.LayerCollisionUtil" LayerCollisionUtil)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var Collision2DProcessor (java_lazy "org.allbinary.game.collision.Collision2DProcessor"))
(var CollisionProcessor (java_lazy "org.allbinary.game.collision.CollisionProcessor"))
(var CollisionThreedProcessor (java_lazy "org.allbinary.game.collision.CollisionThreedProcessor"))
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
(set LayerCollisionUtil.__index LayerCollisionUtil)
(set LayerCollisionUtil.className "LayerCollisionUtil")
(set LayerCollisionUtil.javaClassName "org.allbinary.game.collision.LayerCollisionUtil")
(fn LayerCollisionUtil._init_fields [self]
  (if (= self.collisionProcessor nil)
    (do
      (set self.collisionProcessor nil))))
(fn LayerCollisionUtil.getInstance []
  LayerCollisionUtil.instance_f)
(fn LayerCollisionUtil._jinit [self]
  (LayerCollisionUtil._init_fields self)
  (var features (Features.getInstance))
  (var gameFeatureFactory (GameFeatureFactory.getInstance))
  (if (and (: (OpenGLFeatureUtil.getInstance) "isAnyThreed") (not (pick-values 1 (features:isFeature gameFeatureFactory.COLLISIONS_FORCED_TWO_DIMENSIONAL))))
    (do
      (set self.collisionProcessor (CollisionThreedProcessor.new)))
    (do
      (set self.collisionProcessor (Collision2DProcessor.new))))
  self)
(fn LayerCollisionUtil.new [...]
  (var self (setmetatable {} LayerCollisionUtil))
  (LayerCollisionUtil._jinit self ...)
  self)
(fn LayerCollisionUtil.isCollision [self myLayer myLayer2]
  (self.collisionProcessor:isCollision myLayer myLayer2))
(set LayerCollisionUtil.instance_f (LayerCollisionUtil.new))
LayerCollisionUtil

