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
;; package org.allbinary.game.ag.ai.scroller
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HorizontalScreenPatrolAI {})
(tset package.loaded "org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolAI" HorizontalScreenPatrolAI)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var BasicAI (require "org.allbinary.game.ai.BasicAI"))
(var GameInput (java_lazy "org.allbinary.game.input.GameInput"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var PlayerQueue (java_lazy "org.allbinary.media.audio.PlayerQueue"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(fn java_super [class name count]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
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
(set HorizontalScreenPatrolAI.__index HorizontalScreenPatrolAI)
(set HorizontalScreenPatrolAI.className "HorizontalScreenPatrolAI")
(set HorizontalScreenPatrolAI.javaClassName "org.allbinary.game.ag.ai.scroller.HorizontalScreenPatrolAI")
(setmetatable HorizontalScreenPatrolAI {"__index" BasicAI})
(fn HorizontalScreenPatrolAI._init_fields [self]
  (set self.keyDirection Canvas.LEFT)
  (set self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (set self.firingX (self.displayInfoSingleton:getLastHalfWidth))
  (set self.firedIndex 0)
  (set self.MAX_FIRE 28)
  (set self.timeDelayHelper (TimeDelayHelper.new 240))
  (set self.secondaryPlayerQueue (SecondaryPlayerQueueFactory.getInstance))
  (if (= self.sound nil)
    (do
      (set self.sound nil))))
(fn HorizontalScreenPatrolAI._jinit [self hashtable ownerLayerInterface gameInput]
  (java_super_init BasicAI self ownerLayerInterface gameInput)
  (HorizontalScreenPatrolAI._init_fields self)
  (set self.sound (hashtable:get HorizontalScreenPatrolAI.SOUND))
  (if (rawequal self.sound nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Sound Provided!!") 0)))
  self)
(fn HorizontalScreenPatrolAI.new [...]
  (var self (setmetatable {} HorizontalScreenPatrolAI))
  (HorizontalScreenPatrolAI._jinit self ...)
  self)
(fn HorizontalScreenPatrolAI.processAI [self allBinaryLayerManager]
  ((java_super BasicAI "processKeyAI" 1) self self.keyDirection)
  (if (self.timeDelayHelper:isTimeTNT)
    (do
      (var layerInterface (self:getOwnerLayerInterface))
      (var currentOwnerLayerX (layerInterface:getXP))
      (if (< currentOwnerLayerX (- (layerInterface:getWidth)))
        (do
          (var y (: (MyRandomFactory.getInstance) "getAbsoluteNextIntAllowZero" 50))
          (layerInterface:setPosition (+ (+ (self.displayInfoSingleton:getLastWidth) (layerInterface:getWidth)) 50) y (layerInterface:getZP))
          (set self.firedIndex 0)
          (set self.firingX (+ (self.displayInfoSingleton:getLastHalfWidth) (: (MyRandomFactory.getInstance) "getNextInt" (self.displayInfoSingleton:getLastHalfWidth))))
          (self.secondaryPlayerQueue:add self.sound)))
      (if (and (< currentOwnerLayerX self.firingX) (> currentOwnerLayerX (- (layerInterface:getWidth))))
        (do
          ((java_super BasicAI "processKeyAI" 1) self Canvas.KEY_NUM1)
          (var gameLayerManager allBinaryLayerManager)
          (var FIRE (// (+ (: (gameLayerManager:getGameInfo) "getCurrentLevel") 12) (lshift 1 2)))
          (if (> FIRE self.MAX_FIRE)
            (do
              (set FIRE self.MAX_FIRE)))
          (if (> self.firedIndex FIRE)
            (do
              (set self.firedIndex 0)
              (set self.firingX (. (require "java.lang.Integer") "MIN_VALUE"))))
          (set self.firedIndex (+ self.firedIndex 1)))))))
(do
  (java_overload HorizontalScreenPatrolAI "processAI" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn HorizontalScreenPatrolAI.nextDirection [self] nil)
(java_overload HorizontalScreenPatrolAI "nextDirection" 0)
(set HorizontalScreenPatrolAI.SOUND (: (SmallIntegerSingletonFactory.getInstance) "getAt" 433))
HorizontalScreenPatrolAI

