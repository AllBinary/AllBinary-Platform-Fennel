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
;; package org.allbinary.game.physics.velocity
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var VelocityProperties {})
(tset package.loaded "org.allbinary.game.physics.velocity.VelocityProperties" VelocityProperties)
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
(var BasicVelocityProperties (require "org.allbinary.game.physics.velocity.BasicVelocityProperties"))
(var VelocityInterface (require "org.allbinary.game.physics.velocity.VelocityInterface"))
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
(set VelocityProperties.__index VelocityProperties)
(set VelocityProperties.className "VelocityProperties")
(set VelocityProperties.javaClassName "org.allbinary.game.physics.velocity.VelocityProperties")
(setmetatable VelocityProperties {"__index" BasicVelocityProperties})
(set VelocityProperties.java_implements " VelocityInterface ")
(do
  (set VelocityProperties.java_interfaces (fn []
      [VelocityInterface])))
(fn VelocityProperties._init_fields [self]
  (if (= self.maxForwardVelocity nil)
    (do
      (set self.maxForwardVelocity 0)))
  (if (= self.maxReverseVelocity nil)
    (do
      (set self.maxReverseVelocity 0))))
(fn VelocityProperties._jinit [self maxForwardVelocity maxReverseVelocity]
  (java_super_init BasicVelocityProperties self)
  (VelocityProperties._init_fields self)
  (self:setMaxForwardVelocity maxForwardVelocity)
  (self:setMaxReverseVelocity maxReverseVelocity)
  self)
(fn VelocityProperties.new [...]
  (var self (setmetatable {} VelocityProperties))
  (VelocityProperties._jinit self ...)
  self)
(fn VelocityProperties.getMaxForwardVelocity [self]
  self.maxForwardVelocity)
(java_overload VelocityProperties "getMaxForwardVelocity" 0)
(fn VelocityProperties.setMaxForwardVelocity [self maxForwardVelocity]
  (set self.maxForwardVelocity maxForwardVelocity))
(do
  (java_overload VelocityProperties "setMaxForwardVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.getMaxReverseVelocity [self]
  self.maxReverseVelocity)
(java_overload VelocityProperties "getMaxReverseVelocity" 0)
(fn VelocityProperties.setMaxReverseVelocity [self maxReverseVelocity]
  (set self.maxReverseVelocity maxReverseVelocity))
(do
  (java_overload VelocityProperties "setMaxReverseVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.limitMaxXYForwardVelocity [self]
  (self:limitMaxXYVelocity (self:getMaxForwardVelocity))
  (values))
(java_overload VelocityProperties "limitMaxXYForwardVelocity" 0)
(fn VelocityProperties.limitMaxXYReverseVelocity [self]
  (self:limitMaxXYVelocity (self:getMaxReverseVelocity))
  (values))
(java_overload VelocityProperties "limitMaxXYReverseVelocity" 0)
(fn VelocityProperties.limitMaxYForwardVelocity [self]
  (self:limitMaxYVelocity (self:getMaxForwardVelocity))
  (values))
(java_overload VelocityProperties "limitMaxYForwardVelocity" 0)
(fn VelocityProperties.limitMaxYReverseVelocity [self]
  (self:limitMaxYVelocity (self:getMaxReverseVelocity))
  (values))
(java_overload VelocityProperties "limitMaxYReverseVelocity" 0)
(fn VelocityProperties.limitMaxXForwardVelocity [self]
  (self:limitMaxXVelocity (self:getMaxForwardVelocity))
  (values))
(java_overload VelocityProperties "limitMaxXForwardVelocity" 0)
(fn VelocityProperties.limitMaxXReverseVelocity [self]
  (self:limitMaxXVelocity (self:getMaxReverseVelocity))
  (values))
(java_overload VelocityProperties "limitMaxXReverseVelocity" 0)
(fn VelocityProperties.isOverXYMaxForwardVelocity [self]
  (self:isOverXYMaxVelocity (self:getMaxForwardVelocity)))
(java_overload VelocityProperties "isOverXYMaxForwardVelocity" 0)
(fn VelocityProperties.isOverXYMaxReverseVelocity [self]
  (self:isOverXYMaxVelocity (self:getMaxReverseVelocity)))
(java_overload VelocityProperties "isOverXYMaxReverseVelocity" 0)
(fn VelocityProperties.limitXYToForwardAndReverseMaxVelocity [self]
  (self:limitMaxXYForwardVelocity)
  (self:limitMaxXYReverseVelocity)
  (values))
(java_overload VelocityProperties "limitXYToForwardAndReverseMaxVelocity" 0)
(fn VelocityProperties.limitMaxXYVelocity [self maxVelocity]
  (self:limitMaxXVelocity maxVelocity)
  (self:limitMaxYVelocity maxVelocity)
  (values))
(do
  (java_overload VelocityProperties "limitMaxXYVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.limitMaxPositiveYVelocity [self maxVelocity]
  (if (> (self.velocityYBasicDecimal:getUnscaled) maxVelocity)
    (do
      (self.velocityYBasicDecimal:setint maxVelocity))))
(do
  (java_overload VelocityProperties "limitMaxPositiveYVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.limitMaxNegativeYVelocity [self maxVelocity]
  (if (< (self.velocityYBasicDecimal:getUnscaled) (- maxVelocity))
    (do
      (self.velocityYBasicDecimal:setint (- maxVelocity)))))
(do
  (java_overload VelocityProperties "limitMaxNegativeYVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.limitMaxYVelocity [self maxVelocity]
  (self:limitMaxPositiveYVelocity maxVelocity)
  (self:limitMaxNegativeYVelocity maxVelocity)
  (values))
(do
  (java_overload VelocityProperties "limitMaxYVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.limitMaxXVelocity [self maxVelocity]
  (if (> (self.velocityXBasicDecimal:getUnscaled) maxVelocity)
    (do
      (self.velocityXBasicDecimal:setint maxVelocity)))
  (if (< (self.velocityXBasicDecimal:getUnscaled) (- maxVelocity))
    (do
      (self.velocityXBasicDecimal:setint (- maxVelocity)))))
(do
  (java_overload VelocityProperties "limitMaxXVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.isOverXYMaxVelocity [self maxVelocity]
  (if (> (self.velocityXBasicDecimal:getUnscaled) maxVelocity)
    (do
      true)
    (do
      (if (< (self.velocityXBasicDecimal:getUnscaled) (- maxVelocity))
        (do
          true)
        (do
          (if (> (self.velocityYBasicDecimal:getUnscaled) maxVelocity)
            (do
              true)
            (do
              (if (< (self.velocityYBasicDecimal:getUnscaled) (- maxVelocity))
                (do
                  true)
                (do
                  false)))))))))
(do
  (java_overload VelocityProperties "isOverXYMaxVelocity" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn VelocityProperties.setVelocityi [self magnitude angle otherAngle]
  ((java_super BasicVelocityProperties "setVelocityi" 3) self magnitude angle otherAngle)
  (self:limitXYToForwardAndReverseMaxVelocity)
  (values))
(do
  (java_overload VelocityProperties "setVelocityi" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn VelocityProperties.addVelocityi [self magnitude angle otherAngle]
  ((java_super BasicVelocityProperties "addVelocityi" 3) self magnitude angle otherAngle)
  (self:limitXYToForwardAndReverseMaxVelocity)
  (values))
(do
  (java_overload VelocityProperties "addVelocityi" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(set VelocityProperties.NULL_VELOCITY_PROPERTIES (VelocityProperties.new 0 0))
VelocityProperties

