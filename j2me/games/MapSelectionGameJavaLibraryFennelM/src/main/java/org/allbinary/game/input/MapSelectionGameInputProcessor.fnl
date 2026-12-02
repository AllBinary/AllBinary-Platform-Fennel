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
;; package org.allbinary.game.input
(var MapSelectionGameInputProcessor {})
(tset package.loaded "org.allbinary.game.input.MapSelectionGameInputProcessor" MapSelectionGameInputProcessor)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var LockedFeatureNotificationUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil"))
(var LockedUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedUtil"))
(var Processor (require "org.allbinary.canvas.Processor"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var PreGameSelectorPaintable (java_lazy "org.allbinary.game.displayable.canvas.PreGameSelectorPaintable"))
(var GameKeyEventHandler (java_lazy "org.allbinary.game.input.event.GameKeyEventHandler"))
(var GameKeyEventUtil (java_lazy "org.allbinary.game.input.event.GameKeyEventUtil"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var SelectSound (java_lazy "org.allbinary.media.audio.SelectSound"))
(var MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface (java_lazy "org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface"))
(var ABRunnable (require "org.allbinary.thread.ABRunnable"))
(var ThreadObjectUtil (java_lazy "org.allbinary.thread.ThreadObjectUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var GameInputProcessorInterface (require "org.allbinary.game.input.GameInputProcessorInterface"))
(var PlayerGameInputCompositeInterface (require "org.allbinary.game.input.PlayerGameInputCompositeInterface"))
(var GameInputProcessorComposite (java_lazy "org.allbinary.game.input.GameInputProcessorComposite"))
(var PlayerGameInput (java_lazy "org.allbinary.game.input.PlayerGameInput"))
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
(set MapSelectionGameInputProcessor.__index MapSelectionGameInputProcessor)
(set MapSelectionGameInputProcessor.className "MapSelectionGameInputProcessor")
(set MapSelectionGameInputProcessor.javaClassName "org.allbinary.game.input.MapSelectionGameInputProcessor")
(setmetatable MapSelectionGameInputProcessor {"__index" Processor})
(set MapSelectionGameInputProcessor.java_implements " GameInputProcessorInterface PlayerGameInputCompositeInterface ")
(do
  (set MapSelectionGameInputProcessor.java_interfaces (fn []
      [GameInputProcessorInterface PlayerGameInputCompositeInterface])))
(var MapSelectionRunnable {})
(set MapSelectionRunnable.__index MapSelectionRunnable)
(set MapSelectionRunnable.className "MapSelectionRunnable")
(set MapSelectionRunnable.javaClassName "org.allbinary.game.input.MapSelectionGameInputProcessor$MapSelectionRunnable")
(setmetatable MapSelectionRunnable {"__index" ABRunnable})
(set MapSelectionGameInputProcessor.MapSelectionRunnable MapSelectionRunnable)
(fn MapSelectionRunnable._init_fields [self]
  (if (= self.inputProcessor nil)
    (do
      (set self.inputProcessor nil))))
(fn MapSelectionRunnable._jinit [self inputProcessor]
  (java_super_init ABRunnable self)
  (MapSelectionRunnable._init_fields self)
  (set self.inputProcessor inputProcessor)
  self)
(fn MapSelectionRunnable.new [...]
  (var self (setmetatable {} MapSelectionRunnable))
  (MapSelectionRunnable._jinit self ...)
  self)
(fn MapSelectionRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} MapSelectionRunnable))
  (MapSelectionRunnable._jinit self ...)
  self)
(fn MapSelectionRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:setRunning true)
      (: (SecondaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (var track (+ (: (self.inputProcessor.preGameSelectorPaintable:getPreGameSelectionForm) "getSelectedIndex") 1))
      (var wave (self.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface:getFirstWaveWithTrack track))
      (: (: (self.inputProcessor.gameCanvas:getLayerManager) "getGameInfo") "setCurrentLevel" wave)
      (self.inputProcessor.gameCanvas:buildGameInit false)
      (: (GameKeyEventHandler.getInstance) "removeListener" (self.inputProcessor:getPlayerGameInput))
      (self:setRunning false)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self:setRunning false)
      (var logUtil (LogUtil.getInstance))
      (var commonStrings (CommonStrings.getInstance))
      (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e))))
(java_overload MapSelectionRunnable "run" 0)
(fn MapSelectionGameInputProcessor._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.gameCanvas nil)
    (do
      (set self.gameCanvas nil)))
  (if (= self.raceTrackGeographicMapInterfaceFactoryInterface nil)
    (do
      (set self.raceTrackGeographicMapInterfaceFactoryInterface nil)))
  (if (= self.preGameSelectorPaintable nil)
    (do
      (set self.preGameSelectorPaintable nil)))
  (set self.inputTimeHelper (TimeDelayHelper.new 650))
  (if (= self.playerGameInput nil)
    (do
      (set self.playerGameInput nil)))
  (if (= self.lockedIndex nil)
    (do
      (set self.lockedIndex 0)))
  (set self.abRunnable (MapSelectionRunnable.newEnclosed self self)))
(fn MapSelectionGameInputProcessor._jinit [self gameCanvas raceTrackGeographicMapInterfaceFactoryInterface mapSelectorPaintable lockedIndex]
  (java_super_init Processor self)
  (MapSelectionGameInputProcessor._init_fields self)
  (set self.gameCanvas gameCanvas)
  (set self.raceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface)
  (set self.preGameSelectorPaintable mapSelectorPaintable)
  (set self.playerGameInput (GameInputProcessorComposite.new "Map Selection" self))
  (set self.lockedIndex lockedIndex)
  self)
(fn MapSelectionGameInputProcessor.new [...]
  (var self (setmetatable {} MapSelectionGameInputProcessor))
  (MapSelectionGameInputProcessor._jinit self ...)
  self)
(fn MapSelectionGameInputProcessor.process [self]
  (: (self:getPlayerGameInput) "update")
  (values))
(java_overload MapSelectionGameInputProcessor "process" 0)
(fn MapSelectionGameInputProcessor.onInput [self list_jf]
  (var size (list_jf:size))
  (var jf_brk_32 false)
  (for [index 0 (- size 1) &until jf_brk_32]
    (var anyType (list_jf:get index))
    (var key (GameKeyEventUtil.getKey anyType))
    (if (or (or (or (rawequal key Canvas.LEFT) (rawequal key Canvas.RIGHT)) (rawequal key Canvas.UP)) (rawequal key Canvas.DOWN))
      (do
        (if (self.inputTimeHelper:isTimeTNT)
          (do
            (: (SecondaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
            (: (self.preGameSelectorPaintable:getPreGameSelectionForm) "processInputKey" key)
            (set jf_brk_32 true)))) (rawequal key Canvas.KEY_NUM0)
      (do
        (var selectedIndex (: (self.preGameSelectorPaintable:getPreGameSelectionForm) "getSelectedIndex"))
        (if (or (< selectedIndex self.lockedIndex) (not (pick-values 1 (: (LockedUtil.getInstance) "isLocked"))))
          (do
            (if (not (pick-values 1 (self.abRunnable:isRunning)))
              (do
                (self.abRunnable:setRunning true)
                (: (ThreadObjectUtil.getInstance) "processThread" self.abRunnable)))
            (set jf_brk_32 true))
          (do
            (: (LockedFeatureNotificationUtil.getInstance) "fire")))))
    (when (not jf_brk_32)
      (list_jf:clear))))
(do
  (java_overload MapSelectionGameInputProcessor "onInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn MapSelectionGameInputProcessor.processInput [self layerManager] nil)
(do
  (java_overload MapSelectionGameInputProcessor "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn MapSelectionGameInputProcessor.initInputProcessors [self] nil)
(java_overload MapSelectionGameInputProcessor "initInputProcessors" 0)
(fn MapSelectionGameInputProcessor.getName [self]
  (tostring self))
(java_overload MapSelectionGameInputProcessor "getName" 0)
(fn MapSelectionGameInputProcessor.getPlayerGameInput [self]
  self.playerGameInput)
(java_overload MapSelectionGameInputProcessor "getPlayerGameInput" 0)
MapSelectionGameInputProcessor

