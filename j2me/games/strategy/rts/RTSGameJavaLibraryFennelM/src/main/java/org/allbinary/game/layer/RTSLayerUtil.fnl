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
(var RTSLayerUtil {})
(tset package.loaded "org.allbinary.game.layer.RTSLayerUtil" RTSLayerUtil)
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
(var GroupCommonFactory (java_lazy "org.allbinary.game.identification.GroupCommonFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var BasicGroupFactory (java_lazy "org.allbinary.game.identification.BasicGroupFactory"))
(var PartInterface (java_lazy "org.allbinary.game.part.PartInterface"))
(var BasicWeaponPart (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPart"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BaseRaceTrackGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var FakeLayerManager (java_lazy "org.allbinary.game.layer.FakeLayerManager"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set RTSLayerUtil.__index RTSLayerUtil)
(set RTSLayerUtil.className "RTSLayerUtil")
(set RTSLayerUtil.javaClassName "org.allbinary.game.layer.RTSLayerUtil")
(fn RTSLayerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.groupCommonFactory (GroupCommonFactory.getInstance))
  (set self.MAX_RELOAD_TIME (java_idiv (java_int (. (require "java.lang.Integer") "MAX_VALUE")) 100000)))
(fn RTSLayerUtil._jinit [self]
  (RTSLayerUtil._init_fields self)
  self)
(fn RTSLayerUtil.new []
  (RTSLayerUtil._jinit (setmetatable {} RTSLayerUtil)))
(fn RTSLayerUtil.getInstance []
  RTSLayerUtil.instance_f)
(fn RTSLayerUtil.createWeaponProperties [self weaponProperties currentLevel lastLevel]
  (var reloadTime (weaponProperties:getReloadTime))
  (if (> lastLevel currentLevel)
    (do
      (set reloadTime (+ reloadTime 50))) (< lastLevel currentLevel)
    (do
      (set reloadTime (- reloadTime 50))))
  (var newWeaponProperties (WeaponProperties.new reloadTime (weaponProperties:getTargetingTime) (: (weaponProperties:getSpeed) "getUnscaled") (* (/ (weaponProperties:getDamage) lastLevel) currentLevel) (weaponProperties:getDissipation)))
  newWeaponProperties)
(fn RTSLayerUtil.downgrade [self rtsLayer]
  (rtsLayer:setLevel (- (rtsLayer:getLevel) 1))
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (do
    (var index size)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set partInterface (. partInterfaceArray (+ index 1)))
      (partInterface:setWeaponProperties (self:createWeaponProperties (partInterface:getWeaponProperties) (rtsLayer:getLevel) (+ (rtsLayer:getLevel) 1)))))
  (rtsLayer:select)
  (values))
(fn RTSLayerUtil.upgrade [self rtsLayer]
  (rtsLayer:setLevel (+ (rtsLayer:getLevel) 1))
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (do
    (var index size)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set partInterface (. partInterfaceArray (+ index 1)))
      (partInterface:setWeaponProperties (self:createWeaponProperties (partInterface:getWeaponProperties) (rtsLayer:getLevel) (- (rtsLayer:getLevel) 1)))))
  (rtsLayer:select)
  (values))
(fn RTSLayerUtil.getCostExponential [self cost]
  (pick-values 1 (java_idiv (* (* cost cost) cost) (* cost 1000))))
(fn RTSLayerUtil.getWeaponPropertiesCost [self weaponProperties]
  (var cost (+ (+ (weaponProperties:getDamage) (weaponProperties:getRange)) (// (/ self.MAX_RELOAD_TIME (weaponProperties:getReloadTime)) (lshift 1 1))))
  (set cost (self:getCostExponential cost))
  cost)
(fn RTSLayerUtil.getCost [self rtsLayer]
  (var total 0)
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (var weaponProperties nil)
  (for [index (- size 1) 0 (- 1)]
    (set partInterface (. partInterfaceArray (+ index 1)))
    (set weaponProperties (partInterface:getWeaponProperties))
    (set total (+ total (pick-values 1 (self:getWeaponPropertiesCost weaponProperties)))))
  total)
(fn RTSLayerUtil.getDowngradeCost [self rtsLayer]
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var downgradeCost 0)
  (var partInterface nil)
  (var weaponProperties nil)
  (var downgradeWeaponCost 0)
  (var currentWeaponCost 0)
  (for [index (- size 1) 0 (- 1)]
    (set partInterface (. partInterfaceArray (+ index 1)))
    (set weaponProperties (partInterface:getWeaponProperties))
    (set downgradeWeaponCost (self:getWeaponPropertiesCost (self:createWeaponProperties weaponProperties (- (rtsLayer:getLevel) 1) (rtsLayer:getLevel))))
    (set currentWeaponCost (self:getWeaponPropertiesCost weaponProperties))
    (set downgradeCost (+ downgradeCost (- currentWeaponCost downgradeWeaponCost))))
  (set downgradeCost (java_idiv (* downgradeCost 9) 10))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Total Cost: ") "appendint" downgradeCost)) self "getDowngradeCost")
  downgradeCost)
(fn RTSLayerUtil.getUpgradeCost [self rtsLayer]
  (var upgradeCost 0)
  (var partInterfaceArray (rtsLayer:getPartInterfaceArray))
  (var size (or partInterfaceArray.n (length partInterfaceArray)))
  (var partInterface nil)
  (var weaponProperties nil)
  (var upgradedWeaponCost 0)
  (var currentWeaponCost 0)
  (for [index (- size 1) 0 (- 1)]
    (set partInterface (. partInterfaceArray (+ index 1)))
    (set weaponProperties (partInterface:getWeaponProperties))
    (set upgradedWeaponCost (self:getWeaponPropertiesCost (self:createWeaponProperties weaponProperties (+ (rtsLayer:getLevel) 1) (rtsLayer:getLevel))))
    (set currentWeaponCost (self:getWeaponPropertiesCost weaponProperties))
    (set upgradeCost (+ upgradeCost (- upgradedWeaponCost currentWeaponCost))))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Total Cost: ") "appendint" upgradeCost)) self "getUpgradeCost")
  upgradeCost)
(fn RTSLayerUtil.destroyAndClear [self list_jf]
  (var rtsLayer nil)
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (set rtsLayer (list_jf:get index))
    (rtsLayer:setDestroyed true))
  (list_jf:clear)
  (values))
(fn RTSLayerUtil.createFakeRTSLayerHashtable [self baseRaceTrackGeographicMap]
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (var layerManager (FakeLayerManager.new GameInfo.NONE))
  (layerManager:setGeographicMapInterface [baseRaceTrackGeographicMap])
  (hashtable:put AllBinaryGameLayerManager.ID layerManager)
  (hashtable:put (. (DirectionFactory.getInstance) "NAME") (. (DirectionFactory.getInstance) "LEFT"))
  (hashtable:put self.groupCommonFactory.ID (. (BasicGroupFactory.getInstance) "NONE_ARRAY"))
  hashtable)
(set RTSLayerUtil.instance_f (RTSLayerUtil.new))
RTSLayerUtil

