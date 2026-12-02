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
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set PtsDamageFloaters.__index PtsDamageFloaters)
(set PtsDamageFloaters.className "PtsDamageFloaters")
(set PtsDamageFloaters.javaClassName "org.allbinary.game.combat.damage.PtsDamageFloaters")
(setmetatable PtsDamageFloaters {"__index" DamageFloaters})
(fn PtsDamageFloaters._init_fields [self]
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (if (= self.layerInterface nil)
    (do
      (set self.layerInterface nil)))
  (set self.lastDamage (java_typed_array "I" (java_new_array 0 5)))
  (set self.lastDamageString (java_new_array "\0" 5 0))
  (set self.lastDamageStringSizeArray (java_typed_array "I" (java_new_array 0 5)))
  (set self.circularIndexUtil (CircularIndexUtil.createInstance 5))
  (if (= self.primitiveLongUtil nil)
    (do
      (set self.primitiveLongUtil nil)))
  (set self.myRandomFactory (MyRandomFactory.getInstance)))
(fn PtsDamageFloaters._jinit [self layerInterface]
  (java_super_init DamageFloaters self)
  (PtsDamageFloaters._init_fields self)
  (set self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 100000))
  (set self.layerInterface layerInterface)
  (var CHAR_ARRAY (: (CharArrayFactory.getInstance) "getZeroCharArray"))
  (for [index (- (or self.lastDamageString.n (length self.lastDamageString)) 1) 0 (- 1)]
    (tset self.lastDamageString (+ index 1) CHAR_ARRAY))
  self)
(fn PtsDamageFloaters.new [...]
  (var self (setmetatable {} PtsDamageFloaters))
  (PtsDamageFloaters._jinit self ...)
  self)
(fn PtsDamageFloaters.add [self damage]
  (var index (self.circularIndexUtil:getIndex))
  (tset self.lastDamage (+ index 1) damage)
  (tset self.lastDamageString (+ index 1) (self.primitiveLongUtil:getCharArray (. self.lastDamage (+ index 1))))
  (tset self.lastDamageStringSizeArray (+ index 1) (self.primitiveLongUtil:getCurrentTotalDigits))
  (self.circularIndexUtil:next)
  (values))
(do
  (java_overload PtsDamageFloaters "add" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn PtsDamageFloaters.paint [self graphics]
  (var viewPosition (self.layerInterface:getViewPosition))
  (var x (viewPosition:getX))
  (var y (viewPosition:getY))
  (for [index (- (or self.lastDamage.n (length self.lastDamage)) 1) 0 (- 1)]
    (if (not (rawequal (. self.lastDamage (+ index 1)) 0))
      (do
        (var delta (* 10 (+ index 2)))
        (self.basicSetColorUtil:setBasicColorP graphics (PtsDamageFloaters.basicColorArrayIndexer:get))
        (graphics:drawChars (. self.lastDamageString (+ index 1)) 0 (. self.lastDamageStringSizeArray (+ index 1)) (- x (self.myRandomFactory:getNextInt delta)) (- y delta) 0)
        (PtsDamageFloaters.basicColorArrayIndexer:next)))
    (tset self.lastDamage (+ index 1) 0)))
(do
  (java_overload PtsDamageFloaters "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(set PtsDamageFloaters.basicColorArrayIndexer (BasicColorArrayIndexer.new [(. (BasicColorFactory.getInstance) "WHITE") (. (BasicColorFactory.getInstance) "RED") (. (BasicColorFactory.getInstance) "YELLOW") (. (BasicColorFactory.getInstance) "BLUE")]))
PtsDamageFloaters

