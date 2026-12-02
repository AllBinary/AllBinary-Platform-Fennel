;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
(var AdvancedRTSPlayerLayerInterface {})
(tset package.loaded "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface" AdvancedRTSPlayerLayerInterface)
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
(var GameType (java_lazy "org.allbinary.game.GameType"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var RTSPlayerLayerInterface (require "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var AdvancedPlayerOwnedRTSLayers (java_lazy "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers"))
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
(set AdvancedRTSPlayerLayerInterface.__index AdvancedRTSPlayerLayerInterface)
(set AdvancedRTSPlayerLayerInterface.className "AdvancedRTSPlayerLayerInterface")
(set AdvancedRTSPlayerLayerInterface.javaClassName "org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface")
(setmetatable AdvancedRTSPlayerLayerInterface {"__index" RTSPlayerLayerInterface})
(do
  (set AdvancedRTSPlayerLayerInterface.java_interfaces (fn []
      [RTSPlayerLayerInterface])))
(fn AdvancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers [self]
  (error "abstract method getAdvancedPlayerOwnedRTSLayers")
  (values))
(fn AdvancedRTSPlayerLayerInterface.isLocalPlayer [self]
  (error "abstract method isLocalPlayer")
  (values))
(fn AdvancedRTSPlayerLayerInterface.getGameType [self]
  (error "abstract method getGameType")
  (values))
(fn AdvancedRTSPlayerLayerInterface.getDecalBasicColor [self]
  (error "abstract method getDecalBasicColor")
  (values))
AdvancedRTSPlayerLayerInterface

