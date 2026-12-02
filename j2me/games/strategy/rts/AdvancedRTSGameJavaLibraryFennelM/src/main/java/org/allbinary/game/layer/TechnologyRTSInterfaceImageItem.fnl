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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TechnologyRTSInterfaceImageItem {})
(tset package.loaded "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem" TechnologyRTSInterfaceImageItem)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var ABCustomImageItem (require "org.allbinary.graphics.form.item.ABCustomImageItem"))
(var CharArrayFactory (java_lazy "org.allbinary.logic.java.character.CharArrayFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
(var RTSInterface (java_lazy "org.allbinary.game.layer.RTSInterface"))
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
(set TechnologyRTSInterfaceImageItem.__index TechnologyRTSInterfaceImageItem)
(set TechnologyRTSInterfaceImageItem.className "TechnologyRTSInterfaceImageItem")
(set TechnologyRTSInterfaceImageItem.javaClassName "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem")
(setmetatable TechnologyRTSInterfaceImageItem {"__index" ABCustomImageItem})
(set TechnologyRTSInterfaceImageItem.java_implements " UpdateMyFontInterface ")
(do
  (set TechnologyRTSInterfaceImageItem.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn TechnologyRTSInterfaceImageItem._init_fields [self]
  (if (= self.rtsInterface nil)
    (do
      (set self.rtsInterface nil)))
  (set self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 10000))
  (set self.LEVEL "Level")
  (set self.COST "Cost")
  (set self.DOLLAR "$")
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (set self.costString (: (CharArrayFactory.getInstance) "getZeroCharArray"))
  (if (= self.costLength nil)
    (do
      (set self.costLength 0)))
  (set self.levelString (: (CharArrayFactory.getInstance) "getZeroCharArray"))
  (if (= self.levelLength nil)
    (do
      (set self.levelLength 0)))
  (if (= self.adjustedCostLabelY nil)
    (do
      (set self.adjustedCostLabelY 0)))
  (if (= self.adjustedCostX nil)
    (do
      (set self.adjustedCostX 0)))
  (if (= self.adjustedCostY nil)
    (do
      (set self.adjustedCostY 0)))
  (if (= self.adjustedLevelX nil)
    (do
      (set self.adjustedLevelX 0)))
  (if (= self.adjustedLevelY nil)
    (do
      (set self.adjustedLevelY 0))))
(fn TechnologyRTSInterfaceImageItem._jinit [self label img layout altText basicColor rtsInterface]
  (java_super_init ABCustomImageItem self label img layout altText basicColor 0)
  (TechnologyRTSInterfaceImageItem._init_fields self)
  (set self.rtsInterface rtsInterface)
  (self:update)
  self)
(fn TechnologyRTSInterfaceImageItem.new [...]
  (var self (setmetatable {} TechnologyRTSInterfaceImageItem))
  (TechnologyRTSInterfaceImageItem._jinit self ...)
  self)
(fn TechnologyRTSInterfaceImageItem.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (var fontHeight (font:getHeight))
  (var imageHeight 0)
  (var image (self:getImage))
  (if (not (rawequal image NullImage.NULL_IMAGE))
    (do
      (set imageHeight (image:getHeight))))
  (set self.adjustedCostLabelY (- (+ (- self.yOffset) imageHeight) (* 3 fontHeight)))
  (set self.adjustedCostY (- (+ (- self.yOffset) imageHeight) (* 2 fontHeight)))
  (set self.adjustedCostX (+ 2 (* (length self.DOLLAR) (- fontHeight 1))))
  (set self.adjustedLevelY (- (+ (- self.yOffset) imageHeight) fontHeight))
  (set self.adjustedLevelX (+ 2 (* (length self.LEVEL) (- fontHeight 1))))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload TechnologyRTSInterfaceImageItem "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn TechnologyRTSInterfaceImageItem.getRtsInterface [self]
  self.rtsInterface)
(java_overload TechnologyRTSInterfaceImageItem "getRtsInterface" 0)
(fn TechnologyRTSInterfaceImageItem.update [self]
  (set self.costString (self.primitiveLongUtil:getCharArray (: (self:getRtsInterface) "getUpgradeCost")))
  (set self.levelString (self.primitiveLongUtil:getCharArray (: (self:getRtsInterface) "getLevel"))))
(java_overload TechnologyRTSInterfaceImageItem "update" 0)
(fn TechnologyRTSInterfaceImageItem.paintXY [self graphics x y]
  (self.myFontProcessor:process graphics)
  ((java_super ABCustomImageItem "paintXY" 3) self graphics x y)
  (var xa (+ x 2))
  (graphics:drawString self.COST xa (+ y self.adjustedCostLabelY) 0)
  (graphics:drawString self.DOLLAR xa (+ y self.adjustedCostY) 0)
  (graphics:drawChars self.costString 0 self.costLength (+ x self.adjustedCostX) (+ y self.adjustedCostY) 0)
  (graphics:drawString self.LEVEL xa (+ y self.adjustedLevelY) 0)
  (graphics:drawChars self.levelString 0 self.levelLength (+ x self.adjustedLevelX) (+ y self.adjustedLevelY) 0)
  (values))
(do
  (java_overload TechnologyRTSInterfaceImageItem "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
TechnologyRTSInterfaceImageItem

