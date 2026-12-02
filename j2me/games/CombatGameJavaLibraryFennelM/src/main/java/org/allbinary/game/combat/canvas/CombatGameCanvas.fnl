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
;; package org.allbinary.game.combat.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CombatGameCanvas {})
(tset package.loaded "org.allbinary.game.combat.canvas.CombatGameCanvas" CombatGameCanvas)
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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var DestroyedLayerProcessor (java_lazy "org.allbinary.game.combat.destroy.DestroyedLayerProcessor"))
(var DestroyEventCircularStaticPool (java_lazy "org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool"))
(var DestroyedEventHandler (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEventHandler"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var AllBinaryGameCanvas (require "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var BasicBuildGameInitializerFactory (java_lazy "org.allbinary.game.init.BasicBuildGameInitializerFactory"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var DropLayerProcessor (java_lazy "org.allbinary.game.layer.drop.DropLayerProcessor"))
(var GroupLayerManagerListener (java_lazy "org.allbinary.game.layer.identification.GroupLayerManagerListener"))
(var HighScoresFactoryInterface (java_lazy "org.allbinary.game.score.HighScoresFactoryInterface"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var BasicLayerProcessor (java_lazy "org.allbinary.layer.BasicLayerProcessor"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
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
(set CombatGameCanvas.__index CombatGameCanvas)
(set CombatGameCanvas.className "CombatGameCanvas")
(set CombatGameCanvas.javaClassName "org.allbinary.game.combat.canvas.CombatGameCanvas")
(setmetatable CombatGameCanvas {"__index" AllBinaryGameCanvas})
(fn CombatGameCanvas._jinit [self cmdListener gameLayerManager highScoresFactoryInterface gameInitializationInterfaceFactoryInterface buffered]
  (java_super_init AllBinaryGameCanvas self cmdListener gameLayerManager highScoresFactoryInterface gameInitializationInterfaceFactoryInterface buffered)
  self)
(fn CombatGameCanvas.new [...]
  (var self (setmetatable {} CombatGameCanvas))
  (CombatGameCanvas._jinit self ...)
  self)
(fn CombatGameCanvas.CombatGameCanvas_init [self]
  (: (DestroyEventCircularStaticPool.getInstance) "init" self)
  (: (ProgressCanvasFactory.getInstance) "addNormalPortion" 50 "Destroy Events")
  (values))
(java_overload CombatGameCanvas "CombatGameCanvas_init" 0)
(fn CombatGameCanvas.initApp [self abeClientInformation]
  (self:CombatGameCanvas_init)
  ((java_super AllBinaryGameCanvas "initApp" 1) self abeClientInformation)
  (values))
(do
  (java_overload CombatGameCanvas "initApp" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))))))
(fn CombatGameCanvas.initConfigurablePortion [self portion]
  (DestroyedLayerProcessor.init)
  (: (ProgressCanvasFactory.getInstance) "addNormalPortion" portion "Basic Processors")
  (var features (Features.getInstance))
  (var gameFeatureFactory (GameFeatureFactory.getInstance))
  (if (and (features:isFeature gameFeatureFactory.DROPPED_ITEMS) (features:isFeature gameFeatureFactory.DROPPED_ITEMS_FROM_DEATH))
    (do
      (set CombatGameCanvas.basicLayerProcessor (java_new_array nil 2))
      (tset CombatGameCanvas.basicLayerProcessor 1 (DestroyedLayerProcessor.getInstance))
      (tset CombatGameCanvas.basicLayerProcessor 2 (DropLayerProcessor.getInstance)))
    (do
      (set CombatGameCanvas.basicLayerProcessor (java_new_array nil 1))
      (tset CombatGameCanvas.basicLayerProcessor 1 (DestroyedLayerProcessor.getInstance)))))
(do
  (java_overload CombatGameCanvas "initConfigurablePortion" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn CombatGameCanvas.processPlayingGame [self]
  ((java_super AllBinaryGameCanvas "processPlayingGame" 0) self)
  (do
    (var index (or CombatGameCanvas.basicLayerProcessor.n (length CombatGameCanvas.basicLayerProcessor)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (. CombatGameCanvas.basicLayerProcessor (+ index 1)) "process" self.gameLayerManager))))
(java_overload CombatGameCanvas "processPlayingGame" 0)
(fn CombatGameCanvas.cleanupGame [self]
  ((java_super AllBinaryGameCanvas "cleanupGame" 0) self)
  (do
    (var index (or CombatGameCanvas.basicLayerProcessor.n (length CombatGameCanvas.basicLayerProcessor)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (: (: (. CombatGameCanvas.basicLayerProcessor (+ index 1)) "getList") "clear")))
  (: (GroupLayerManagerListener.getInstance) "clear")
  (: (GroupLayerManagerListener.getInstance) "log")
  (: (DestroyedEventHandler.getInstance) "removeAllListeners")
  (self:cleanupManager)
  (values))
(java_overload CombatGameCanvas "cleanupGame" 0)
(fn CombatGameCanvas.cleanupManager [self]
  (self.gameLayerManager:cleanup)
  (values))
(java_overload CombatGameCanvas "cleanupManager" 0)
(set CombatGameCanvas.basicLayerProcessor (java_new_array nil 0))
CombatGameCanvas

