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
;; package org.allbinary.game.ag.layer.hud.basic.health
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HealthHudWidget {})
(tset package.loaded "org.allbinary.game.ag.layer.hud.basic.health.HealthHudWidget" HealthHudWidget)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var BasicHud (require "org.allbinary.game.graphics.hud.BasicHud"))
(var Health (java_lazy "org.allbinary.game.health.Health"))
(var HealthListenerInterface (java_lazy "org.allbinary.game.health.HealthListenerInterface"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var NoTimeDelayHelper (java_lazy "org.allbinary.time.NoTimeDelayHelper"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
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
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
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
(set HealthHudWidget.__index HealthHudWidget)
(set HealthHudWidget.className "HealthHudWidget")
(set HealthHudWidget.javaClassName "org.allbinary.game.ag.layer.hud.basic.health.HealthHudWidget")
(setmetatable HealthHudWidget {"__index" BasicHud})
(set HealthHudWidget.java_implements " PaintableInterface HealthListenerInterface ")
(do
  (set HealthHudWidget.java_interfaces (fn []
      [PaintableInterface HealthListenerInterface])))
(fn HealthHudWidget._init_fields [self]
  (if (= self.healthScale nil)
    (do
      (set self.healthScale 0)))
  (if (= self.animationInterface nil)
    (do
      (set self.animationInterface nil)))
  (if (= self.healthInterface nil)
    (do
      (set self.healthInterface nil)))
  (if (= self.max nil)
    (do
      (set self.max 0)))
  (if (= self.xArray nil)
    (do
      (set self.xArray nil)))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.timeDelayHelper NoTimeDelayHelper.SINGLETON)
  (set self.slowBeatTimeDelayHelper (TimeDelayHelper.new 1280))
  (set self.mediumBeatTimeDelayHelper (TimeDelayHelper.new 640))
  (set self.fastBeatTimeDelayHelper (TimeDelayHelper.new 320)))
(fn HealthHudWidget._jinit [self animationInterface healthInterface location direction]
  (java_super_init BasicHud self location direction 2 (. (BasicColorFactory.getInstance) "WHITE"))
  (HealthHudWidget._init_fields self)
  (set self.animationInterface animationInterface)
  (set self.healthInterface healthInterface)
  (self.healthInterface:addListener self)
  (set self.healthScale (+ (/ (self.healthInterface:getMaxHealth) 6) 1))
  (self:onHealthChange)
  (set self.updateMaxWidth (* (healthInterface:getMaxHealth) 16))
  (set self.updateMaxHeight 16)
  (set self.xArray (java_typed_array "I" (java_new_array 0 30)))
  (self:update)
  self)
(fn HealthHudWidget.new [...]
  (var self (setmetatable {} HealthHudWidget))
  (HealthHudWidget._jinit self ...)
  self)
(fn HealthHudWidget.update [self]
  (if (not (rawequal self.xArray nil))
    (do
      (for [index 0 (- (or self.xArray.n (length self.xArray)) 1)]
        (tset self.xArray (+ index 1) (+ (self:getX) (* index 16)))))))
(java_overload HealthHudWidget "update" 0)
(fn HealthHudWidget.setX [self x]
  ((java_super BasicHud "setX" 1) self x)
  (self:update)
  (values))
(do
  (java_overload HealthHudWidget "setX" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn HealthHudWidget.onHealthChange [self]
  (set self.max (/ (self.healthInterface:getHealth) self.healthScale))
  (set self.timeDelayHelper NoTimeDelayHelper.SINGLETON)
  (if (and (<= self.max 1) (self.healthInterface:isAlive))
    (do
      (set self.max 1)
      (if (> (- self.healthScale (self.healthInterface:getHealth)) (java_idiv (* self.healthScale 2) 3))
        (do
          (set self.timeDelayHelper self.slowBeatTimeDelayHelper)) (> (- self.healthScale (self.healthInterface:getHealth)) (java_idiv self.healthScale 3))
        (do
          (set self.timeDelayHelper self.mediumBeatTimeDelayHelper))
        (do
          (set self.timeDelayHelper self.fastBeatTimeDelayHelper))))))
(java_overload HealthHudWidget "onHealthChange" 0)
(fn HealthHudWidget.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (for [index 0 (- self.max 1)]
    (if (self.timeDelayHelper:isTime self.gameTickTimeDelayHelper.startTime)
      (do
        (self.animationInterface:paintXY graphics (. self.xArray (+ index 1)) (self:getY))))))
(do
  (java_overload HealthHudWidget "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn HealthHudWidget.paintThreed [self graphics] nil)
(do
  (java_overload HealthHudWidget "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
HealthHudWidget

