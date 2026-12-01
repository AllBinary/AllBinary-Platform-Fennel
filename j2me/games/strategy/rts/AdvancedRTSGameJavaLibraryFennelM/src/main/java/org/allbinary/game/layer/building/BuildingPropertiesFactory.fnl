;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.layer.building
(var BuildingPropertiesFactory {})
(tset package.loaded "org.allbinary.game.layer.building.BuildingPropertiesFactory" BuildingPropertiesFactory)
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
(var DamageFloaters (java_lazy "org.allbinary.game.combat.damage.DamageFloaters"))
(var PtsDamageFloaters (java_lazy "org.allbinary.game.combat.damage.PtsDamageFloaters"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var HealthBar (java_lazy "org.allbinary.game.health.HealthBar"))
(var HealthBarTwodAnimation (java_lazy "org.allbinary.game.health.HealthBarTwodAnimation"))
(var TrackingEvent (java_lazy "org.allbinary.game.tracking.TrackingEvent"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BuildingLayer (java_lazy "org.allbinary.game.layer.building.BuildingLayer"))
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
(set BuildingPropertiesFactory.__index BuildingPropertiesFactory)
(set BuildingPropertiesFactory.className "BuildingPropertiesFactory")
(set BuildingPropertiesFactory.javaClassName "org.allbinary.game.layer.building.BuildingPropertiesFactory")
(fn BuildingPropertiesFactory._init_fields [self]
  (set self.damageFloatersPaintableInterface (NullPaintable.getInstance)))
(fn BuildingPropertiesFactory._jinit [self]
  (BuildingPropertiesFactory._init_fields self)
  self)
(fn BuildingPropertiesFactory.new []
  (BuildingPropertiesFactory._jinit (setmetatable {} BuildingPropertiesFactory)))
(fn BuildingPropertiesFactory.getInstance []
  BuildingPropertiesFactory.instance_f)
(fn BuildingPropertiesFactory.getEfficiencyPerLevel [self buildingLayer]
  (+ (/ 10000 (buildingLayer:getMaxLevel)) (% 10000 (buildingLayer:getMaxLevel))))
(fn BuildingPropertiesFactory.getDamageFloaters [self buildingLayer]
  (var damageFloaters (DamageFloaters.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "DAMAGE_FLOATERS"))
    (do
      (set damageFloaters (PtsDamageFloaters.new buildingLayer))
      (set self.damageFloatersPaintableInterface damageFloaters))
    (do
      (set damageFloaters (DamageFloaters.new))))
  damageFloaters)
(fn BuildingPropertiesFactory.getHealthBar [self buildingLayer]
  (var healthBar (NullPaintable.getInstance))
  (if (: (Features.getInstance) "isFeature" (. (GameFeatureFactory.getInstance) "HEALTH_BARS"))
    (do
      (set healthBar (HealthBar.new buildingLayer (buildingLayer:getHealthInterface) (HealthBarTwodAnimation.new buildingLayer (. (BasicHudFactory.getInstance) "BOTTOMLEFT")) (- 1)))))
  healthBar)
(fn BuildingPropertiesFactory.getHashtable [self]
  (: (StdUtil.getInstance) "createHashtable"))
(fn BuildingPropertiesFactory.getTrackingEvent [self buildingLayer]
  (TrackingEvent.new buildingLayer))
(set BuildingPropertiesFactory.instance_f (BuildingPropertiesFactory.new))
BuildingPropertiesFactory

