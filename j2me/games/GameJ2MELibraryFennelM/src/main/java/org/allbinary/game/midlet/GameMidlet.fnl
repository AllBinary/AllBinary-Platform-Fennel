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
;; package org.allbinary.game.midlet
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GameMidlet {})
(tset package.loaded "org.allbinary.game.midlet.GameMidlet" GameMidlet)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
(var NullCanvas (java_lazy "javax.microedition.lcdui.NullCanvas"))
(var MIDletStateChangeException (java_lazy "javax.microedition.midlet.MIDletStateChangeException"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var GameAdStateFactory (java_lazy "org.allbinary.business.advertisement.GameAdStateFactory"))
(var FullScreenUtil (java_lazy "org.allbinary.canvas.FullScreenUtil"))
(var GameStatisticsFactory (java_lazy "org.allbinary.canvas.GameStatisticsFactory"))
(var DebugFactory (java_lazy "org.allbinary.debug.DebugFactory"))
(var DebugInterface (java_lazy "org.allbinary.debug.DebugInterface"))
(var GameAdState (java_lazy "org.allbinary.game.GameAdState"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var GameMode (java_lazy "org.allbinary.game.GameMode"))
(var GameStrings (java_lazy "org.allbinary.game.GameStrings"))
(var GameTypeFactory (java_lazy "org.allbinary.game.GameTypeFactory"))
(var PlayerTypesFactory (java_lazy "org.allbinary.game.PlayerTypesFactory"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var GameOptionsForm (java_lazy "org.allbinary.game.configuration.GameOptionsForm"))
(var GameOptionsFormFactory (java_lazy "org.allbinary.game.configuration.GameOptionsFormFactory"))
(var InGameFeatures (java_lazy "org.allbinary.game.configuration.InGameFeatures"))
(var InGameOptionsForm (java_lazy "org.allbinary.game.configuration.InGameOptionsForm"))
(var InGameOptionsFormFactory (java_lazy "org.allbinary.game.configuration.InGameOptionsFormFactory"))
(var LoadGameForm (java_lazy "org.allbinary.game.configuration.LoadGameForm"))
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var GameFeatureEventHandler (java_lazy "org.allbinary.game.configuration.event.GameFeatureEventHandler"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFormUtil (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFormUtil"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var GamePersistanceSingleton (java_lazy "org.allbinary.game.configuration.persistance.GamePersistanceSingleton"))
(var KeyValuePersistance (java_lazy "org.allbinary.game.configuration.persistance.KeyValuePersistance"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var BasicPaintablesCanvas (java_lazy "org.allbinary.game.displayable.canvas.BasicPaintablesCanvas"))
(var DemoCanvas (java_lazy "org.allbinary.game.displayable.canvas.DemoCanvas"))
(var GameCanvasRunnableInterface (java_lazy "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
(var GameEventHandlerUtil (java_lazy "org.allbinary.game.displayable.canvas.GameEventHandlerUtil"))
(var GameInputMappingCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameInputMappingCanvas"))
(var GameInputMappingInstructionsCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas"))
(var MenuListener (java_lazy "org.allbinary.game.displayable.canvas.MenuListener"))
(var NullGameCanvasRunnable (java_lazy "org.allbinary.game.displayable.canvas.NullGameCanvasRunnable"))
(var TextNotificationUtil (java_lazy "org.allbinary.game.input.TextNotificationUtil"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var HelpPaintable (java_lazy "org.allbinary.game.paint.help.HelpPaintable"))
(var HighScoreCommands (java_lazy "org.allbinary.game.score.HighScoreCommands"))
(var HighScoreCommandsFactory (java_lazy "org.allbinary.game.score.HighScoreCommandsFactory"))
(var HighScoreTextBox (java_lazy "org.allbinary.game.score.displayable.HighScoreTextBox"))
(var HighScoreUtil (java_lazy "org.allbinary.game.score.displayable.HighScoreUtil"))
(var HighScoresCanvas (java_lazy "org.allbinary.game.score.displayable.HighScoresCanvas"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var ResizableListenerHandler (java_lazy "org.allbinary.graphics.ResizableListenerHandler"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var ColorChangeEventHandler (java_lazy "org.allbinary.graphics.color.ColorChangeEventHandler"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var AboutCommandProcessor (java_lazy "org.allbinary.graphics.displayable.screen.AboutCommandProcessor"))
(var AboutPaintableFactory (java_lazy "org.allbinary.graphics.displayable.screen.AboutPaintableFactory"))
(var CommandForm (java_lazy "org.allbinary.graphics.displayable.screen.CommandForm"))
(var WebCommandProcessor (java_lazy "org.allbinary.graphics.displayable.screen.WebCommandProcessor"))
(var AllBinarySensorManager (java_lazy "org.allbinary.input.AllBinarySensorManager"))
(var VirtualKeyboardEventHandler (java_lazy "org.allbinary.input.event.VirtualKeyboardEventHandler"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ClientInformationFactory (java_lazy "org.allbinary.logic.system.security.licensing.ClientInformationFactory"))
(var InApplicationPurchaseFactory (java_lazy "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory"))
(var LockableFeature (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeature"))
(var LockableFeatureFactory (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeatureFactory"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var AllBinaryMediaManager (java_lazy "org.allbinary.media.audio.AllBinaryMediaManager"))
(var MidletStrings (java_lazy "org.allbinary.midlet.MidletStrings"))
(var ProgressMidlet (require "org.allbinary.midlet.ProgressMidlet"))
(var NullThread (java_lazy "org.allbinary.thread.NullThread"))
(var ThreadFactoryUtil (java_lazy "org.allbinary.thread.ThreadFactoryUtil"))
(var ThreadUtil (java_lazy "org.allbinary.thread.ThreadUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var DemoGameMidletEvent (java_lazy "org.allbinary.game.midlet.DemoGameMidletEvent"))
(var DemoGameMidletStateFactory (java_lazy "org.allbinary.game.midlet.DemoGameMidletStateFactory"))
(var GameMidletEventHandler (java_lazy "org.allbinary.game.midlet.GameMidletEventHandler"))
(var GameMidletStateFactory (java_lazy "org.allbinary.game.midlet.GameMidletStateFactory"))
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
(fn java_instanceof [object class]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_11) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_11 jf_val_11
    (do
    false)))
(fn java_is_interface [interface name depth]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_13 true) (set jf_val_13 true))))))
          (if jf_ret_13 jf_val_13
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
  (var class class)
  (while (and (not jf_ret_15) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_15 true) (set jf_val_15 true)))
    (when (not jf_ret_15)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_15 true) (set jf_val_15 true)))
      (when (not jf_ret_15)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_15 true) (set jf_val_15 true))))))
        (when (not jf_ret_15)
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
  (if jf_ret_15 jf_val_15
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
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_24) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_24 true) (set jf_val_24 method)))
    (when (not jf_ret_24)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_24 true) (set jf_val_24 method)))
      (when (not jf_ret_24)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_24 jf_val_24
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
(set GameMidlet.__index GameMidlet)
(set GameMidlet.className "GameMidlet")
(set GameMidlet.javaClassName "org.allbinary.game.midlet.GameMidlet")
(setmetatable GameMidlet {"__index" ProgressMidlet})
(set GameMidlet.java_implements " CommandListener ")
(do
  (set GameMidlet.java_interfaces (fn []
      [CommandListener])))
(fn GameMidlet._init_fields [self]
  (set self.enumerationUtil (EnumerationUtil.getInstance))
  (set self.basicColorFactory (BasicColorFactory.getInstance))
  (set self.features (Features.getInstance))
  (set self.midletStrings (MidletStrings.getInstance))
  (set self.myCommandsFactory (MyCommandsFactory.getInstance))
  (set self.gameStrings (GameStrings.getInstance))
  (set self.gameAdStateFactory (GameAdStateFactory.getInstance))
  (set self.gameStateFactory (GameStateFactory.getInstance))
  (set self.tsUtil (TsUtil.getInstance))
  (set self.DISPLAYABLE " Displayable: ")
  (set self.COMMAND_NAME "command Name/Label: ")
  (set self.NO_COMMAND "No Command")
  (set self.NO_DISPLAYABLE "No Displayable")
  (set self.COMMAND_ACTION (tostring (: (: (StringMaker.new) "append" "GameMidlet::") "append" self.midletStrings.COMMAND_ACTION)))
  (set self.PAUSE_APP_BACKGROUND "pauseAppBackground")
  (set self.UN_PAUSE_APP_BACKGROUND "unPauseAppBackground")
  (set self.aboutCommandProcessor (AboutCommandProcessor.getInstance))
  (set self.webCommandProcessor (WebCommandProcessor.getInstance))
  (set self.gameMidletStateFactory (GameMidletStateFactory.getInstance))
  (set self.gameStartTimeHelper (TimeDelayHelper.new 240))
  (set self.fullScreenUtil (FullScreenUtil.getInstance))
  (if (= self.debugInterface nil)
    (do
      (set self.debugInterface nil)))
  (set self.allbinaryGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
  (set self.thread NullThread.NULL_THREAD)
  (if (= self.loadGameForm nil)
    (do
      (set self.loadGameForm nil)))
  (if (= self.isFullScreen nil)
    (do
      (set self.isFullScreen false)))
  (if (= self.resized nil)
    (do
      (set self.resized false)))
  (set self.startedBefore false))
(fn GameMidlet._jinit [self clientInformationFactory]
  (java_super_init ProgressMidlet self clientInformationFactory)
  (GameMidlet._init_fields self)
  (: (SmallIntegerSingletonFactory.getInstance) "initWithRange" 0x291 6)
  (set self.loadGameForm (CommandForm.getNullCommandForm))
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (progressCanvas:init self)
  (: (GameFeatureEventHandler.getInstance) "addListenerInterface" (ChangedGameFeatureListener.getInstance))
  (: (GamePersistanceSingleton.getInstance) "clear")
  (set self.debugInterface (DebugFactory.getInstance))
  (self:init)
  self)
(fn GameMidlet.new [...]
  (var self (setmetatable {} GameMidlet))
  (GameMidlet._jinit self ...)
  self)
(fn GameMidlet.init [self] nil)
(java_overload GameMidlet "init" 0)
(fn GameMidlet.setDemo [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload GameMidlet "setDemo" 0)
(fn GameMidlet.createGame [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload GameMidlet "createGame" 0)
(fn GameMidlet.mediaShutdown [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload GameMidlet "mediaShutdown" 0)
(fn GameMidlet.stopAll [self] nil)
(java_overload GameMidlet "stopAll" 0)
(fn GameMidlet.pauseApp [self]
  (self:pauseAppBackground true)
  (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
  (: (gameAdState:getAdvertisements) "stopAll")
  (values))
(java_overload GameMidlet "pauseApp" 0)
(fn GameMidlet.pauseAppBackground [self background]
  (self.logUtil:putF self.commonStrings.START self self.PAUSE_APP_BACKGROUND)
  (if (not (rawequal self.allbinaryGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
    (do
      (self.allbinaryGameCanvasRunnableInterface:pause))
    (do
      (self.logUtil:putF "<<<<<< Null" self self.PAUSE_APP_BACKGROUND)))
  (: (AllBinarySensorManager.getInstance) "shutdown")
  (values))
(do
  (java_overload GameMidlet "pauseAppBackground" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn GameMidlet.unPauseApp [self]
  (self:unPauseAppBackground true)
  (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
  (: (gameAdState:getAdvertisements) "startAll")
  (values))
(java_overload GameMidlet "unPauseApp" 0)
(fn GameMidlet.unPauseAppBackground [self background]
  (self.logUtil:putF self.commonStrings.START self self.UN_PAUSE_APP_BACKGROUND)
  (: (AllBinarySensorManager.getInstance) "init")
  (var gameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
  (if (not (rawequal gameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
    (do
      (gameCanvasRunnableInterface:unPause))
    (do
      (self.logUtil:putF "<<<<<< Null" self self.UN_PAUSE_APP_BACKGROUND))))
(do
  (java_overload GameMidlet "unPauseAppBackground" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn GameMidlet.destroyAppInRunnable [self unconditional isProgress]
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (if isProgress
    (do
      (progressCanvas:start)
      (self:commandAction self.myCommandsFactory.SET_DISPLAYABLE progressCanvas)))
  (self:destroyApp unconditional)
  (if isProgress
    (do
      (progressCanvas:end_))))
(do
  (java_overload GameMidlet "destroyAppInRunnable" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "boolean")) (= (type java_a2) "boolean")))))
(fn GameMidlet.destroyApp [self unconditional]
  (var METHOD_NAME "GameMidlet::destroyApp")
  (var (try_ok try_error try_value) (pcall (fn []
      (PreLogUtil.put (tostring (GameStatisticsFactory.getInstance)) self METHOD_NAME)
      (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
      (: (gameAdState:getAdvertisements) "stopAll")
      (if (not (pick-values 1 (self:isDestroyed)))
        (do
          (self:stopGameCanvasRunnableInterface)
          (self:setGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
          (self:mediaShutdown))
        (do
          (self.logUtil:putF "Midlet Managment Error: Midlet Should Only Be Destroyed Once" self METHOD_NAME)))
      ((java_super ProgressMidlet "destroyApp" 1) self true)
      (PreLogUtil.put self.commonStrings.END self METHOD_NAME)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self METHOD_NAME e)))
  (self.logUtil:putF self.commonStrings.END self METHOD_NAME)
  (values))
(do
  (java_overload GameMidlet "destroyApp" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn GameMidlet.startApp [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
      (: (gameAdState:getAdvertisements) "startAll")
      (var START_APP "startApp")
      (self.logUtil:putF self.commonStrings.START self START_APP)
      (var gameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
      (if (rawequal gameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
        (do
          (self.gameMidletStateFactory:setCurrentGameState self.gameStateFactory.NO_GAME_STATE)
          (self:setDemo))
        (do
          (self.logUtil:putF "GameCanvasRunnableInterface is available" self START_APP)
          (if (rawequal gameCanvasRunnableInterface (self:getCurrentDisplayable))
            (do
              (self:unPauseAppBackground false))
            (do
              (self.logUtil:putF "GameCanvasRunnableInterface is not current displayable" self START_APP))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "startApp" e)
      (self:destroyApp false)
      (self:notifyDestroyed))))
(java_overload GameMidlet "startApp" 0)
(fn GameMidlet.commandAction [self command displayable]
  (var (try_ok try_error try_value) (pcall (fn []
      (var displayableAsString self.NO_DISPLAYABLE)
      (if (not (rawequal displayable nil))
        (do
          (set displayableAsString (tostring displayable))))
      (var label self.NO_COMMAND)
      (if (not (rawequal command nil))
        (do
          (set label (command:getLabel))))
      (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.COMMAND_NAME) "append" label) "append" self.DISPLAYABLE) "append" displayableAsString)) self self.COMMAND_ACTION)
      (var gameCommandsFactory (GameCommandsFactory.getInstance))
      (var allbinaryGameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
      (var gameCanvasRunnableInterface allbinaryGameCanvasRunnableInterface)
      (if (rawequal command gameCommandsFactory.SHOW_GAME_CANVAS)
        (do
          (if (and (not (rawequal (: (self:getDisplay) "getCurrent") gameCanvasRunnableInterface)) (not (rawequal (allbinaryGameCanvasRunnableInterface:getType) (NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE:getType))))
            (do
              (self:setDisplay gameCanvasRunnableInterface)))
          (self:unPauseAppBackground false)) (rawequal command gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
        (do
          (var menuListener displayable)
          (menuListener:close)
          (self:setDisplay gameCanvasRunnableInterface)
          (self:unPauseAppBackground false)) (rawequal command gameCommandsFactory.EXIT_COMMAND)
        (do
          (if (rawequal (: (: (GameMidletEventHandler.getInstance) "getEventListenerInterfaceListP") "size") 0)
            (do
              (self:exitProgress true)))
          (: (GameMidletEventHandler.getInstance) "fireEvent" (DemoGameMidletEvent.new self (. (DemoGameMidletStateFactory.getInstance) "NONE")))) (rawequal command gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND)
        (do
          (self:exitProgress false)) (or (or (rawequal command gameCommandsFactory.START_COMMAND) (rawequal command gameCommandsFactory.RESTART_COMMAND)) (rawequal command gameCommandsFactory.CONTINUE_COMMAND))
        (do
          (if (or (not (rawequal (self.gameMidletStateFactory:getCurrentGameState) self.gameStateFactory.PLAYING_GAME_STATE)) (rawequal command gameCommandsFactory.RESTART_COMMAND))
            (do
              (if (self.gameStartTimeHelper:isTimeTNT)
                (do
                  (if (and (rawequal command gameCommandsFactory.START_COMMAND) (self:isDemoLoading))
                    (do
                      (self.logUtil:putF "Trying to Start Game Before Loading Complete" self self.midletStrings.COMMAND_ACTION))
                    (do
                      (set self.startedBefore true)
                      (self:createGame)
                      (self.gameMidletStateFactory:setCurrentGameState self.gameStateFactory.PLAYING_GAME_STATE))))
                (do
                  (self.logUtil:putF "Starting Game Too Often" self self.midletStrings.COMMAND_ACTION))))
            (do
              (self.logUtil:putF "Already in playing state" self self.COMMAND_ACTION)))) (rawequal command gameCommandsFactory.BUY_COMMAND)
        (do
          (var inApplicationPurchaseFactory (InApplicationPurchaseFactory.getInstance))
          (var list_jf (: (LockableFeatureFactory.getInstance) "getList"))
          (var lockableFeature (list_jf:get 0))
          (if (and (> (list_jf:size) 0) (not (pick-values 1 (inApplicationPurchaseFactory:isPurchased lockableFeature))))
            (do
              (inApplicationPurchaseFactory:purchase lockableFeature))
            (do
              (: (TextNotificationUtil.getInstance) "fireSuccess" "Already Purchased")))) (rawequal command gameCommandsFactory.QUIT_COMMAND)
        (do
          (if (self.gameStartTimeHelper:isTimeTNT)
            (do
              (if (java_instanceof displayable HighScoreTextBox)
                (do
                  (var menuListener displayable)
                  (menuListener:close)))
              (self:stopGameCanvasRunnableInterface)
              (self.gameMidletStateFactory:setCurrentGameState self.gameStateFactory.NO_GAME_STATE)
              (self:setDemo)))) (rawequal command self.myCommandsFactory.RESUME_COMMAND)
        (do
          (self:unPauseAppBackground false)) (rawequal command self.myCommandsFactory.PAUSE_COMMAND)
        (do
          (self:pauseAppBackground false)) (rawequal command self.myCommandsFactory.SET_DISPLAYABLE)
        (do
          (self:pauseAppBackground false)
          (self:setDisplay displayable)) (rawequal command gameCommandsFactory.SET_MENU_DISPLAYABLE)
        (do
          (self:pauseAppBackground false)
          (var menuListener displayable)
          (menuListener:open)
          (self:setDisplay displayable)) (rawequal command gameCommandsFactory.START_TRACE)
        (do
          (self.debugInterface:start)
          (var gameCanvas allbinaryGameCanvasRunnableInterface)
          (gameCanvas:addCommand gameCommandsFactory.STOP_TRACE)
          (gameCanvas:removeCommand gameCommandsFactory.START_TRACE)) (rawequal command gameCommandsFactory.STOP_TRACE)
        (do
          (self:pauseAppBackground false)
          (self.debugInterface:stop)
          (self:unPauseAppBackground false)
          (var gameCanvas allbinaryGameCanvasRunnableInterface)
          (gameCanvas:addCommand gameCommandsFactory.START_TRACE)
          (gameCanvas:removeCommand gameCommandsFactory.STOP_TRACE)) (rawequal command gameCommandsFactory.DEFAULT_OPTIONS)
        (do
          (var tempDisplayable displayable)
          (if (java_instanceof tempDisplayable GameOptionsForm)
            (do
              (: (GameFeatureFormUtil.getInstance) "setDefault" tempDisplayable)))) (rawequal command GameInputMappingInstructionsCanvas.DISPLAY)
        (do
          (var tempDisplayable displayable)
          (if (java_instanceof tempDisplayable GameInputMappingCanvas)
            (do
              (var gameInputMappingCanvas tempDisplayable)
              (gameInputMappingCanvas:update)))
          (self:commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self:getInputMappingInstructionsCanvas))) (: (HighScoreCommandsFactory.getInstance) "isHighScoreCommand" command)
        (do
          (var tempDisplayable displayable)
          (if (java_instanceof tempDisplayable HighScoresCanvas)
            (do
              (var highScoresCanvas tempDisplayable)
              (highScoresCanvas:updateCommand command)))) (rawequal command (. (HighScoreCommands.getInstance) "DISPLAY"))
        (do
          (self:commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self:createHighScoresCanvas))) (rawequal command GameInputMappingInstructionsCanvas.CLOSE)
        (do
          (var menuListener displayable)
          (menuListener:close)
          (self:commandAction GameInputMappingCanvas.DISPLAY NullCanvas.NULL_CANVAS)) (rawequal command GameInputMappingCanvas.DISPLAY)
        (do
          (if (J2MEUtil.isHTML)
            (do
              (self:pauseAppBackground false)))
          (self:commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self:getInputMappingCanvas))) (rawequal command GameInputMappingCanvas.DEFAULT)
        (do
          (var tempDisplayable displayable)
          (if (java_instanceof tempDisplayable GameInputMappingCanvas)
            (do
              (var gameInputMappingCanvas tempDisplayable)
              (gameInputMappingCanvas:setDefault)))) (rawequal command InGameOptionsForm.DISPLAY)
        (do
          (self:pauseAppBackground false)
          (var progressCanvas (ProgressCanvasFactory.getInstance))
          (progressCanvas:addNormalPortion 50 "In Game Options")
          (var layerManager (self:createGameLayerManager))
          (var inGameOptionsFormFactory (InGameOptionsFormFactory.getInstance))
          (inGameOptionsFormFactory:init self (InGameFeatures.new) "Options In Game" (layerManager:getBackgroundBasicColor) (layerManager:getForegroundBasicColor))
          (var inGameOptionsForm (inGameOptionsFormFactory:get))
          (inGameOptionsForm:setItemStateListener allbinaryGameCanvasRunnableInterface)
          (self:commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE inGameOptionsForm)) (rawequal command InGameOptionsForm.DEFAULT)
        (do
          (var inGameOptionsForm (: (InGameOptionsFormFactory.getInstance) "get"))
          (: (GameFeatureFormUtil.getInstance) "setDefault" inGameOptionsForm)) (rawequal command gameCommandsFactory.DISPLAY_OPTIONS)
        (do
          (AllBinaryMediaManager.setMuted true)
          (self:stopAll)
          (var mainFeatureFactory (MainFeatureFactory.getInstance))
          (set self.isFullScreen (self.features:isFeature mainFeatureFactory.FULL_SCREEN))
          (: (ResizableListenerHandler.getInstance) "fireEvent" true)
          (self:setResized false)
          (self:commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self:getGameOptionsForm))) (rawequal command gameCommandsFactory.CLOSE_OPTIONS)
        (do
          (: (ResizableListenerHandler.getInstance) "fireEvent" false)
          (self:commandAction gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS displayable)
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Close isFullScreen/change: ")
          (stringBuffer:appendboolean self.isFullScreen)
          (stringBuffer:appendboolean (self.fullScreenUtil:isScreenChange self.isFullScreen))
          (stringBuffer:append " isResized: ")
          (stringBuffer:appendboolean (self:isResized))
          (PreLogUtil.put (tostring stringBuffer) self self.COMMAND_ACTION)
          (if (or (self:isResized) (self.fullScreenUtil:isScreenChange self.isFullScreen))
            (do
              (self:updateFullScreen)))
          (AllBinaryMediaManager.setMuted false)) (rawequal command gameCommandsFactory.DISPLAY_LOAD_FORM)
        (do
          (self:pauseAppBackground false)
          (var keyValuePersistance (GamePersistanceSingleton.getInstance))
          (keyValuePersistance:clear)
          (keyValuePersistance:loadAll self.abeClientInformation)
          (if (rawequal (self:getLoadGameForm) (CommandForm.getNullCommandForm))
            (do
              (var layerManager (self:createGameLayerManager))
              (self:setLoadGameForm (LoadGameForm.new self "Load Game" (layerManager:getBackgroundBasicColor) (layerManager:getForegroundBasicColor))))
            (do
              (: (self:getLoadGameForm) "update")))
          (self:commandAction gameCommandsFactory.SET_MENU_DISPLAYABLE (self:getLoadGameForm))) (rawequal command gameCommandsFactory.LOAD_FILE)
        (do
          (var loadGameForm (self:getLoadGameForm))
          (var index (loadGameForm:getSelectedId))
          (if (not (rawequal index (- 1)))
            (do
              (var keyValuePersistance (GamePersistanceSingleton.getInstance))
              (self:setStartStateHashtable (keyValuePersistance:get index))
              (var menuListener (self:getLoadGameForm))
              (menuListener:close)
              (PreLogUtil.put (tostring (BasicMotionGesturesHandler.getInstance)) self self.COMMAND_ACTION)
              (self:commandAction gameCommandsFactory.START_COMMAND NullCanvas.NULL_CANVAS)
              (PreLogUtil.put (tostring (BasicMotionGesturesHandler.getInstance)) self self.COMMAND_ACTION)))) (rawequal command gameCommandsFactory.DELETE_FILE)
        (do
          (var loadGameForm (self:getLoadGameForm))
          (var index (loadGameForm:getSelectedText))
          (if (not (rawequal index (- 1)))
            (do
              (var keyValuePersistance (GamePersistanceSingleton.getInstance))
              (keyValuePersistance:delete self.abeClientInformation index)
              (keyValuePersistance:clear)
              (keyValuePersistance:loadAllSize self.abeClientInformation 1)
              (: (self:getLoadGameForm) "update")))) (rawequal command gameCommandsFactory.SAVE)
        (do
          (var keyValuePersistance (GamePersistanceSingleton.getInstance))
          (self:pauseAppBackground false)
          (keyValuePersistance:save self.abeClientInformation (self:getCurrentStateHashtable))
          (self:unPauseAppBackground false)) (rawequal command HighScoreUtil.SUBMIT_TEXTBOX_COMMAND)
        (do
          (self.logUtil:putF "Submitted Score" self self.COMMAND_ACTION)
          (if (java_instanceof displayable HighScoreTextBox)
            (do
              (var highScoreTextBox displayable)
              (set highScoreTextBox.submitted true)))
          (allbinaryGameCanvasRunnableInterface:setHighScoreSubmitted true)
          (self:commandAction gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS displayable)) (rawequal command gameCommandsFactory.DISPLAY_ABOUT)
        (do
          (self.aboutCommandProcessor:process self gameCommandsFactory.SET_MENU_DISPLAYABLE (self:getAboutCanvas))) (rawequal command gameCommandsFactory.OPEN_WEB_URL)
        (do
          (self.webCommandProcessor:process self gameCommandsFactory.OPEN_WEB_URL NullCanvas.NULL_CANVAS)) (rawequal command gameCommandsFactory.TOGGLE_KEYBOARD)
        (do
          (var virtualKeyboardEventHandler (VirtualKeyboardEventHandler.getInstance))
          (virtualKeyboardEventHandler:fireEvent virtualKeyboardEventHandler.SHOW_EVENT)) (rawequal (self.tsUtil:compareTo (command:getLabel) (gameCommandsFactory.TOGGLE_FULLSCREEN:getLabel)) 0)
        (do
          (var mainFeatureFactory (MainFeatureFactory.getInstance))
          (var isFullScreen (self.features:isFeature mainFeatureFactory.FULL_SCREEN))
          (if isFullScreen
            (do
              (self.features:removeDefault mainFeatureFactory.FULL_SCREEN))
            (do
              (self.features:addDefault mainFeatureFactory.FULL_SCREEN)))
          (self:updateFullScreen))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (tostring (: (: (StringMaker.new) "append" self.commonStrings.EXCEPTION_LABEL) "append" (command:getLabel))) self self.midletStrings.COMMAND_ACTION e)
      (if (not (rawequal command (. (GameCommandsFactory.getInstance) "EXIT_COMMAND")))
        (do
          (self:exitProgress false))))))
(do
  (java_overload GameMidlet "commandAction" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Command"))) (or (= java_a2 nil) (java_is java_a2 "Displayable"))))))
(fn GameMidlet.updateFullScreen [self]
  (var mainFeatureFactory (MainFeatureFactory.getInstance))
  (var isFullScreen (self.features:isFeature mainFeatureFactory.FULL_SCREEN))
  (var displayable (: (self:getDisplay) "getCurrent"))
  (if (java_instanceof displayable Canvas)
    (do
      (var canvas displayable)
      (canvas:setFullScreenMode isFullScreen))))
(java_overload GameMidlet "updateFullScreen" 0)
(fn GameMidlet.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload GameMidlet "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn GameMidlet.getInputMappingInstructionsCanvas [self]
  (GameInputMappingInstructionsCanvas.new self (self:createGameLayerManager)))
(java_overload GameMidlet "getInputMappingInstructionsCanvas" 0)
(fn GameMidlet.getInputMappingCanvas [self]
  (GameInputMappingCanvas.new self.abeClientInformation self (self:createGameLayerManager) (self:getHelpPaintable)))
(java_overload GameMidlet "getInputMappingCanvas" 0)
(fn GameMidlet.getAboutCanvas [self]
  (BasicPaintablesCanvas.new self (. (CanvasStrings.getInstance) "ABOUT") (self:createGameLayerManager) (. (AboutPaintableFactory.getInstance) "paintableArray")))
(java_overload GameMidlet "getAboutCanvas" 0)
(fn GameMidlet.getHelpPaintable [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload GameMidlet "getHelpPaintable" 0)
(fn GameMidlet.createHighScoresCanvas [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload GameMidlet "createHighScoresCanvas" 0)
(fn GameMidlet.startGameCanvasRunnableInterface [self]
  (var threadFactoryUtil (ThreadFactoryUtil.getInstance))
  (set self.thread (threadFactoryUtil:getInstanceGameCanvasRunnable self.allbinaryGameCanvasRunnableInterface))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Thread Priority: ") "appendint" (java_int (self.thread:getPriority)))) self "startGameCanvasRunnableInterface")
  (self.allbinaryGameCanvasRunnableInterface:setThread self.thread)
  (threadFactoryUtil:start self.thread)
  (values))
(java_overload GameMidlet "startGameCanvasRunnableInterface" 0)
(fn GameMidlet.stopGameCanvasRunnableInterface [self]
  (self.logUtil:putF self.commonStrings.START self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
  (: (GameNotificationEventHandler.getInstance) "removeAllListeners")
  (: (ColorChangeEventHandler.getInstance) "removeAllListeners")
  (GameEventHandlerUtil.removeAllListeners)
  (var gameCanvasRunnableInterface self.allbinaryGameCanvasRunnableInterface)
  (if (not (rawequal gameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
    (do
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Set Running False: ") "append" (tostring gameCanvasRunnableInterface))) self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
      (gameCanvasRunnableInterface:setRunning false))
    (do
      (self.logUtil:putF "StopGame - Could Not Stop" self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)))
  (: (ThreadUtil.getInstance) "join" self.thread)
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (if (self.features:isFeature (. (MainFeatureFactory.getInstance) "LOAD_ALL"))
    (do
      (progressCanvas:addNormalPortion 50 "Stopped Game Runnable"))
    (do
      (progressCanvas:addNormalPortion 50 "Stopped Main Runnable")))
  (self.logUtil:putF self.commonStrings.END self self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
  (values))
(java_overload GameMidlet "stopGameCanvasRunnableInterface" 0)
(fn GameMidlet.getGameCanvasRunnableInterface [self]
  self.allbinaryGameCanvasRunnableInterface)
(java_overload GameMidlet "getGameCanvasRunnableInterface" 0)
(fn GameMidlet.setGameCanvasRunnableInterface [self gameCanvasRunnableInterface]
  (set self.allbinaryGameCanvasRunnableInterface gameCanvasRunnableInterface))
(do
  (java_overload GameMidlet "setGameCanvasRunnableInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameCanvasRunnableInterface"))))))
(fn GameMidlet.createGameLayerManager [self]
  (var gameInfo (GameInfo.new (. (GameTypeFactory.getInstance) "SINGLE_PLAYER") GameMode.SERVER (. (PlayerTypesFactory.getInstance) "PLAYER_TYPE_ONE") 1 1))
  (AllBinaryGameLayerManager.new self.basicColorFactory.BLACK self.basicColorFactory.WHITE gameInfo))
(java_overload GameMidlet "createGameLayerManager" 0)
(fn GameMidlet.getGameOptionsForm [self]
  (var layerManager (self:createGameLayerManager))
  (: (GameOptionsFormFactory.getInstance) "init" self "Game Options" (layerManager:getBackgroundBasicColor) (layerManager:getForegroundBasicColor)))
(java_overload GameMidlet "getGameOptionsForm" 0)
(fn GameMidlet.save [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.SAVE)
  (var hashtable (self:getCurrentStateHashtable))
  (: (GamePersistanceSingleton.getInstance) "save" self.abeClientInformation hashtable)
  (values))
(java_overload GameMidlet "save" 0)
(fn GameMidlet.getCurrentStateHashtable [self]
  (self.logUtil:putF self.commonStrings.START self "getCurrentStateHashtable")
  (var hashtable (: (StdUtil.getInstance) "createHashtable"))
  (if (not (rawequal self.allbinaryGameCanvasRunnableInterface NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE))
    (do
      (var currentHashtable (self.allbinaryGameCanvasRunnableInterface:getCurrentStateHashtable))
      (var enumeration (currentHashtable:keys))
      (var key nil)
      (while (self.enumerationUtil:hasMoreElements enumeration)
        (set key (self.enumerationUtil:nextElement enumeration))
        (hashtable:put key (currentHashtable:get key)))))
  hashtable)
(java_overload GameMidlet "getCurrentStateHashtable" 0)
(fn GameMidlet.setLoadGameForm [self loadGameForm]
  (set self.loadGameForm loadGameForm))
(do
  (java_overload GameMidlet "setLoadGameForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LoadGameForm"))))))
(fn GameMidlet.getLoadGameForm [self]
  self.loadGameForm)
(java_overload GameMidlet "getLoadGameForm" 0)
(fn GameMidlet.setResized [self resized]
  (set self.resized resized))
(do
  (java_overload GameMidlet "setResized" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn GameMidlet.isResized [self]
  self.resized)
(java_overload GameMidlet "isResized" 0)
(fn GameMidlet.isDemoLoading [self]
  (var jf_ret_87 false)
  (var jf_val_87 nil)
  (if self.startedBefore
    (do
      false)
    (do
      (var displayable (: (self:getDisplay) "getCurrent"))
      (if (java_instanceof displayable DemoCanvas)
        (do
          (var demoCanvas displayable)
          (if (demoCanvas:isDemoLoading)
            (do
              (set jf_ret_87 true) (set jf_val_87 true)))))
      (if jf_ret_87 jf_val_87
        (do
        false)))))
(java_overload GameMidlet "isDemoLoading" 0)
GameMidlet

