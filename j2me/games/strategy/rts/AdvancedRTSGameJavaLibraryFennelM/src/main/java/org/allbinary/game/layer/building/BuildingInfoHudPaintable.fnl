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
;; package org.allbinary.game.layer.building
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BuildingInfoHudPaintable {})
(tset package.loaded "org.allbinary.game.layer.building.BuildingInfoHudPaintable" BuildingInfoHudPaintable)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var NumberStringHud (require "org.allbinary.game.ag.layer.hud.basic.NumberStringHud"))
(var NumberStringHudFactory (java_lazy "org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory"))
(var SelectionHudPaintable (require "org.allbinary.game.layer.SelectionHudPaintable"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var NullPathFindingLayer (java_lazy "org.allbinary.game.layer.NullPathFindingLayer"))
(var PathFindingLayerInterface (java_lazy "org.allbinary.game.layer.PathFindingLayerInterface"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var BuildingLayer (java_lazy "org.allbinary.game.layer.building.BuildingLayer"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set BuildingInfoHudPaintable.__index BuildingInfoHudPaintable)
(set BuildingInfoHudPaintable.className "BuildingInfoHudPaintable")
(set BuildingInfoHudPaintable.javaClassName "org.allbinary.game.layer.building.BuildingInfoHudPaintable")
(setmetatable BuildingInfoHudPaintable {"__index" SelectionHudPaintable})
(var BuildingNumberHud {})
(set BuildingNumberHud.__index BuildingNumberHud)
(set BuildingNumberHud.className "BuildingNumberHud")
(set BuildingNumberHud.javaClassName "org.allbinary.game.layer.building.BuildingInfoHudPaintable$BuildingNumberHud")
(setmetatable BuildingNumberHud {"__index" NumberStringHud})
(set BuildingInfoHudPaintable.BuildingNumberHud BuildingNumberHud)
(fn BuildingNumberHud._init_fields [self]
  (if (= self.baseTextX nil)
    (do
      (set self.baseTextX 0)))
  (if (= self.baseY nil)
    (do
      (set self.baseY 0)))
  (if (= self.row nil)
    (do
      (set self.row 0)))
  (if (= self.prefixLength nil)
    (do
      (set self.prefixLength 0)))
  (if (= self.positionBeforeMeasurement nil)
    (do
      (set self.positionBeforeMeasurement false))))
(fn BuildingNumberHud._jinit [self label maximum basicHudFactory basicColor baseTextX baseY row prefixLength positionBeforeMeasurement]
  (java_super_init NumberStringHud self label maximum basicHudFactory.ABSOLUTE basicHudFactory.HORIZONTAL 0 basicColor)
  (BuildingNumberHud._init_fields self)
  (set self.baseTextX baseTextX)
  (set self.baseY baseY)
  (set self.row row)
  (set self.prefixLength prefixLength)
  (set self.positionBeforeMeasurement positionBeforeMeasurement)
  self)
(fn BuildingNumberHud.new [...]
  (var self (setmetatable {} BuildingNumberHud))
  (BuildingNumberHud._jinit self ...)
  self)
(fn BuildingNumberHud.updateMeasurement [self graphics]
  (if (not self.positionBeforeMeasurement)
    (do
      ((java_super NumberStringHud "updateMeasurement" 1) self graphics)))
  (var font (graphics:getFont))
  (set self.updateMaxWidth (+ self.baseTextX (* self.prefixLength (font:getHeight))))
  (set self.updateMaxHeight (+ self.baseY (* self.row (font:getHeight))))
  (if self.positionBeforeMeasurement
    (do
      ((java_super NumberStringHud "updateMeasurement" 1) self graphics))))
(do
  (java_overload BuildingNumberHud "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn BuildingInfoHudPaintable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.HEALTH "Health:")
  (if (= self.productivityHud nil)
    (do
      (set self.productivityHud nil)))
  (if (= self.efficiencyHud nil)
    (do
      (set self.efficiencyHud nil)))
  (if (= self.healthHud nil)
    (do
      (set self.healthHud nil)))
  (if (= self.maxHealthHud nil)
    (do
      (set self.maxHealthHud nil)))
  (set self.rtsLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
  (set self.currentHealth 0))
(fn BuildingInfoHudPaintable.getInstance []
  BuildingInfoHudPaintable.instance_f)
(fn BuildingInfoHudPaintable._jinit [self]
  (java_super_init SelectionHudPaintable self)
  (BuildingInfoHudPaintable._init_fields self)
  (var numberStringHudFactory (NumberStringHudFactory.getInstance))
  (var productivityHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
  (var efficiencyHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
  (var healthHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
  (var maxHealthHud numberStringHudFactory.NULL_NUMBER_STRING_HUD)
  (var (try_ok try_error try_value) (pcall (fn []
      (var basicHudFactory (BasicHudFactory.getInstance))
      (var basicColor (self:getBasicColorP))
      (var textX self.textX)
      (var y self.y)
      (set productivityHud (BuildingNumberHud.new "Productivity:" 999 basicHudFactory basicColor textX y 1 0 true))
      (set efficiencyHud (BuildingNumberHud.new "Efficiency:" 999 basicHudFactory basicColor textX y 2 0 false))
      (set healthHud (BuildingNumberHud.new self.HEALTH 99999 basicHudFactory basicColor textX y 3 0 true))
      (set maxHealthHud (BuildingNumberHud.new "/ " 99999 basicHudFactory basicColor textX y 3 (+ (length self.HEALTH) 1) false)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
  (set self.productivityHud productivityHud)
  (set self.efficiencyHud efficiencyHud)
  (set self.healthHud healthHud)
  (set self.maxHealthHud maxHealthHud)
  self)
(fn BuildingInfoHudPaintable.new [...]
  (var self (setmetatable {} BuildingInfoHudPaintable))
  (BuildingInfoHudPaintable._jinit self ...)
  self)
(fn BuildingInfoHudPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (var totalLength (+ (length self.HEALTH) (: (MathUtil.getInstance) "getTotalDigits" self.currentHealth)))
  (self.maxHealthHud:setX (+ self.textX (MyFontProcessor.defaultStringWidth font totalLength)))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload BuildingInfoHudPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn BuildingInfoHudPaintable.setBasicColorP [self basicColor]
  ((java_super SelectionHudPaintable "setBasicColorP" 1) self basicColor)
  (self.productivityHud:setBasicColorP basicColor)
  (self.efficiencyHud:setBasicColorP basicColor)
  (self.healthHud:setBasicColorP basicColor)
  (self.maxHealthHud:setBasicColorP basicColor)
  (values))
(do
  (java_overload BuildingInfoHudPaintable "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn BuildingInfoHudPaintable.paint [self graphics]
  ((java_super SelectionHudPaintable "paint" 1) self graphics)
  (self.myFontProcessor:process graphics)
  (self.productivityHud:paint graphics)
  (self.efficiencyHud:paint graphics)
  (self.healthHud:paint graphics)
  (self.maxHealthHud:paint graphics)
  (: (self:getAnimationInterface) "paintXY" graphics self.imageX self.y)
  (values))
(do
  (java_overload BuildingInfoHudPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn BuildingInfoHudPaintable.updateSelectionInfo [self]
  (var buildingLayer self.rtsLayer)
  (self:setName (buildingLayer:getName))
  (self:setAnimationInterface (buildingLayer:getVerticleBuildAnimationInterface))
  (: self.productivityHud "set" (buildingLayer:getProductivity))
  (: self.efficiencyHud "set" (/ (buildingLayer:getEfficiency) 100))
  (set self.currentHealth (: (buildingLayer:getHealthInterface) "getHealth"))
  (: self.healthHud "set" self.currentHealth)
  (set self.myFontProcessor self.updateMyFontProcessor)
  (: self.maxHealthHud "set" (: (buildingLayer:getHealthInterface) "getMaxHealth"))
  (values))
(java_overload BuildingInfoHudPaintable "updateSelectionInfo" 0)
(fn BuildingInfoHudPaintable.setRtsLayer [self rtsLayer]
  (set self.rtsLayer rtsLayer))
(do
  (java_overload BuildingInfoHudPaintable "setRtsLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PathFindingLayerInterface"))))))
(set BuildingInfoHudPaintable.instance_f (BuildingInfoHudPaintable.new))
BuildingInfoHudPaintable

