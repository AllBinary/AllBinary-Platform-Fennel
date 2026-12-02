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
;; package org.allbinary.game.layer.hud.basic
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var VelocityWidget {})
(tset package.loaded "org.allbinary.game.layer.hud.basic.VelocityWidget" VelocityWidget)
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
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var BasicHud (require "org.allbinary.game.graphics.hud.BasicHud"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var PrimitiveLongSingleton (java_lazy "org.allbinary.logic.math.PrimitiveLongSingleton"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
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
(set VelocityWidget.__index VelocityWidget)
(set VelocityWidget.className "VelocityWidget")
(set VelocityWidget.javaClassName "org.allbinary.game.layer.hud.basic.VelocityWidget")
(setmetatable VelocityWidget {"__index" BasicHud})
(fn VelocityWidget._init_fields [self]
  (set self.KILOMETERS_PER_HOUR_STR [" " "k" "m" "/" "h"])
  (set self.totalChars (or self.KILOMETERS_PER_HOUR_STR.n (length self.KILOMETERS_PER_HOUR_STR)))
  (if (= self.velocity nil)
    (do
      (set self.velocity 0)))
  (if (= self.maxVelocity nil)
    (do
      (set self.maxVelocity 0)))
  (set self.string_ (. (PrimitiveLongSingleton.getInstance) "ZERO"))
  (set self.totalDigits 1)
  (if (= self.powerOfTenVelocity nil)
    (do
      (set self.powerOfTenVelocity 0)))
  (if (= self.primitiveLongUtil nil)
    (do
      (set self.primitiveLongUtil nil)))
  (set self.offset 0)
  (set self.offset2 0))
(fn VelocityWidget._jinit [self powerOfTenVelocity location direction basicColor]
  (java_super_init BasicHud self location direction 2 basicColor)
  (VelocityWidget._init_fields self)
  (set self.powerOfTenVelocity powerOfTenVelocity)
  (set self.maxVelocity powerOfTenVelocity)
  (set self.velocity 0)
  (set self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen powerOfTenVelocity))
  (set self.updateMaxHeight 14)
  self)
(fn VelocityWidget.new [...]
  (var self (setmetatable {} VelocityWidget))
  (VelocityWidget._jinit self ...)
  self)
(fn VelocityWidget.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.updateMaxWidth (* (font:getSize) (+ (+ 5 (: (MathUtil.getInstance) "getTotalDigits" self.powerOfTenVelocity)) 1)))
  ((java_super BasicHud "updateMeasurement" 1) self graphics)
  (set self.offset (+ (MyFontProcessor.defaultStringWidth font (self.primitiveLongUtil:getMaxDigits)) (MyFontProcessor.defaultStringWidth font 2)))
  (set self.offset2 (- (- self.offset (MyFontProcessor.defaultStringWidth font self.totalDigits)) (MyFontProcessor.defaultStringWidth font 2))))
(do
  (java_overload VelocityWidget "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn VelocityWidget.get [self]
  self.velocity)
(java_overload VelocityWidget "get" 0)
(fn VelocityWidget.add [self value]
  (: self "set" (+ self.velocity value))
  (values))
(do
  (java_overload VelocityWidget "add" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(tset VelocityWidget "set" (fn [self value]
  (var lastVelocity self.velocity)
  (set self.velocity value)
  (if (> self.velocity self.maxVelocity)
    (do
      (set self.velocity 0)))
  (if (not (rawequal lastVelocity self.velocity))
    (do
      (set self.string_ (self.primitiveLongUtil:getCharArray (* self.velocity 18)))
      (if (: (OpenGLFeatureUtil.getInstance) "isAnyThreed")
        (do
          (set self.totalDigits (+ (self.primitiveLongUtil:getCurrentTotalDigits) 1)))
        (do
          (set self.totalDigits (self.primitiveLongUtil:getCurrentTotalDigits))))
      (set self.myFontProcessor self.updateMyFontProcessor)))))
(do
  (java_overload VelocityWidget "set" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityWidget.reduce [self value]
  (: self "set" (- self.velocity value))
  (values))
(do
  (java_overload VelocityWidget "reduce" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityWidget.paint [self graphics]
  ((java_super BasicHud "paintDXY" 9) self graphics self.string_ 0 self.totalDigits self.KILOMETERS_PER_HOUR_STR 0 self.totalChars self.offset2 self.offset)
  (values))
(do
  (java_overload VelocityWidget "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
VelocityWidget

