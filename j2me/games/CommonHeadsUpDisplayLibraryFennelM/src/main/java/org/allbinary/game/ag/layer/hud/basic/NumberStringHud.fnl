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
;; package org.allbinary.game.ag.layer.hud.basic
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var NumberStringHud {})
(tset package.loaded "org.allbinary.game.ag.layer.hud.basic.NumberStringHud" NumberStringHud)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var BasicHud (require "org.allbinary.game.graphics.hud.BasicHud"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var PrimitiveLongSingleton (java_lazy "org.allbinary.logic.math.PrimitiveLongSingleton"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_20 false)
        (var jf_val_20 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_chars [text]
  (var chars {})
  (for [index 1 (length text)]
    (tset chars index (string.sub text index index)))
  chars)
(set NumberStringHud.__index NumberStringHud)
(set NumberStringHud.className "NumberStringHud")
(set NumberStringHud.javaClassName "org.allbinary.game.ag.layer.hud.basic.NumberStringHud")
(setmetatable NumberStringHud {"__index" BasicHud})
(set NumberStringHud.java_implements " PaintableInterface ")
(do
  (set NumberStringHud.java_interfaces (fn []
      [PaintableInterface])))
(fn NumberStringHud._init_fields [self]
  (if (= self.primitiveLongUtil_pNumberStringHud nil)
    (do
      (set self.primitiveLongUtil_pNumberStringHud nil)))
  (if (= self.prependString_pNumberStringHud nil)
    (do
      (set self.prependString_pNumberStringHud nil)))
  (if (= self.PREPEND_STRING_pNumberStringHud nil)
    (do
      (set self.PREPEND_STRING_pNumberStringHud nil)))
  (if (= self.value_pNumberStringHud nil)
    (do
      (set self.value_pNumberStringHud 0)))
  (if (= self.max_pNumberStringHud nil)
    (do
      (set self.max_pNumberStringHud 0)))
  (if (= self.offset_pNumberStringHud nil)
    (do
      (set self.offset_pNumberStringHud 0)))
  (if (= self.valueString_pNumberStringHud nil)
    (do
      (set self.valueString_pNumberStringHud nil)))
  (if (= self.valueTotalDigits_pNumberStringHud nil)
    (do
      (set self.valueTotalDigits_pNumberStringHud 0))))
(fn NumberStringHud._jinit [self prependString max location direction bufferZone basicColor]
  (java_super_init BasicHud self location direction bufferZone basicColor)
  (NumberStringHud._init_fields self)
  (set self.prependString_pNumberStringHud prependString)
  (set self.PREPEND_STRING_pNumberStringHud (java_chars prependString))
  (set self.valueString_pNumberStringHud (. (. (PrimitiveLongSingleton.getInstance) "NUMBER_CHAR_ARRAYS") 1))
  (set self.primitiveLongUtil_pNumberStringHud (PrimitiveLongUtil.createPowerOfTen (- (band (+ (+ max 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.max_pNumberStringHud max)
  (set self.value_pNumberStringHud 0)
  (if (rawequal direction 0)
    (do
      (error ((. (require "java.lang.RuntimeException") "new") (. (BasicHudFactory.getInstance) "DIRECTION_EXCEPTION")) 0)))
  self)
(fn NumberStringHud.new [...]
  (var self (setmetatable {} NumberStringHud))
  (NumberStringHud._jinit self ...)
  self)
(fn NumberStringHud.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.offset_pNumberStringHud (- (band (+ (+ (font:stringWidth self.prependString_pNumberStringHud) (MyFontProcessor.defaultCharWidth font)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  ((java_super BasicHud "updateMeasurement" 1) self graphics)
  (values))
(do
  (java_overload NumberStringHud "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn NumberStringHud.get [self]
  self.value_pNumberStringHud)
(java_overload NumberStringHud "get" 0 nil "")
(fn NumberStringHud.add [self value]
  (: self "set" (- (band (+ (+ self.value_pNumberStringHud value) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(do
  (java_overload NumberStringHud "add" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(tset NumberStringHud "set" (fn [self value]
  (set self.value_pNumberStringHud value)
  (if (> self.value_pNumberStringHud self.max_pNumberStringHud)
    (do
      (set self.value_pNumberStringHud 0)))
  (set self.valueString_pNumberStringHud (self.primitiveLongUtil_pNumberStringHud:getCharArray self.value_pNumberStringHud))
  (set self.valueTotalDigits_pNumberStringHud (self.primitiveLongUtil_pNumberStringHud:getCurrentTotalDigits))))
(do
  (java_overload NumberStringHud "set" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn NumberStringHud.reduce [self value]
  (: self "set" (- (band (+ (- self.value_pNumberStringHud value) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (values))
(do
  (java_overload NumberStringHud "reduce" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn NumberStringHud.paint [self graphics]
  ((java_super BasicHud "paintDX" 8) self graphics self.PREPEND_STRING_pNumberStringHud 0 (or self.PREPEND_STRING_pNumberStringHud.n (length self.PREPEND_STRING_pNumberStringHud)) self.valueString_pNumberStringHud 0 self.valueTotalDigits_pNumberStringHud self.offset_pNumberStringHud)
  (values))
(do
  (java_overload NumberStringHud "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn NumberStringHud.paintXY [self graphics x y]
  (self.myFontProcessor:process graphics)
  (var charArray self.PREPEND_STRING_pNumberStringHud)
  (var len (or self.PREPEND_STRING_pNumberStringHud.n (length self.PREPEND_STRING_pNumberStringHud)))
  (var charArray2 self.valueString_pNumberStringHud)
  (var len2 self.valueTotalDigits_pNumberStringHud)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (graphics:drawChars charArray 0 len x y 0)
  (graphics:drawChars charArray2 0 len2 (- (band (+ (- x self.offset_pNumberStringHud) 0x80000000) 0xFFFFFFFF) 0x80000000) y 0)
  (values))
(do
  (java_overload NumberStringHud "paintXY" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Graphics,INT:,INT:"))
(fn NumberStringHud.paintThreed [self graphics] nil)
(do
  (java_overload NumberStringHud "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
NumberStringHud

