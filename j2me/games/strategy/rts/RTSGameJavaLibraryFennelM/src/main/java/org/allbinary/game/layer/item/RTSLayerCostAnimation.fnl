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
;; package org.allbinary.game.layer.item
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RTSLayerCostAnimation {})
(tset package.loaded "org.allbinary.game.layer.item.RTSLayerCostAnimation" RTSLayerCostAnimation)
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
(var CostLayerInterfaceFactoryInterface (java_lazy "org.allbinary.game.layer.CostLayerInterfaceFactoryInterface"))
(var TechEventListenerInterface (java_lazy "org.allbinary.game.rts.technology.event.TechEventListenerInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Animation (require "org.allbinary.animation.Animation"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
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
(set RTSLayerCostAnimation.__index RTSLayerCostAnimation)
(set RTSLayerCostAnimation.className "RTSLayerCostAnimation")
(set RTSLayerCostAnimation.javaClassName "org.allbinary.game.layer.item.RTSLayerCostAnimation")
(setmetatable RTSLayerCostAnimation {"__index" Animation})
(set RTSLayerCostAnimation.java_implements " TechEventListenerInterface UpdateMyFontInterface ")
(do
  (set RTSLayerCostAnimation.java_interfaces (fn []
      [TechEventListenerInterface UpdateMyFontInterface])))
(fn RTSLayerCostAnimation._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 10000))
  (set self.DOLLAR "$")
  (if (= self.image nil)
    (do
      (set self.image nil)))
  (if (= self.layerInterfaceFactoryInterface nil)
    (do
      (set self.layerInterfaceFactoryInterface nil)))
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (set self.costString (. (NullUtil.getInstance) "NULL_CHAR_ARRAY"))
  (if (= self.len nil)
    (do
      (set self.len 0)))
  (if (= self.adjustedCostX nil)
    (do
      (set self.adjustedCostX 0)))
  (set self.fontHeight 0))
(fn RTSLayerCostAnimation._jinit [self image layerInterfaceFactoryInterface]
  (java_super_init Animation self)
  (RTSLayerCostAnimation._init_fields self)
  (set self.image image)
  (set self.layerInterfaceFactoryInterface layerInterfaceFactoryInterface)
  (self:update)
  self)
(fn RTSLayerCostAnimation.new [...]
  (var self (setmetatable {} RTSLayerCostAnimation))
  (RTSLayerCostAnimation._jinit self ...)
  self)
(fn RTSLayerCostAnimation.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.fontHeight (font:getHeight))
  (set self.adjustedCostX (font:stringWidth self.DOLLAR))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload RTSLayerCostAnimation "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn RTSLayerCostAnimation.onEvent [self event]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload RTSLayerCostAnimation "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn RTSLayerCostAnimation.onTechEvent [self event]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:update)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self "onTechEvent" e))))
(do
  (java_overload RTSLayerCostAnimation "onTechEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn RTSLayerCostAnimation.update [self]
  (set self.len 0)
  (set self.costString (self.primitiveLongUtil:getCharArray (self.layerInterfaceFactoryInterface:getCost)))
  (set self.len (self.primitiveLongUtil:getCurrentTotalDigits)))
(java_overload RTSLayerCostAnimation "update" 0)
(fn RTSLayerCostAnimation.paintXY [self graphics x y]
  (self.myFontProcessor:process graphics)
  ((java_super Animation "paintXY" 3) self graphics x y)
  (var adjustedCostY (- (self.image:getHeight) self.fontHeight))
  (var xa (+ x 2))
  (graphics:drawString self.DOLLAR xa (+ y adjustedCostY) 0)
  (graphics:drawChars self.costString 0 self.len (+ x self.adjustedCostX) (+ y adjustedCostY) 0)
  (values))
(do
  (java_overload RTSLayerCostAnimation "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
RTSLayerCostAnimation

