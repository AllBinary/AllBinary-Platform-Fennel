;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.layer
(var RTSPlayerLayerInterface {})
(tset package.loaded "org.allbinary.game.layer.RTSPlayerLayerInterface" RTSPlayerLayerInterface)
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
(var GameNotificationHudCompositeInterface (require "org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHudCompositeInterface"))
(var BuildMenuCompositeInterface (require "org.allbinary.game.input.BuildMenuCompositeInterface"))
(var RTSFormInput (java_lazy "org.allbinary.game.input.form.RTSFormInput"))
(var Capital (java_lazy "org.allbinary.game.layer.capital.Capital"))
(var DestroyedEventListenerInterface (require "org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface"))
(var PlayerGameInputCompositeInterface (require "org.allbinary.game.input.PlayerGameInputCompositeInterface"))
(var TickableInterface (require "org.allbinary.game.tick.TickableInterface"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var PathFindingLayerInterface (require "org.allbinary.game.layer.PathFindingLayerInterface"))
(var PlayerOwnedRTSLayers (java_lazy "org.allbinary.game.layer.PlayerOwnedRTSLayers"))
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
(set RTSPlayerLayerInterface.__index RTSPlayerLayerInterface)
(set RTSPlayerLayerInterface.className "RTSPlayerLayerInterface")
(set RTSPlayerLayerInterface.javaClassName "org.allbinary.game.layer.RTSPlayerLayerInterface")
(setmetatable RTSPlayerLayerInterface {"__index" GameNotificationHudCompositeInterface})
(do
  (set RTSPlayerLayerInterface.java_interfaces (fn []
      [GameNotificationHudCompositeInterface BuildMenuCompositeInterface PlayerGameInputCompositeInterface DestroyedEventListenerInterface TickableInterface PathFindingLayerInterface])))
(fn RTSPlayerLayerInterface.getCapital [self]
  (error "abstract method getCapital")
  (values))
(fn RTSPlayerLayerInterface.getRTSFormInput [self]
  (error "abstract method getRTSFormInput")
  (values))
(fn RTSPlayerLayerInterface.add [self sound]
  (error "abstract method add")
  (values))
(fn RTSPlayerLayerInterface.getPlayerOwnedRTSLayers [self]
  (error "abstract method getPlayerOwnedRTSLayers")
  (values))
(fn RTSPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface [self]
  (error "abstract method implmentsArtificialIntelligenceCompositeInterface")
  (values))
RTSPlayerLayerInterface

