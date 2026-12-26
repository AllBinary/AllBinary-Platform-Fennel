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
;; package org.allbinary.game.combat.damage
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PtsDamageFloaters {})
(tset package.loaded "org.allbinary.game.combat.damage.PtsDamageFloaters" PtsDamageFloaters)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorArrayIndexer (java_lazy "org.allbinary.graphics.color.BasicColorArrayIndexer"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorSetUtil (java_lazy "org.allbinary.graphics.color.BasicColorSetUtil"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var CharArrayFactory (java_lazy "org.allbinary.logic.java.character.CharArrayFactory"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var ViewPosition (java_lazy "org.allbinary.view.ViewPosition"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var DamageFloaters (require "org.allbinary.game.combat.damage.DamageFloaters"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
(set PtsDamageFloaters.__index PtsDamageFloaters)
(set PtsDamageFloaters.className "PtsDamageFloaters")
(set PtsDamageFloaters.javaClassName "org.allbinary.game.combat.damage.PtsDamageFloaters")
(setmetatable PtsDamageFloaters {"__index" DamageFloaters})
(fn PtsDamageFloaters._init_fields [self]
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (if (= self.layerInterface_pPtsDamageFloaters nil)
    (do
      (set self.layerInterface_pPtsDamageFloaters nil)))
  (set self.lastDamage_pPtsDamageFloaters (java_typed_array "I" (java_new_array 0 5)))
  (set self.lastDamageString_pPtsDamageFloaters (java_new_array "\0" 5 0))
  (set self.lastDamageStringSizeArray_pPtsDamageFloaters (java_typed_array "I" (java_new_array 0 5)))
  (set self.circularIndexUtil_pPtsDamageFloaters (CircularIndexUtil.createInstance 5))
  (if (= self.primitiveLongUtil_pPtsDamageFloaters nil)
    (do
      (set self.primitiveLongUtil_pPtsDamageFloaters nil)))
  (set self.myRandomFactory_pPtsDamageFloaters (MyRandomFactory.getInstance)))
(fn PtsDamageFloaters._jinit [self layerInterface]
  (java_super_init DamageFloaters self)
  (PtsDamageFloaters._init_fields self)
  (set self.primitiveLongUtil_pPtsDamageFloaters (PrimitiveLongUtil.createPowerOfTen 100000))
  (set self.layerInterface_pPtsDamageFloaters layerInterface)
  (var CHAR_ARRAY (: (CharArrayFactory.getInstance) "getZeroCharArray"))
  (for [index (- (or self.lastDamageString_pPtsDamageFloaters.n (length self.lastDamageString_pPtsDamageFloaters)) 1) 0 (- 1)]
    (tset self.lastDamageString_pPtsDamageFloaters (+ index 1) CHAR_ARRAY))
  self)
(fn PtsDamageFloaters.new [...]
  (var self (setmetatable {} PtsDamageFloaters))
  (PtsDamageFloaters._jinit self ...)
  self)
(fn PtsDamageFloaters.add [self damage]
  (var index (self.circularIndexUtil_pPtsDamageFloaters:getIndex))
  (tset self.lastDamage_pPtsDamageFloaters (+ index 1) damage)
  (tset self.lastDamageString_pPtsDamageFloaters (+ index 1) (self.primitiveLongUtil_pPtsDamageFloaters:getCharArray (. self.lastDamage_pPtsDamageFloaters (+ index 1))))
  (tset self.lastDamageStringSizeArray_pPtsDamageFloaters (+ index 1) (self.primitiveLongUtil_pPtsDamageFloaters:getCurrentTotalDigits))
  (self.circularIndexUtil_pPtsDamageFloaters:next)
  (values))
(do
  (java_overload PtsDamageFloaters "add" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn PtsDamageFloaters.paint [self graphics]
  (var viewPosition (self.layerInterface_pPtsDamageFloaters:getViewPosition))
  (var x (viewPosition:getX))
  (var y (viewPosition:getY))
  (for [index (- (or self.lastDamage_pPtsDamageFloaters.n (length self.lastDamage_pPtsDamageFloaters)) 1) 0 (- 1)]
    (if (not (rawequal (. self.lastDamage_pPtsDamageFloaters (+ index 1)) 0))
      (do
        (var delta (- (band (+ (* 10 (+ index 2)) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (self.basicSetColorUtil:setBasicColorP graphics (PtsDamageFloaters.basicColorArrayIndexer:get))
        (graphics:drawChars (. self.lastDamageString_pPtsDamageFloaters (+ index 1)) 0 (. self.lastDamageStringSizeArray_pPtsDamageFloaters (+ index 1)) (- (band (+ (- x (self.myRandomFactory_pPtsDamageFloaters:getNextInt delta)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- y delta) 0x80000000) 0xFFFFFFFF) 0x80000000) 0)
        (PtsDamageFloaters.basicColorArrayIndexer:next)))
    (tset self.lastDamage_pPtsDamageFloaters (+ index 1) 0)))
(do
  (java_overload PtsDamageFloaters "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(set PtsDamageFloaters.basicColorArrayIndexer (BasicColorArrayIndexer.new [(. (BasicColorFactory.getInstance) "WHITE") (. (BasicColorFactory.getInstance) "RED") (. (BasicColorFactory.getInstance) "YELLOW") (. (BasicColorFactory.getInstance) "BLUE")]))
PtsDamageFloaters

