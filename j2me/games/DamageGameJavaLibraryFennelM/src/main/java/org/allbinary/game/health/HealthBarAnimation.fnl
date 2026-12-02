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
;; package org.allbinary.game.health
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HealthBarAnimation {})
(tset package.loaded "org.allbinary.game.health.HealthBarAnimation" HealthBarAnimation)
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
(var Animation (require "org.allbinary.animation.Animation"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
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
(set HealthBarAnimation.__index HealthBarAnimation)
(set HealthBarAnimation.className "HealthBarAnimation")
(set HealthBarAnimation.javaClassName "org.allbinary.game.health.HealthBarAnimation")
(setmetatable HealthBarAnimation {"__index" Animation})
(fn HealthBarAnimation._init_fields [self]
  (set self.basicColorFactory (BasicColorFactory.getInstance))
  (if (= self.x2 nil)
    (do
      (set self.x2 0)))
  (if (= self.thickness nil)
    (do
      (set self.thickness 0)))
  (if (= self.location nil)
    (do
      (set self.location 0)))
  (if (= self.allbinaryLayer nil)
    (do
      (set self.allbinaryLayer nil))))
(fn HealthBarAnimation._jinit [self layerInterface location]
  (java_super_init Animation self)
  (HealthBarAnimation._init_fields self)
  (set self.allbinaryLayer layerInterface)
  (set self.location location)
  (var basicHudFactory (BasicHudFactory.getInstance))
  (if (and (not (rawequal self.location basicHudFactory.TOPLEFT)) (not (rawequal self.location basicHudFactory.BOTTOMLEFT)))
    (do
      (error ((. (require "java.lang.Exception") "new") "Location Not Valid") 0)))
  (if (> (layerInterface:getWidth) 40)
    (do
      (set self.thickness 3)) (> (layerInterface:getWidth) 20)
    (do
      (set self.thickness 2))
    (do
      (set self.thickness 1)))
  self)
(fn HealthBarAnimation.new [...]
  (var self (setmetatable {} HealthBarAnimation))
  (HealthBarAnimation._jinit self ...)
  self)
(fn HealthBarAnimation.onHealthChange [self newX2]
  (set self.x2 newX2)
  (var quarter (// (pick-values 1 (self.allbinaryLayer:getWidth)) (lshift 1 2)))
  (if (> self.x2 (* quarter 3))
    (do
      (set self.basicColor self.basicColorFactory.GREEN)
      (set self.colorP ((. (require "allbinary_java") "number_value") self.basicColor "intValue"))) (> self.x2 (* quarter 2))
    (do
      (set self.basicColor self.basicColorFactory.YELLOW)
      (set self.colorP ((. (require "allbinary_java") "number_value") self.basicColor "intValue"))) (> self.x2 quarter)
    (do
      (set self.basicColor self.basicColorFactory.ORANGE)
      (set self.colorP ((. (require "allbinary_java") "number_value") self.basicColor "intValue")))
    (do
      (set self.basicColor self.basicColorFactory.RED)
      (set self.colorP ((. (require "allbinary_java") "number_value") self.basicColor "intValue")))))
(do
  (java_overload HealthBarAnimation "onHealthChange" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn HealthBarAnimation.getY [self]
  (var basicHudFactory (BasicHudFactory.getInstance))
  (if (rawequal self.location basicHudFactory.TOPLEFT)
    (do
      (- (: (self.allbinaryLayer:getViewPosition) "getY") 4)) (rawequal self.location basicHudFactory.BOTTOMLEFT)
    (do
      (+ (: (self.allbinaryLayer:getViewPosition) "getY2") 4))
    (do
      (- 1))))
(java_overload HealthBarAnimation "getY" 0)
HealthBarAnimation

