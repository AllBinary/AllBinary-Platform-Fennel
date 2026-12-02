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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RTSLayerHudPaintable {})
(tset package.loaded "org.allbinary.game.layer.RTSLayerHudPaintable" RTSLayerHudPaintable)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var BasicWeaponPart (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPart"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var SelectionHudPaintable (require "org.allbinary.game.layer.SelectionHudPaintable"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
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
(set RTSLayerHudPaintable.__index RTSLayerHudPaintable)
(set RTSLayerHudPaintable.className "RTSLayerHudPaintable")
(set RTSLayerHudPaintable.javaClassName "org.allbinary.game.layer.RTSLayerHudPaintable")
(setmetatable RTSLayerHudPaintable {"__index" SelectionHudPaintable})
(set RTSLayerHudPaintable.java_implements " UpdateMyFontInterface ")
(do
  (set RTSLayerHudPaintable.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn RTSLayerHudPaintable._init_fields [self]
  (set self.weaponProperties (: (StringUtil.getInstance) "getArrayInstance"))
  (set self.rtsLayer (CollidableDestroyableDamageableLayer.getNullInstance))
  (if (= self.costY nil)
    (do
      (set self.costY 0)))
  (if (= self.costY1 nil)
    (do
      (set self.costY1 0)))
  (if (= self.fontHeight nil)
    (do
      (set self.fontHeight 0))))
(fn RTSLayerHudPaintable.getInstance []
  RTSLayerHudPaintable.instance_f)
(fn RTSLayerHudPaintable._jinit [self]
  (java_super_init SelectionHudPaintable self)
  (RTSLayerHudPaintable._init_fields self)
  self)
(fn RTSLayerHudPaintable.new [...]
  (var self (setmetatable {} RTSLayerHudPaintable))
  (RTSLayerHudPaintable._jinit self ...)
  self)
(fn RTSLayerHudPaintable.updateMeasurement [self graphics]
  ((java_super SelectionHudPaintable "updateMeasurement" 1) self graphics)
  (var font (graphics:getFont))
  (set self.fontHeight (font:getHeight))
  (set self.costY1 (+ self.y (* (+ (or self.weaponProperties.n (length self.weaponProperties)) 1) self.fontHeight)))
  (if (not (pick-values 1 (AndroidUtil.isAndroid)))
    (do
      (set self.costY self.costY1))
    (do
      (set self.costY (+ self.y (* (+ (or self.weaponProperties.n (length self.weaponProperties)) 2) self.fontHeight))))))
(do
  (java_overload RTSLayerHudPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn RTSLayerHudPaintable.updateSelectionInfo [self]
  (self:setName (: (self:getRtsLayer) "getName"))
  (var partInterface (. (: (self:getRtsLayer) "getPartInterfaceArray") 1))
  (set self.weaponProperties (: (partInterface:getWeaponProperties) "toStringArray"))
  (set self.myFontProcessor self.updateMyFontProcessor))
(java_overload RTSLayerHudPaintable "updateSelectionInfo" 0)
(fn RTSLayerHudPaintable.paint [self graphics]
  ((java_super SelectionHudPaintable "paint" 1) self graphics)
  (var size (or self.weaponProperties.n (length self.weaponProperties)))
  (for [index 0 (- size 1)]
    (graphics:drawString (. self.weaponProperties (+ index 1)) self.textX (+ self.y (* (+ index 1) self.fontHeight)) 0)))
(do
  (java_overload RTSLayerHudPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn RTSLayerHudPaintable.setRtsLayer [self rtsLayer]
  (set self.rtsLayer rtsLayer))
(do
  (java_overload RTSLayerHudPaintable "setRtsLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn RTSLayerHudPaintable.getRtsLayer [self]
  self.rtsLayer)
(java_overload RTSLayerHudPaintable "getRtsLayer" 0)
(set RTSLayerHudPaintable.instance_f (RTSLayerHudPaintable.new))
RTSLayerHudPaintable

