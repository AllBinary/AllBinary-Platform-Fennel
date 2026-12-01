;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var RTSLayer2LogHelper {})
(tset package.loaded "org.allbinary.game.layer.RTSLayer2LogHelper" RTSLayer2LogHelper)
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
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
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
(set RTSLayer2LogHelper.__index RTSLayer2LogHelper)
(set RTSLayer2LogHelper.className "RTSLayer2LogHelper")
(set RTSLayer2LogHelper.javaClassName "org.allbinary.game.layer.RTSLayer2LogHelper")
(fn RTSLayer2LogHelper._jinit [self]
  self)
(fn RTSLayer2LogHelper.new []
  (RTSLayer2LogHelper._jinit (setmetatable {} RTSLayer2LogHelper)))
(fn RTSLayer2LogHelper.getInstance []
  RTSLayer2LogHelper.instance_f)
(fn RTSLayer2LogHelper.steeringUp [self pathFindingLayerInterface] nil)
(fn RTSLayer2LogHelper.steeringFireOrStop [self pathFindingLayerInterface] nil)
(fn RTSLayer2LogHelper.buildingAbove [self pathFindingLayerInterface] nil)
(fn RTSLayer2LogHelper.buildingChaseLeft [self pathFindingLayerInterface angle] nil)
(fn RTSLayer2LogHelper.buildingChaseRight [self pathFindingLayerInterface angle] nil)
(fn RTSLayer2LogHelper.buildingDown [self pathFindingLayerInterface] nil)
(fn RTSLayer2LogHelper.buildingChaseDown [self pathFindingLayerInterface angle] nil)
(fn RTSLayer2LogHelper.buildingChaseUp [self pathFindingLayerInterface angle] nil)
(fn RTSLayer2LogHelper.buildingLeft [self] nil)
(fn RTSLayer2LogHelper.buildingRight [self] nil)
(set RTSLayer2LogHelper.instance_f (RTSLayer2LogHelper.new))
RTSLayer2LogHelper

