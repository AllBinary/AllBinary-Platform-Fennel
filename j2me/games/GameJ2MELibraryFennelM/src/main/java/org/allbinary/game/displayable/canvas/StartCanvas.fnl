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
;; package org.allbinary.game.displayable.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StartCanvas {})
(tset package.loaded "org.allbinary.game.displayable.canvas.StartCanvas" StartCanvas)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var IndexedAnimationBehavior (java_lazy "org.allbinary.animation.IndexedAnimationBehavior"))
(var SpecialAnimation (java_lazy "org.allbinary.animation.special.SpecialAnimation"))
(var GameAdStateFactory (java_lazy "org.allbinary.business.advertisement.GameAdStateFactory"))
(var BaseGameStatistics (java_lazy "org.allbinary.canvas.BaseGameStatistics"))
(var CustomGameMenuUtil (java_lazy "org.allbinary.canvas.CustomGameMenuUtil"))
(var FullScreenUtil (java_lazy "org.allbinary.canvas.FullScreenUtil"))
(var GameStatisticsFactory (java_lazy "org.allbinary.canvas.GameStatisticsFactory"))
(var RunnableCanvas (require "org.allbinary.canvas.RunnableCanvas"))
(var GameAdState (java_lazy "org.allbinary.game.GameAdState"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var BasicBuildGameInitializerFactory (java_lazy "org.allbinary.game.init.BasicBuildGameInitializerFactory"))
(var GameInitializationUtil (java_lazy "org.allbinary.game.init.GameInitializationUtil"))
(var GameInputStrings (java_lazy "org.allbinary.game.input.GameInputStrings"))
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var PlatformInputMappingFactory (java_lazy "org.allbinary.game.input.PlatformInputMappingFactory"))
(var DownGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.DownGameKeyEventHandler"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GameKeyEventFactory (java_lazy "org.allbinary.game.input.event.GameKeyEventFactory"))
(var GameKeyEventHandler (java_lazy "org.allbinary.game.input.event.GameKeyEventHandler"))
(var UpGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.UpGameKeyEventHandler"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var SWTUtil (java_lazy "org.allbinary.game.layer.SWTUtil"))
(var DemoGameMidlet (java_lazy "org.allbinary.game.midlet.DemoGameMidlet"))
(var HighScoreCommands (java_lazy "org.allbinary.game.score.HighScoreCommands"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
(var HighScoresFactoryInterface (java_lazy "org.allbinary.game.score.HighScoresFactoryInterface"))
(var HighScoresHelper (java_lazy "org.allbinary.game.score.HighScoresHelper"))
(var HighScoresPaintable (java_lazy "org.allbinary.game.score.HighScoresPaintable"))
(var NullHighScoresSingletonFactory (java_lazy "org.allbinary.game.score.NullHighScoresSingletonFactory"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var ResizableListenerHandler (java_lazy "org.allbinary.graphics.ResizableListenerHandler"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var DisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler"))
(var DisplayChangeEventListener (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventListener"))
(var FormType (java_lazy "org.allbinary.graphics.form.FormType"))
(var FormTypeFactory (java_lazy "org.allbinary.graphics.form.FormTypeFactory"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var CurrentDisplayableFactory (java_lazy "org.allbinary.graphics.opengles.CurrentDisplayableFactory"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var OpenGLThreadUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLThreadUtil"))
(var InitUpdatePaintable (java_lazy "org.allbinary.graphics.paint.InitUpdatePaintable"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var StatePaintable (java_lazy "org.allbinary.graphics.paint.StatePaintable"))
(var StatePaintableFactory (java_lazy "org.allbinary.graphics.paint.StatePaintableFactory"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var InApplicationPurchaseFactory (java_lazy "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory"))
(var LockableFeature (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeature"))
(var LockableFeatureFactory (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeatureFactory"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var AllBinaryMediaManager (java_lazy "org.allbinary.media.audio.AllBinaryMediaManager"))
(var EarlySoundsFactory (java_lazy "org.allbinary.media.audio.EarlySoundsFactory"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GameCanvasRunnableInterface (require "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
(var MenuListener (require "org.allbinary.game.displayable.canvas.MenuListener"))
(var BasicMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.BasicMenuInputProcessor"))
(var FormUtil (java_lazy "org.allbinary.game.displayable.canvas.FormUtil"))
(var GameInputMappingCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameInputMappingCanvas"))
(var GameRunnable (java_lazy "org.allbinary.game.displayable.canvas.GameRunnable"))
(var NoMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.NoMenuInputProcessor"))
(var NullWaitGameRunnable (java_lazy "org.allbinary.game.displayable.canvas.NullWaitGameRunnable"))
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_25 false)
      (while (and (not jf_brk_25) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_25 true)))
        (when (not jf_brk_25)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set StartCanvas.__index StartCanvas)
(set StartCanvas.className "StartCanvas")
(set StartCanvas.javaClassName "org.allbinary.game.displayable.canvas.StartCanvas")
(setmetatable StartCanvas {"__index" RunnableCanvas})
(set StartCanvas.java_implements " GameCanvasRunnableInterface MenuListener DisplayChangeEventListener ")
(do
  (set StartCanvas.java_interfaces (fn []
      [GameCanvasRunnableInterface MenuListener DisplayChangeEventListener])))
(fn StartCanvas._init_fields [self]
  (set self.basicColorFactory (BasicColorFactory.getInstance))
  (set self.features (Features.getInstance))
  (set self.openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (set self.myCommandsFactory (MyCommandsFactory.getInstance))
  (set self.gameAdStateFactory (GameAdStateFactory.getInstance))
  (set self.gameStateFactory (GameStateFactory.getInstance))
  (set self.gameInputStrings (GameInputStrings.getInstance))
  (set self.formUtil (FormUtil.getInstance))
  (set self.basicGameDemoPaintable_pStartCanvas (StatePaintableFactory.getInstance))
  (set self.specialAnimationInterface_pStartCanvas (SpecialAnimation.getInstance))
  (set self.paintedSpecialAnimationInterface (SpecialAnimation.getInstance))
  (set self.fullScreenUtil_pStartCanvas (FullScreenUtil.getInstance))
  (set self.highScoresHelper_pStartCanvas (HighScoresHelper.new))
  (set self.realHighScoresPaintable_pStartCanvas (HighScoresPaintable.new))
  (set self.highScoresPaintable_pStartCanvas (NullPaintable.getInstance))
  (set self.state_pStartCanvas 0)
  (set self.timeDelayHelper_pStartCanvas (TimeDelayHelper.new 6000))
  (if (= self.highScoresFactoryInterface_pStartCanvas nil)
    (do
      (set self.highScoresFactoryInterface_pStartCanvas nil)))
  (set self.menuInputProcessor_pStartCanvas (NoMenuInputProcessor.getInstance))
  (set self.menuForm_pStartCanvas (ScrollSelectionForm.getNullScrollSelectionForm))
  (if (= self.gameInitializationInterfaceFactoryInterface_pStartCanvas nil)
    (do
      (set self.gameInitializationInterfaceFactoryInterface_pStartCanvas nil)))
  (if (= self.initialized_pStartCanvas nil)
    (do
      (set self.initialized_pStartCanvas false)))
  (set self.defaultPaintableInterface_pStartCanvas (NullPaintable.getInstance))
  (set self.paintableInterface_pStartCanvas (NullPaintable.getInstance))
  (if (= self.overlayPaintable_pStartCanvas nil)
    (do
      (set self.overlayPaintable_pStartCanvas nil)))
  (set self.tempWait_pStartCanvas (. (NullWaitGameRunnable.getInstance) "WAIT"))
  (set self.inputToGameKeyMapping_pStartCanvas (: (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance") "getInputMapping"))
  (set self.gameRunnable (NullWaitGameRunnable.getInstance))
  (set self.progressPaintable_pStartCanvas (ProgressCanvasFactory.getLazyInstance))
  (set self.isSingleKeyRepeatableProcessing_pStartCanvas (self.features:isFeature (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")))
  (set self.NONE_pStartCanvas (. (GameKeyFactory.getInstance) "NONE"))
  (set self.gameKeyEventFactory_pStartCanvas (GameKeyEventFactory.getInstance))
  (set self.SET_STATE_pStartCanvas "setState")
  (set self.baseGameStatistics_pStartCanvas (GameStatisticsFactory.getInstance)))
(fn StartCanvas._jinit [self abeClientInformation commandListener highScoresFactoryInterface paintable overlayPaintable gameInitializationInterfaceFactoryInterface isContinue]
  (java_super_init RunnableCanvas self commandListener (. (CurrentDisplayableFactory.getInstance) "DEFAULT_CHILD_NAME_LIST") true)
  (StartCanvas._init_fields self)
  (self:setWait (. (NullWaitGameRunnable.getInstance) "WAIT"))
  (set self.gameInitializationInterfaceFactoryInterface_pStartCanvas gameInitializationInterfaceFactoryInterface)
  (: (GameInitializationUtil.getInstance) "initDemo" abeClientInformation self gameInitializationInterfaceFactoryInterface)
  (: (ResizableListenerHandler.getInstance) "fireEvent" false)
  (set self.overlayPaintable_pStartCanvas overlayPaintable)
  (set self.highScoresFactoryInterface_pStartCanvas highScoresFactoryInterface)
  (self:setDefaultPaintableInterface paintable)
  (self:setPaintableInterface (self:getDefaultPaintableInterface))
  (if isContinue
    (do
      (self:addCommand (. (GameCommandsFactory.getInstance) "CONTINUE_COMMAND"))))
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (GameFeatureFactory.getInstance) "SOUND"))
    (do
      (self:mediaInit)))
  (: (DisplayChangeEventHandler.getInstance) "addListenerInterface" self)
  self)
(fn StartCanvas.new [...]
  (var self (setmetatable {} StartCanvas))
  (StartCanvas._jinit self ...)
  self)
(fn StartCanvas.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload StartCanvas "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn StartCanvas.onDisplayChangeEvent [self displayChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (var scrollSelectionForm (self:getMenuForm))
      (if (not (rawequal scrollSelectionForm nil))
        (do
          (var formType (: (FormTypeFactory.getInstance) "getFormType"))
          (var rectangle (self.formUtil:createFormRectangle))
          (scrollSelectionForm:init rectangle formType)))
      (self.overlayPaintable_pStartCanvas:init)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload StartCanvas "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent")))) "ClassOrInterfaceType:DisplayChangeEvent"))
(fn StartCanvas.getCustomCommands [self]
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (if (J2MEUtil.isHTML)
    (do
      (var commandArray [gameCommandsFactory.START_COMMAND (. (HighScoreCommands.getInstance) "DISPLAY") GameInputMappingCanvas.DISPLAY gameCommandsFactory.DISPLAY_ABOUT])
      commandArray)
    (do
      (var commandList (BasicArrayListD.new))
      (commandList:add gameCommandsFactory.START_COMMAND)
      (var inApplicationPurchaseFactory (InApplicationPurchaseFactory.getInstance))
      (if (inApplicationPurchaseFactory:isEnabled)
        (do
          (var list_jf (: (LockableFeatureFactory.getInstance) "getList"))
          (if (and (> (list_jf:size) 0) (not (pick-values 1 (inApplicationPurchaseFactory:isPurchased (list_jf:get 0)))))
            (do
              (commandList:add gameCommandsFactory.BUY_COMMAND)))))
      (commandList:add (. (HighScoreCommands.getInstance) "DISPLAY"))
      (var (try_ok try_error try_value) (pcall (fn []
      (var isOverScan (: (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance") "isOverScan"))
      (if SWTUtil.isSWT
        (do
          (commandList:add GameInputMappingCanvas.DISPLAY)) (not isOverScan)
        (do
          (commandList:add gameCommandsFactory.DISPLAY_OPTIONS)
          (commandList:add gameCommandsFactory.DISPLAY_LOAD_FORM)
          (commandList:add GameInputMappingCanvas.DISPLAY))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (commandList:add gameCommandsFactory.DISPLAY_ABOUT)
      (var commandArray (commandList:toArray))
      commandArray)))
(java_overload StartCanvas "getCustomCommands" 0 nil "")
(fn StartCanvas.initCommands [self cmdListener]
  (self:removeAllCommands)
  (var commandArray (self:getCustomCommands))
  (var size (or commandArray.n (length commandArray)))
  (for [index 0 (- size 1)]
    (self:addCommand (. commandArray (+ index 1))))
  (CustomGameMenuUtil.add self)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload StartCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn StartCanvas.initPostPaint [self] nil)
(java_overload StartCanvas "initPostPaint" 0 nil "")
(fn StartCanvas.mediaInit [self]
  (AllBinaryMediaManager.init (EarlySoundsFactory.getInstance))
  (values))
(java_overload StartCanvas "mediaInit" 0 nil "")
(fn StartCanvas.itemStateChanged [self item]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (values))
(do
  (java_overload StartCanvas "itemStateChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Item")))) "ClassOrInterfaceType:Item"))
(fn StartCanvas.initMenu [self]
  (self:close)
  (self:open)
  (values))
(java_overload StartCanvas "initMenu" 0 nil "")
(fn StartCanvas.open [self]
  (: (BasicMotionGesturesHandler.getInstance) "addListenerInterface" (self:getMenuInputProcessor))
  (: (GameKeyEventHandler.getInstance) "addListener" (self:getMenuInputProcessor))
  (values))
(java_overload StartCanvas "open" 0 nil "")
(fn StartCanvas.close [self]
  (: (BasicMotionGesturesHandler.getInstance) "removeListener" (self:getMenuInputProcessor))
  (: (GameKeyEventHandler.getInstance) "removeListener" (self:getMenuInputProcessor))
  (values))
(java_overload StartCanvas "close" 0 nil "")
(fn StartCanvas.getSourceId [self]
  StartCanvas.id)
(java_overload StartCanvas "getSourceId" 0 nil "")
(fn StartCanvas.keyPressed [self keyCode]
  (self:keyPressedByDevice keyCode 0)
  (values))
(do
  (java_overload StartCanvas "keyPressed" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn StartCanvas.keyReleased [self keyCode]
  (self:keyReleasedByDevice keyCode 0)
  (values))
(do
  (java_overload StartCanvas "keyReleased" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn StartCanvas.keyRepeated [self keyCode]
  (self:keyRepeatedByDevice keyCode 0)
  (values))
(do
  (java_overload StartCanvas "keyRepeated" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn StartCanvas.keyPressedByDevice [self keyCode deviceId]
  (self:addGameKeyEvent keyCode false)
  (values))
(do
  (java_overload StartCanvas "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn StartCanvas.keyReleasedByDevice [self keyCode deviceId]
  (self:removeGameKeyEvent keyCode false)
  (values))
(do
  (java_overload StartCanvas "keyReleasedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn StartCanvas.keyRepeatedByDevice [self keyCode deviceId]
  (if self.isSingleKeyRepeatableProcessing_pStartCanvas
    (do
      (self:addGameKeyEvent keyCode true))))
(do
  (java_overload StartCanvas "keyRepeatedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn StartCanvas.addGameKeyEvent [self keyCode repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping_pStartCanvas:getInstanceForCanvas self keyCode))
      (if (not (rawequal gameKey self.NONE_pStartCanvas))
        (do
          (var gameKeyEvent (self.gameKeyEventFactory_pStartCanvas:getInstanceForInput self gameKey))
          (: (DownGameKeyEventHandler.getInstance) "fireEvent" gameKeyEvent))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.gameInputStrings.NO_KEY) "appendint" keyCode)) self self.gameInputStrings.ADD_KEY_EVENT))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put "Key Event Error" self self.gameInputStrings.ADD_KEY_EVENT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload StartCanvas "addGameKeyEvent" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "boolean"))) "INT:,BOOLEAN:"))
(fn StartCanvas.removeGameKeyEvent [self keyCode repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping_pStartCanvas:getInstanceForCanvas self keyCode))
      (if (not (rawequal gameKey self.NONE_pStartCanvas))
        (do
          (var gameKeyEvent (self.gameKeyEventFactory_pStartCanvas:getInstanceForInput self gameKey))
          (: (UpGameKeyEventHandler.getInstance) "fireEvent" gameKeyEvent))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.gameInputStrings.NO_KEY) "appendint" keyCode)) self self.gameInputStrings.REMOVE_KEY_EVENT))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put "Key Event Error" self self.gameInputStrings.REMOVE_KEY_EVENT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload StartCanvas "removeGameKeyEvent" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "boolean"))) "INT:,BOOLEAN:"))
(fn StartCanvas.pause [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:close)
    (self:setPaused true)))
(java_overload StartCanvas "pause" 0 nil "")
(fn StartCanvas.unPause [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:open)
    (self:setPaused false)))
(java_overload StartCanvas "unPause" 0 nil "")
(fn StartCanvas.isPausable [self]
  (if (rawequal (: (CurrentDisplayableFactory.getInstance) "getUsedRunnable") (NullWaitGameRunnable.getInstance))
    (do
      true)
    (do
      false)))
(java_overload StartCanvas "isPausable" 0 nil "")
(fn StartCanvas.isGameOver [self]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings.NOT_IMPLEMENTED) "append" " since not a game")) self "isGameOver")
  false)
(java_overload StartCanvas "isGameOver" 0 nil "")
(fn StartCanvas.setLoadStateHashtable [self hashtable]
  (self.logUtil:putF "Trying to continue a demo lol - only continue a game canvas not the demo" self "setLoadStateHashtable")
  (values))
(do
  (java_overload StartCanvas "setLoadStateHashtable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABHashtable")))) "ClassOrInterfaceType:ABHashtable"))
(fn StartCanvas.getLoadStateHashtable [self]
  (self.logUtil:putF "Trying to continue a demo lol - only continue a game canvas not the demo" self "getLoadStateHashtable")
  self.stdUtil.NULL_TABLE)
(java_overload StartCanvas "getLoadStateHashtable" 0 nil "")
(fn StartCanvas.getCurrentStateHashtable [self]
  (self.logUtil:putF "Trying to save the AI lol" self "getCurrentStateHashtable")
  self.stdUtil.NULL_TABLE)
(java_overload StartCanvas "getCurrentStateHashtable" 0 nil "")
(fn StartCanvas.setHighScoreSubmitted [self isNotUsed] nil)
(do
  (java_overload StartCanvas "setHighScoreSubmitted" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn StartCanvas.paint [self graphics]
  (self.paintableInterface_pStartCanvas:paint graphics)
  (self.paintedSpecialAnimationInterface:paintXY graphics 0 0)
  (self.highScoresPaintable_pStartCanvas:paint graphics)
  (: (self:getBasicGameDemoPaintable) "paint" graphics)
  (self.overlayPaintable_pStartCanvas:paint graphics)
  (self.progressPaintable_pStartCanvas:paint graphics)
  (values))
(do
  (java_overload StartCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn StartCanvas.paintThreed [self graphics]
  (self.paintableInterface_pStartCanvas:paintThreed graphics)
  (self.paintedSpecialAnimationInterface:paintThreedXYZ graphics 0 0 0)
  (values))
(do
  (java_overload StartCanvas "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn StartCanvas.processGameOver [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.logUtil:putF "Not Implemented since not a game" self "setGameOver")))
(java_overload StartCanvas "processGameOver" 0 nil "")
(fn StartCanvas.demoStateChange [self]
  (var newState (- (band (+ (+ self.state_pStartCanvas 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (> newState 2)
    (do
      (set newState 0)) (rawequal newState 2)
    (do
      (if (not (pick-values 1 (self.highScoresHelper_pStartCanvas:isAnyHighScores)))
        (do
          (set newState 0))
        (do
          (var highScores (self.highScoresHelper_pStartCanvas:getNextHighScores))
          (if (rawequal highScores (NullHighScoresSingletonFactory.getInstance))
            (do
              (set newState 0))
            (do
              (: (self:getRealHighScoresPaintable) "setHighScores" highScores)))))))
  (self:setState newState)
  (self:updateDemoState)
  (values))
(java_overload StartCanvas "demoStateChange" 0 nil "")
(fn StartCanvas.updateDemoState [self]
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (SmallIntegerSingletonFactory.getInstance) "createInstance" self.state_pStartCanvas)) self self.SET_STATE_pStartCanvas)
  (: (self:getBasicGameDemoPaintable) "setState" self.state_pStartCanvas)
  (if (rawequal self.state_pStartCanvas 0)
    (do
      (set self.highScoresPaintable_pStartCanvas (NullPaintable.getInstance))
      (set self.paintedSpecialAnimationInterface (self:getSpecialAnimationInterface))
      (: (self:getSpecialAnimationInterface) "reset")) (rawequal self.state_pStartCanvas 1)
    (do
      (set self.paintedSpecialAnimationInterface (SpecialAnimation.getInstance))) (rawequal self.state_pStartCanvas 2)
    (do
      (set self.highScoresPaintable_pStartCanvas (self:getRealHighScoresPaintable))))
  (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
  (gameAdState:processPageAdState)
  (values))
(java_overload StartCanvas "updateDemoState" 0 nil "")
(fn StartCanvas.getNextRandom [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload StartCanvas "getNextRandom" 0 nil "")
(fn StartCanvas.createGameLayerManager [self randomValue]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(do
  (java_overload StartCanvas "createGameLayerManager" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn StartCanvas.createRunnable [self randomLevel]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(do
  (java_overload StartCanvas "createRunnable" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn StartCanvas.createCanvas [self]
  (set self.highScoresPaintable_pStartCanvas (NullPaintable.getInstance))
  (var randomLevel (self:getNextRandom)))
(java_overload StartCanvas "createCanvas" 0 nil "")
(fn StartCanvas.start [self] nil)
(java_overload StartCanvas "start" 0 nil "")
(fn StartCanvas.preDemoProcess [self]
  (self.overlayPaintable_pStartCanvas:update)
  (values))
(java_overload StartCanvas "preDemoProcess" 0 nil "")
(fn StartCanvas.process [self]
  (: (self:getMenuInputProcessor) "processInputList")
  (self:preDemoProcess)
  (if (rawequal self.state_pStartCanvas 0)
    (do
      (var indexedAnimationBehavior (: (self:getSpecialAnimationInterface) "getAnimationBehavior"))
      (if (< indexedAnimationBehavior.loopIndex 1)
        (do
          (self.timeDelayHelper_pStartCanvas:setStartTimeTNT)))
      (var demoGameMidlet (self:getCustomCommandListener)))))
(java_overload StartCanvas "process" 0 nil "")
(fn StartCanvas.startDemoGame [self] nil)
(java_overload StartCanvas "startDemoGame" 0 nil "")
(fn StartCanvas.processGame [self]
  (self.gameRunnable:run)
  (self.specialAnimationInterface_pStartCanvas:nextFrame)
  (self:process)
  (values))
(java_overload StartCanvas "processGame" 0 nil "")
(fn StartCanvas.run [self]
  (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
  (var (try_ok try_error try_value) (pcall (fn []
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas:addNormalPortion 50 "Demo Thread")
      (self:setCurrentThread)
      (self:setRunning true)
      (if (self.features:isFeature (. (MainFeatureFactory.getInstance) "LOAD_ONDEMAND"))
        (do
          (progressCanvas:end_))
        (do
          (progressCanvas:addNormalPortion 50 "Demo Thread Running")))
      (self.fullScreenUtil_pStartCanvas:initOnRun self (self:getCustomCommandListener))
      (self:initMenu)
      (self:initPostPaint)
      (self:updateDemoState)
      (if (self.features:isDefault self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        (do
          (: (OpenGLThreadUtil.getInstance) "onResume")))
      (if (or (self.features:isDefault self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) (J2MEUtil.isHTML))
        nil
        (do
          (while (self:isRunning)
            (self.loopTimeHelper:setStartTimeTNT)
            (self:processGame)
            (self:processLoopSleep))
          (self:end_))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
  (values))
(java_overload StartCanvas "run" 0 nil "")
(fn StartCanvas.setRunning [self running]
  ((java_super RunnableCanvas "setRunning" 1) self running)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (and (or (self.features:isDefault self.openGLFeatureFactory.OPENGL) (J2MEUtil.isHTML)) (not running))
        (do
          (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
          (currentDisplayableFactory:clearRunnable)
          (self:end_))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.SET_RUNNING e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload StartCanvas "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn StartCanvas.end_ [self]
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (self.baseGameStatistics_pStartCanvas:add ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" StartCanvas.BOT_GAME_STATS) "append" ((. (require "allbinary_java") "to_string") self.baseGameStatistics_pStartCanvas)) "append" (. (CommonSeps.getInstance) "NEW_LINE"))))
  (self.baseGameStatistics_pStartCanvas:init)
  (if (self.features:isFeature (. (MainFeatureFactory.getInstance) "LOAD_ONDEMAND"))
    (do
      (progressCanvas:start)))
  (self.logUtil:putF "Demo End" self self.commonStrings.RUN)
  (self:close)
  (: (DisplayChangeEventHandler.getInstance) "removeListener" self)
  (values))
(java_overload StartCanvas "end_" 0 nil "")
(fn StartCanvas.setGameState [self gameState] nil)
(do
  (java_overload StartCanvas "setGameState" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameState")))) "ClassOrInterfaceType:GameState"))
(fn StartCanvas.getGameState [self]
  self.gameStateFactory.PLAYING_GAME_STATE)
(java_overload StartCanvas "getGameState" 0 nil "")
(fn StartCanvas.getState [self]
  self.state_pStartCanvas)
(java_overload StartCanvas "getState" 0 nil "")
(fn StartCanvas.setState [self state]
  (set self.state_pStartCanvas state))
(do
  (java_overload StartCanvas "setState" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn StartCanvas.isHighScoreSubmitted [self]
  (self.logUtil:putF "Wow the AI got a high score!" self "isHighScoreSubmitted")
  false)
(java_overload StartCanvas "isHighScoreSubmitted" 0 nil "")
(fn StartCanvas.getRealHighScoresPaintable [self]
  self.realHighScoresPaintable_pStartCanvas)
(java_overload StartCanvas "getRealHighScoresPaintable" 0 nil "")
(fn StartCanvas.setSpecialAnimationInterface [self specialAnimationInterface]
  (specialAnimationInterface:setFrame 0)
  (set self.specialAnimationInterface_pStartCanvas specialAnimationInterface))
(do
  (java_overload StartCanvas "setSpecialAnimationInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "SpecialAnimation")))) "ClassOrInterfaceType:SpecialAnimation"))
(fn StartCanvas.getSpecialAnimationInterface [self]
  self.specialAnimationInterface_pStartCanvas)
(java_overload StartCanvas "getSpecialAnimationInterface" 0 nil "")
(fn StartCanvas.setPaintableInterface [self paintableInterface]
  (set self.paintableInterface_pStartCanvas paintableInterface))
(do
  (java_overload StartCanvas "setPaintableInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PaintableInterface")))) "ClassOrInterfaceType:PaintableInterface"))
(fn StartCanvas.getPaintableInterface [self]
  self.paintableInterface_pStartCanvas)
(java_overload StartCanvas "getPaintableInterface" 0 nil "")
(fn StartCanvas.setDefaultPaintableInterface [self defaultPaintableInterface]
  (set self.defaultPaintableInterface_pStartCanvas defaultPaintableInterface))
(do
  (java_overload StartCanvas "setDefaultPaintableInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable")))) "ClassOrInterfaceType:Paintable"))
(fn StartCanvas.getDefaultPaintableInterface [self]
  self.defaultPaintableInterface_pStartCanvas)
(java_overload StartCanvas "getDefaultPaintableInterface" 0 nil "")
(fn StartCanvas.getHighScoresFactoryInterface [self]
  self.highScoresFactoryInterface_pStartCanvas)
(java_overload StartCanvas "getHighScoresFactoryInterface" 0 nil "")
(fn StartCanvas.setMenuInputProcessor [self menuInputProcessor]
  (set self.menuInputProcessor_pStartCanvas menuInputProcessor))
(do
  (java_overload StartCanvas "setMenuInputProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicMenuInputProcessor")))) "ClassOrInterfaceType:BasicMenuInputProcessor"))
(fn StartCanvas.getMenuInputProcessor [self]
  self.menuInputProcessor_pStartCanvas)
(java_overload StartCanvas "getMenuInputProcessor" 0 nil "")
(fn StartCanvas.getMenuForm [self]
  self.menuForm_pStartCanvas)
(java_overload StartCanvas "getMenuForm" 0 nil "")
(fn StartCanvas.setMenuForm [self menuForm]
  (set self.menuForm_pStartCanvas menuForm))
(do
  (java_overload StartCanvas "setMenuForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ScrollSelectionForm")))) "ClassOrInterfaceType:ScrollSelectionForm"))
(fn StartCanvas.isInitialized [self]
  self.initialized_pStartCanvas)
(java_overload StartCanvas "isInitialized" 0 nil "")
(fn StartCanvas.getOverlayPaintable [self]
  self.overlayPaintable_pStartCanvas)
(java_overload StartCanvas "getOverlayPaintable" 0 nil "")
(fn StartCanvas.setBasicGameDemoPaintable [self basicGameDemoPaintable]
  (set self.basicGameDemoPaintable_pStartCanvas basicGameDemoPaintable))
(do
  (java_overload StartCanvas "setBasicGameDemoPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StatePaintable")))) "ClassOrInterfaceType:StatePaintable"))
(fn StartCanvas.getBasicGameDemoPaintable [self]
  self.basicGameDemoPaintable_pStartCanvas)
(java_overload StartCanvas "getBasicGameDemoPaintable" 0 nil "")
(fn StartCanvas.setTempWait [self tempWait]
  (set self.tempWait_pStartCanvas tempWait))
(do
  (java_overload StartCanvas "setTempWait" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn StartCanvas.getTempWait [self]
  self.tempWait_pStartCanvas)
(java_overload StartCanvas "getTempWait" 0 nil "")
(fn StartCanvas.isSingleThread [self]
  (or (: (OpenGLFeatureUtil.getInstance) "isAnyThreed") SWTUtil.isSWT))
(java_overload StartCanvas "isSingleThread" 0 nil "")
(fn StartCanvas.isRunningInAnotherThread [self]
  (var features (Features.getInstance))
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (if (features:isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    (do
      true)
    (do
      (self:isRunning))))
(java_overload StartCanvas "isRunningInAnotherThread" 0 nil "")
(fn StartCanvas.getGameInitializationInterfaceFactoryInterface [self]
  self.gameInitializationInterfaceFactoryInterface_pStartCanvas)
(java_overload StartCanvas "getGameInitializationInterfaceFactoryInterface" 0 nil "")
(fn StartCanvas.getTitle [self]
  ((java_super RunnableCanvas "getTitle" 0) self))
(java_overload StartCanvas "getTitle" 0 nil "")
(fn StartCanvas.isPaused [self]
  ((java_super RunnableCanvas "isPaused" 0) self))
(java_overload StartCanvas "isPaused" 0 nil "")
(fn StartCanvas.getType [self]
  ((java_super RunnableCanvas "getType" 0) self))
(java_overload StartCanvas "getType" 0 nil "")
(set StartCanvas.id 0)
(set StartCanvas.BOT_GAME_STATS "Bot Game Statistics: ")
StartCanvas

