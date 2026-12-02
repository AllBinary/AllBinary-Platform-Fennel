;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var NullRTSLayer {})
(tset package.loaded "org.allbinary.game.layer.NullRTSLayer" NullRTSLayer)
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
(var GameNotificationHud (java_lazy "org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud"))
(var DestroyedEvent (java_lazy "org.allbinary.game.combat.destroy.event.DestroyedEvent"))
(var PlayerGameInput (java_lazy "org.allbinary.game.input.PlayerGameInput"))
(var NullRTSFormInputFactory (java_lazy "org.allbinary.game.input.form.NullRTSFormInputFactory"))
(var RTSFormInput (java_lazy "org.allbinary.game.input.form.RTSFormInput"))
(var Capital (java_lazy "org.allbinary.game.layer.capital.Capital"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var NullPathFindingLayer (require "org.allbinary.game.layer.NullPathFindingLayer"))
(var RTSPlayerLayerInterface (require "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var PlayerOwnedRTSLayers (java_lazy "org.allbinary.game.layer.PlayerOwnedRTSLayers"))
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
(set NullRTSLayer.__index NullRTSLayer)
(set NullRTSLayer.className "NullRTSLayer")
(set NullRTSLayer.javaClassName "org.allbinary.game.layer.NullRTSLayer")
(setmetatable NullRTSLayer {"__index" NullPathFindingLayer})
(set NullRTSLayer.java_implements " RTSPlayerLayerInterface ")
(do
  (set NullRTSLayer.java_interfaces (fn []
      [RTSPlayerLayerInterface])))
(fn NullRTSLayer._jinit [self]
  (java_super_init NullPathFindingLayer self)
  self)
(fn NullRTSLayer.new []
  (NullRTSLayer._jinit (setmetatable {} NullRTSLayer)))
(fn NullRTSLayer.getName [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "getName" 0)
(fn NullRTSLayer.processInput [self layerManager]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload NullRTSLayer "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn NullRTSLayer.initInputProcessors [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "initInputProcessors" 0)
(fn NullRTSLayer.getGameNotificationHud [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "getGameNotificationHud" 0)
(fn NullRTSLayer.getCurrentScrollSelectionForm [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "getCurrentScrollSelectionForm" 0)
(fn NullRTSLayer.setCurrentScrollSelectionForm [self currentScrollSelectionForm]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload NullRTSLayer "setCurrentScrollSelectionForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ScrollSelectionForm"))))))
(fn NullRTSLayer.getBuildingScrollSelectionForm [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "getBuildingScrollSelectionForm" 0)
(fn NullRTSLayer.getPlayerGameInput [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "getPlayerGameInput" 0)
(fn NullRTSLayer.onEvent [self eventObject]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload NullRTSLayer "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn NullRTSLayer.onDestroyed [self destroyedEvent]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload NullRTSLayer "onDestroyed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DestroyedEvent"))))))
(fn NullRTSLayer.processTick [self allBinaryLayerManager]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload NullRTSLayer "processTick" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn NullRTSLayer.getCapital [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "getCapital" 0)
(fn NullRTSLayer.getRTSFormInput [self]
  (NullRTSFormInputFactory.getInstance))
(java_overload NullRTSLayer "getRTSFormInput" 0)
(fn NullRTSLayer.add [self sound]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload NullRTSLayer "add" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Sound"))))))
(fn NullRTSLayer.getPlayerOwnedRTSLayers [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "getPlayerOwnedRTSLayers" 0)
(fn NullRTSLayer.implmentsArtificialIntelligenceCompositeInterface [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload NullRTSLayer "implmentsArtificialIntelligenceCompositeInterface" 0)
(set NullRTSLayer.NULL_RTS_LAYER (NullRTSLayer.new))
NullRTSLayer

