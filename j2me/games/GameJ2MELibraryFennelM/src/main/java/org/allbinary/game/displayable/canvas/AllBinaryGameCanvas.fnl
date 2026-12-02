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
(var AllBinaryGameCanvas {})
(tset package.loaded "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas" AllBinaryGameCanvas)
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
(var ChoiceGroup (java_lazy "javax.microedition.lcdui.ChoiceGroup"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var NullCommandListener (java_lazy "javax.microedition.lcdui.NullCommandListener"))
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var GameAdStateFactory (java_lazy "org.allbinary.business.advertisement.GameAdStateFactory"))
(var BaseGameStatistics (java_lazy "org.allbinary.canvas.BaseGameStatistics"))
(var GameStatisticsFactory (java_lazy "org.allbinary.canvas.GameStatisticsFactory"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var RunnableCanvas (require "org.allbinary.canvas.RunnableCanvas"))
(var DebugFactory (java_lazy "org.allbinary.debug.DebugFactory"))
(var NoDebug (java_lazy "org.allbinary.debug.NoDebug"))
(var GameAdState (java_lazy "org.allbinary.game.GameAdState"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var GameStrings (java_lazy "org.allbinary.game.GameStrings"))
(var GameTypeFactory (java_lazy "org.allbinary.game.GameTypeFactory"))
(var Intermission (java_lazy "org.allbinary.game.Intermission"))
(var IntermissionCompositeInterface (java_lazy "org.allbinary.game.IntermissionCompositeInterface"))
(var IntermissionEnableListenerInterface (java_lazy "org.allbinary.game.IntermissionEnableListenerInterface"))
(var IntermissionInterface (java_lazy "org.allbinary.game.IntermissionInterface"))
(var PlayerTypesFactory (java_lazy "org.allbinary.game.PlayerTypesFactory"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var InGameFeatures (java_lazy "org.allbinary.game.configuration.InGameFeatures"))
(var InGameOptionsForm (java_lazy "org.allbinary.game.configuration.InGameOptionsForm"))
(var ChangedGameFeatureListener (java_lazy "org.allbinary.game.configuration.event.ChangedGameFeatureListener"))
(var GameInitializedEvent (java_lazy "org.allbinary.game.configuration.event.GameInitializedEvent"))
(var GameInitializedEventHandler (java_lazy "org.allbinary.game.configuration.event.GameInitializedEventHandler"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var GameFeatureUtil (java_lazy "org.allbinary.game.configuration.feature.GameFeatureUtil"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var MainFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.MainFeatureFactory"))
(var SensorFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.SensorFeatureFactory"))
(var TouchFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.TouchFeatureFactory"))
(var GameLevelDisplayChangeEventListenersFactory (java_lazy "org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory"))
(var BasicBuildGameInitializerFactory (java_lazy "org.allbinary.game.init.BasicBuildGameInitializerFactory"))
(var GameInitializationUtil (java_lazy "org.allbinary.game.init.GameInitializationUtil"))
(var GameInputStrings (java_lazy "org.allbinary.game.input.GameInputStrings"))
(var InputProcessor (java_lazy "org.allbinary.game.input.InputProcessor"))
(var NoPlayerGameInput (java_lazy "org.allbinary.game.input.NoPlayerGameInput"))
(var PlayerGameInput (java_lazy "org.allbinary.game.input.PlayerGameInput"))
(var GameKeyEventHandler (java_lazy "org.allbinary.game.input.event.GameKeyEventHandler"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var SWTUtil (java_lazy "org.allbinary.game.layer.SWTUtil"))
(var ColorFillBasePaintable (java_lazy "org.allbinary.game.paint.ColorFillBasePaintable"))
(var ColorFillPaintableFactory (java_lazy "org.allbinary.game.paint.ColorFillPaintableFactory"))
(var ResourceLoadingLevel (java_lazy "org.allbinary.game.resource.ResourceLoadingLevel"))
(var ResourceLoadingLevelFactory (java_lazy "org.allbinary.game.resource.ResourceLoadingLevelFactory"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
(var HighScoresHelperBaseInterface (java_lazy "org.allbinary.game.score.HighScoresHelperBaseInterface"))
(var HighScoresFactoryInterface (java_lazy "org.allbinary.game.score.HighScoresFactoryInterface"))
(var HighScoresPaintable (java_lazy "org.allbinary.game.score.HighScoresPaintable"))
(var NullHighScoresSingletonFactory (java_lazy "org.allbinary.game.score.NullHighScoresSingletonFactory"))
(var HighScoreTextBox (java_lazy "org.allbinary.game.score.displayable.HighScoreTextBox"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var GraphicsStrings (java_lazy "org.allbinary.graphics.GraphicsStrings"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var ScreenCapture (java_lazy "org.allbinary.graphics.ScreenCapture"))
(var ScreenCaptureFactory (java_lazy "org.allbinary.graphics.ScreenCaptureFactory"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorSetUtil (java_lazy "org.allbinary.graphics.color.BasicColorSetUtil"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var GameTickDisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var DisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler"))
(var DisplayChangeEventListener (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventListener"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var CommandCurrentSelectionFormFactory (java_lazy "org.allbinary.graphics.form.CommandCurrentSelectionFormFactory"))
(var FormPaintable (java_lazy "org.allbinary.graphics.form.FormPaintable"))
(var FormType (java_lazy "org.allbinary.graphics.form.FormType"))
(var FormTypeFactory (java_lazy "org.allbinary.graphics.form.FormTypeFactory"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var ScrollSelectionFormNoneFactory (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormNoneFactory"))
(var CommandTextItemArrayFactory (java_lazy "org.allbinary.graphics.form.item.CommandTextItemArrayFactory"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var CurrentDisplayableFactory (java_lazy "org.allbinary.graphics.opengles.CurrentDisplayableFactory"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var OpenGLThreadUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLThreadUtil"))
(var InitUpdatePaintable (java_lazy "org.allbinary.graphics.paint.InitUpdatePaintable"))
(var NullInitUpdatePaintable (java_lazy "org.allbinary.graphics.paint.NullInitUpdatePaintable"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var OpenGLImageSpecificFactory (java_lazy "org.allbinary.image.opengles.OpenGLImageSpecificFactory"))
(var SensorGameUpdateProcessor (java_lazy "org.allbinary.input.gyro.SensorGameUpdateProcessor"))
(var SingleSensorGameUpdateProcessor (java_lazy "org.allbinary.input.gyro.SingleSensorGameUpdateProcessor"))
(var BaseTouchInput (java_lazy "org.allbinary.input.motion.button.BaseTouchInput"))
(var NoButtonsTouchInputFactory (java_lazy "org.allbinary.input.motion.button.NoButtonsTouchInputFactory"))
(var TouchButtonFactory (java_lazy "org.allbinary.input.motion.button.TouchButtonFactory"))
(var TouchButtonsPaintableFactory (java_lazy "org.allbinary.input.motion.button.TouchButtonsPaintableFactory"))
(var TouchScreenFactory (java_lazy "org.allbinary.input.motion.button.TouchScreenFactory"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
(var ABSystemWrapper (java_lazy "org.allbinary.logic.ABSystemWrapper"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var AllBinaryMediaManager (java_lazy "org.allbinary.media.audio.AllBinaryMediaManager"))
(var PlayerQueue (java_lazy "org.allbinary.media.audio.PlayerQueue"))
(var PrimaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.PrimaryPlayerQueueFactory"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var SelectSound (java_lazy "org.allbinary.media.audio.SelectSound"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SecondaryThreadPool (java_lazy "org.allbinary.thread.SecondaryThreadPool"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var AllBinaryGameCanvasInterface (require "org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface"))
(var GameCanvasRunnableInterface (require "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
(var MenuListener (require "org.allbinary.game.displayable.canvas.MenuListener"))
(var PopupMenuInterface (require "org.allbinary.game.displayable.canvas.PopupMenuInterface"))
(var BaseGameBehavior (java_lazy "org.allbinary.game.displayable.canvas.BaseGameBehavior"))
(var BaseMenuBehavior (java_lazy "org.allbinary.game.displayable.canvas.BaseMenuBehavior"))
(var BasicMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.BasicMenuInputProcessor"))
(var BasicPopupMenuPaintable (java_lazy "org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable"))
(var CheatGameInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.CheatGameInputProcessor"))
(var DemoGameBehavior (java_lazy "org.allbinary.game.displayable.canvas.DemoGameBehavior"))
(var DemoPaintableInterface (java_lazy "org.allbinary.game.displayable.canvas.DemoPaintableInterface"))
(var EndGameInfo (java_lazy "org.allbinary.game.displayable.canvas.EndGameInfo"))
(var EndGamePaintable (java_lazy "org.allbinary.game.displayable.canvas.EndGamePaintable"))
(var EndGameProcessor (java_lazy "org.allbinary.game.displayable.canvas.EndGameProcessor"))
(var FormInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.FormInputProcessor"))
(var FormUtil (java_lazy "org.allbinary.game.displayable.canvas.FormUtil"))
(var GameCanvasInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.GameCanvasInputProcessor"))
(var GameCanvasPauseRunnable (java_lazy "org.allbinary.game.displayable.canvas.GameCanvasPauseRunnable"))
(var GameCanvasRunnable (java_lazy "org.allbinary.game.displayable.canvas.GameCanvasRunnable"))
(var GameLimitedCommandTextItemArrayFactory (java_lazy "org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory"))
(var GameProcessor (java_lazy "org.allbinary.game.displayable.canvas.GameProcessor"))
(var InGameMenuBehavior (java_lazy "org.allbinary.game.displayable.canvas.InGameMenuBehavior"))
(var MyFormUtil (java_lazy "org.allbinary.game.displayable.canvas.MyFormUtil"))
(var NoMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.NoMenuInputProcessor"))
(var NullDemoPaintable (java_lazy "org.allbinary.game.displayable.canvas.NullDemoPaintable"))
(var NullWaitGameRunnable (java_lazy "org.allbinary.game.displayable.canvas.NullWaitGameRunnable"))
(var PopupCommandFormInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.PopupCommandFormInputProcessor"))
(var PopupMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.PopupMenuInputProcessor"))
(var SaveHighScoreRunnable (java_lazy "org.allbinary.game.displayable.canvas.SaveHighScoreRunnable"))
(var StartIntermissionProcessor (java_lazy "org.allbinary.game.displayable.canvas.StartIntermissionProcessor"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set AllBinaryGameCanvas.__index AllBinaryGameCanvas)
(set AllBinaryGameCanvas.className "AllBinaryGameCanvas")
(set AllBinaryGameCanvas.javaClassName "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas")
(setmetatable AllBinaryGameCanvas {"__index" RunnableCanvas})
(set AllBinaryGameCanvas.java_implements " AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface ")
(do
  (set AllBinaryGameCanvas.java_interfaces (fn []
      [AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface])))
(fn AllBinaryGameCanvas._init_fields [self]
  (set self.basicColorFactory (BasicColorFactory.getInstance))
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (set self.touchFeatureFactory (TouchFeatureFactory.getInstance))
  (set self.openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (set self.touchButtonFactory (TouchButtonFactory.getInstance))
  (set self.gameAdStateFactory (GameAdStateFactory.getInstance))
  (set self.gameStrings (GameStrings.getInstance))
  (set self.gameInputStrings (GameInputStrings.getInstance))
  (set self.gameStateFactory (GameStateFactory.getInstance))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton.getInstance))
  (set self.gameRunnable (GameCanvasRunnable.new self))
  (set self.gamePauseRunnable (GameCanvasPauseRunnable.new self))
  (set self.formUtil (FormUtil.getInstance))
  (set self.myFormUtil (MyFormUtil.getInstance))
  (set self.updateMyFontProcessor (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor self.updateMyFontProcessor)
  (set self.gameSpecificPaintable (NullPaintable.getInstance))
  (set self.sensorGameUpdateProcessor (SingleSensorGameUpdateProcessor.new))
  (set self.endGameInfo (EndGameInfo.new))
  (set self.startIntermissionInterface (Intermission.new))
  (set self.endLevelIntermissionInterface (Intermission.new))
  (set self.gameLayerManager (AllBinaryGameLayerManager.getNullInstance))
  (set self.gameState self.gameStateFactory.NO_GAME_STATE)
  (if (= self.gameOver nil)
    (do
      (set self.gameOver false)))
  (if (= self.initialized nil)
    (do
      (set self.initialized false)))
  (set self.gameStateTimeHelper (TimeDelayHelper.new 0))
  (if (= self.highScoresHelper nil)
    (do
      (set self.highScoresHelper nil)))
  (if (= self.highScoreSubmitted nil)
    (do
      (set self.highScoreSubmitted false)))
  (set self.realHighScoresPaintable (HighScoresPaintable.new))
  (set self.highScoresPaintable (NullPaintable.getInstance))
  (set self.localPlayerGameInputList (BasicArrayListD.new))
  (if (= self.isCheating nil)
    (do
      (set self.isCheating false)))
  (set self.hashtable self.stdUtil.NULL_TABLE)
  (if (= self.isSingleKeyRepeatableProcessing nil)
    (do
      (set self.isSingleKeyRepeatableProcessing false)))
  (set self.gameInitializationInterfaceFactoryInterface BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY)
  (set self.touchButtonsPaintable (NullPaintable.getInstance))
  (set self.touchPaintable (NullPaintable.getInstance))
  (set self.cheatProcessor (NoPlayerGameInput.getInstance))
  (set self.gameInputProcessor (Processor.getInstance))
  (set self.endGameProcessor (Processor.getInstance))
  (set self.realEndGameProcessor (Processor.getInstance))
  (set self.startIntermissionProcessor (Processor.getInstance))
  (set self.realStartIntermissionProcessor (Processor.getInstance))
  (set self.endGamePaintable (NullPaintable.getInstance))
  (set self.endGameStatePaintable (NullPaintable.getInstance))
  (set self.nonBotPaintable (NullPaintable.getInstance))
  (set self.intermissionPaintable (NullPaintable.getInstance))
  (set self.startIntermissionPaintable (NullInitUpdatePaintable.getInstance))
  (set self.mainStateProcessor (Processor.getInstance))
  (set self.processGameProcessor (Processor.getInstance))
  (if (= self.highScoresFactoryInterface nil)
    (do
      (set self.highScoresFactoryInterface nil)))
  (if (= self.startLevel nil)
    (do
      (set self.startLevel 0)))
  (set self.mainMenuInputProcessor (NoMenuInputProcessor.getInstance))
  (set self.popupMenuInputProcessor (NoMenuInputProcessor.getInstance))
  (set self.menuInputProcessor (NoMenuInputProcessor.getInstance))
  (set self.menuForm (ScrollSelectionForm.getNullScrollSelectionForm))
  (set self.formPaintable (NullPaintable.getInstance))
  (set self.openMenuPaintable (NullPaintable.getInstance))
  (set self.menuPaintable (NullPaintable.getInstance))
  (set self.currentTouchInputFactory (NoButtonsTouchInputFactory.getInstance))
  (set self.colorFillPaintable (: (ColorFillPaintableFactory.getInstance) "getInstance" self.basicColorFactory.BLACK true))
  (set self.baseGameStatistics (GameStatisticsFactory.getInstance))
  (set self.primaryPlayerQueue (PrimaryPlayerQueueFactory.getInstance))
  (set self.secondaryPlayerQueue (SecondaryPlayerQueueFactory.getInstance))
  (set self.BUILD_GAME "buildGame")
  (set self.gameTypeFactory (GameTypeFactory.getInstance))
  (set self.screenCapture (ScreenCaptureFactory.getInstance))
  (set self.basicMotionGesturesHandler (BasicMotionGesturesHandler.getInstance))
  (set self.gameKeyEventHandler (GameKeyEventHandler.getInstance))
  (if (= self.gameBehavior nil)
    (do
      (set self.gameBehavior nil)))
  (if (= self.menuBehavior nil)
    (do
      (set self.menuBehavior nil)))
  (set self.progressPaintable (ProgressCanvasFactory.getLazyInstance))
  (if (= self.fontHeightP nil)
    (do
      (set self.fontHeightP 0)))
  (set self.gameCanvasStartListener NullDemoPaintable.NULL_DEMO_PAINTABLE)
  (set self.rawGameInputProcessor (GameCanvasInputProcessor.new self))
  (set self.rawInputProcessor (FormInputProcessor.new self))
  (set self.inputProcessor (self:getRawGameInputProcessor))
  (set self.YIELD_SLEEP 100))
(fn AllBinaryGameCanvas._jinit [self commandListener gameLayerManager highScoresFactoryInterface gameInitializationInterfaceFactoryInterface buffered]
  (java_super_init RunnableCanvas self commandListener (. (CanvasStrings.getInstance) "EMPTY_CHILD_NAME_LIST") true)
  (AllBinaryGameCanvas._init_fields self)
  (set self.highScoresHelper (highScoresFactoryInterface:createHighScoresHelper))
  (set self.gameInitializationInterfaceFactoryInterface gameInitializationInterfaceFactoryInterface)
  (self:init gameLayerManager buffered)
  (set self.highScoresFactoryInterface highScoresFactoryInterface)
  (if (or (rawequal (: (self.gameLayerManager:getGameInfo) "getGameType") self.gameTypeFactory.BOT) (rawequal (: (self.gameLayerManager:getGameInfo) "getGameType") self.gameTypeFactory.NONE))
    (do
      (set self.gameBehavior (DemoGameBehavior.getInstance))
      (set self.menuBehavior (BaseMenuBehavior.getInstance)))
    (do
      (set self.gameBehavior (BaseGameBehavior.getInstance))
      (set self.menuBehavior (self:getInGameMenuBehavior))))
  (self:initPopupMenu)
  (self:initMenu)
  (self:initSpecialPaint)
  (: (DisplayChangeEventHandler.getInstance) "addListenerInterface" self)
  self)
(fn AllBinaryGameCanvas.new [...]
  (var self (setmetatable {} AllBinaryGameCanvas))
  (AllBinaryGameCanvas._jinit self ...)
  self)
(fn AllBinaryGameCanvas.updateMeasurement [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (var font (graphics:getFont))
      (self.logUtil:putF (tostring (: (: (: (: (: (StringMaker.new) "append" self.commonStrings.START) "append" self.canvasStrings.FD_WIDTH) "appendint" (java_int (MyFontProcessor.defaultCharWidth font))) "append" self.canvasStrings.FD_HEIGHT) "appendint" (java_int (font:getHeight)))) self self.canvasStrings.UPDATE_MEASUREMENT)
      (set self.fontHeightP (font:getHeight))
      (self.myFormUtil:updateMeasurement graphics)
      (var popupMenuRectangle (self.myFormUtil:getPopupMenuRectangle))
      (var basicPopupMenuPaintable (pick-values 1 (self:getOpenMenuPaintable)))
      (basicPopupMenuPaintable:init popupMenuRectangle)
      (if (not (rawequal (self:getPopupMenuInputProcessor) (NoMenuInputProcessor.getInstance)))
        (do
          (var popupMenuInputProcessor (pick-values 1 (self:getPopupMenuInputProcessor)))
          (popupMenuInputProcessor:init popupMenuRectangle)))
      (set self.myFontProcessor (MyFontProcessor.getInstance)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e))))
(do
  (java_overload AllBinaryGameCanvas "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.getInGameMenuBehavior [self]
  (InGameMenuBehavior.getInstance))
(java_overload AllBinaryGameCanvas "getInGameMenuBehavior" 0)
(fn AllBinaryGameCanvas.setCurrentThread [self]
  (if (J2MEUtil.isHTML)
    (do
      ((java_super RunnableCanvas "setCurrentThreadFake" 0) self))
    (do
      ((java_super RunnableCanvas "setCurrentThread" 0) self))))
(java_overload AllBinaryGameCanvas "setCurrentThread" 0)
(fn AllBinaryGameCanvas.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload AllBinaryGameCanvas "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn AllBinaryGameCanvas.onDisplayChangeEvent [self displayChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonStrings.START) "append" (tostring (DisplayInfoSingleton.getInstance)))) self self.canvasStrings.UPDATE_MEASUREMENT)
      (set self.myFontProcessor self.updateMyFontProcessor)
      (self.menuBehavior:onDisplayChangeEvent self displayChangeEvent)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e))))
(do
  (java_overload AllBinaryGameCanvas "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent"))))))
(fn AllBinaryGameCanvas.updateMenuFromEvent [self displayChangeEvent]
  (var formType (: (FormTypeFactory.getInstance) "getFormType"))
  (var rectangle (self.formUtil:createFormRectangle))
  (self.menuForm:init rectangle formType)
  (if (not (rawequal self.currentTouchInputFactory (NoButtonsTouchInputFactory.getInstance)))
    (do
      (self.touchButtonFactory:toggle (self:isPaused) (self.currentTouchInputFactory:getList))))
  (set self.myFontProcessor self.updateMyFontProcessor))
(do
  (java_overload AllBinaryGameCanvas "updateMenuFromEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent"))))))
(fn AllBinaryGameCanvas.processSleep [self]
  ((java_super RunnableCanvas "processSleep" 0) self)
  (if (AllBinaryMediaManager.update)
    (do
      (if (not (pick-values 1 (self.primaryPlayerQueue:process)))
        (do
          (self.secondaryPlayerQueue:process)))))
  (if (not (rawequal (self.menuInputProcessor:processInputList) (- 1)))
    (do
      (self.runnableCanvasRefreshHelper:process))))
(java_overload AllBinaryGameCanvas "processSleep" 0)
(fn AllBinaryGameCanvas.initPopupMenu [self]
  (if (rawequal self.popupMenuInputProcessor (NoMenuInputProcessor.getInstance))
    (do
      (var features (Features.getInstance))
      (var popupMenuRectangle (self.myFormUtil:getPopupMenuRectangle))
      (if (features:isFeature self.touchFeatureFactory.TOUCH_ENABLED)
        (do
          (self:setOpenMenuPaintable (BasicPopupMenuPaintable.new popupMenuRectangle (self.gameLayerManager:getBackgroundBasicColor) (self.gameLayerManager:getForegroundBasicColor)))
          (self:setPopupMenuInputProcessor (PopupMenuInputProcessor.new (BasicArrayListD.new) (- 1) self popupMenuRectangle)))))))
(java_overload AllBinaryGameCanvas "initPopupMenu" 0)
(fn AllBinaryGameCanvas.initMenu [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.menuBehavior:initMenu self)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "initMenu" e))))
(java_overload AllBinaryGameCanvas "initMenu" 0)
(fn AllBinaryGameCanvas.initMenu2 [self]
  (self:closeMenu)
  (var formType (: (FormTypeFactory.getInstance) "getFormType"))
  (var gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory.getInstance))
  (var commandTextItemArrayFactory (gameLimitedCommandTextItemArrayFactory:getCommandTextItemArrayFactory))
  (var items (commandTextItemArrayFactory:getInstance (self:getCommandStack) (self.gameLayerManager:getBackgroundBasicColor) (self.gameLayerManager:getForegroundBasicColor)))
  (var rectangle (self.formUtil:createFormRectangle))
  (self:setMenuForm (CommandCurrentSelectionFormFactory.getInstance (. (StringUtil.getInstance) "EMPTY_STRING") items rectangle formType 25 false (self.gameLayerManager:getBackgroundBasicColor) (self.gameLayerManager:getForegroundBasicColor)))
  (var scrollSelectionForm (self:getMenuForm))
  (var features (Features.getInstance))
  (if (features:isFeature self.touchFeatureFactory.TOUCH_ENABLED)
    (do
      (set self.mainMenuInputProcessor (PopupCommandFormInputProcessor.new (BasicArrayListD.new) (- 1) self scrollSelectionForm (self:getPopupMenuInputProcessor)))))
  (self:setMenuInputProcessor (self:getPopupMenuInputProcessor))
  (if (not (rawequal scrollSelectionForm (ScrollSelectionFormNoneFactory.getInstance)))
    (do
      (self:setFormPaintable (FormPaintable.new scrollSelectionForm))))
  (self:closeMenu)
  (values))
(java_overload AllBinaryGameCanvas "initMenu2" 0)
(fn AllBinaryGameCanvas.updateMenu [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.menuBehavior:updateMenu self)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "initMenu" e))))
(java_overload AllBinaryGameCanvas "updateMenu" 0)
(fn AllBinaryGameCanvas.updateMenu2 [self]
  (var scrollSelectionForm (self:getMenuForm))
  (scrollSelectionForm:deleteAll)
  (var gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory.getInstance))
  (var commandTextItemArrayFactory (gameLimitedCommandTextItemArrayFactory:getCommandTextItemArrayFactory))
  (var items (commandTextItemArrayFactory:getInstance (self:getCommandStack) (self.gameLayerManager:getBackgroundBasicColor) (self.gameLayerManager:getForegroundBasicColor)))
  (var size (or items.n (length items)))
  (for [index 0 (- size 1)]
    (scrollSelectionForm:append (. items (+ index 1))))
  (var formType (: (FormTypeFactory.getInstance) "getFormType"))
  (var rectangle (self.formUtil:createFormRectangle))
  (scrollSelectionForm:init rectangle formType)
  (values))
(java_overload AllBinaryGameCanvas "updateMenu2" 0)
(fn AllBinaryGameCanvas.pause [self]
  (self.gameBehavior:pause self)
  (self:closeMenu)
  ((java_super RunnableCanvas "pause" 0) self)
  (self.touchButtonFactory:toggle (self:isPaused) (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (self.tsUtil:gc)
  (values))
(java_overload AllBinaryGameCanvas "pause" 0)
(fn AllBinaryGameCanvas.unPause [self]
  (self.logUtil:putF self.commonStrings.START self self.gameStrings.UNPAUSE)
  (self:closeMenu)
  (self.tsUtil:gc)
  ((java_super RunnableCanvas "unPause" 0) self)
  (self.touchButtonFactory:toggle (self:isPaused) (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (self.gameBehavior:unPause self)
  (values))
(java_overload AllBinaryGameCanvas "unPause" 0)
(fn AllBinaryGameCanvas.isPausable [self]
  (if (rawequal (: (CurrentDisplayableFactory.getInstance) "getUsedRunnable") (NullWaitGameRunnable.getInstance))
    (do
      true)
    (do
      false)))
(java_overload AllBinaryGameCanvas "isPausable" 0)
(fn AllBinaryGameCanvas.popupMenu [self]
  (self.menuBehavior:popupMenu self)
  (values))
(java_overload AllBinaryGameCanvas "popupMenu" 0)
(fn AllBinaryGameCanvas.popupMenu2 [self]
  (self.primaryPlayerQueue:add (SelectSound.getInstance))
  (self:setMenuPaintable (self:getFormPaintable))
  (self:setMenuInputProcessor self.mainMenuInputProcessor)
  (self.basicMotionGesturesHandler:addListenerInterface self.mainMenuInputProcessor)
  (self.gameKeyEventHandler:addListener self.mainMenuInputProcessor)
  (values))
(java_overload AllBinaryGameCanvas "popupMenu2" 0)
(fn AllBinaryGameCanvas.toggleMenu [self]
  (self.logUtil:putF self.commonStrings.START self self.gameStrings.TOGGLE_MENU)
  (if (rawequal (self:getMenuPaintable) (self:getOpenMenuPaintable))
    (do
      (self:pause)
      (self:updateMenu)
      (self:popupMenu)) (rawequal (self:getMenuPaintable) (self:getFormPaintable))
    (do
      (self.primaryPlayerQueue:add (SelectSound.getInstance))
      (self:unPause))))
(java_overload AllBinaryGameCanvas "toggleMenu" 0)
(fn AllBinaryGameCanvas.closeMenu [self]
  (self.menuBehavior:closeMenu self)
  (values))
(java_overload AllBinaryGameCanvas "closeMenu" 0)
(fn AllBinaryGameCanvas.closeMenu2 [self]
  (self:setMenuPaintable (self:getOpenMenuPaintable))
  (self.basicMotionGesturesHandler:removeListener self.mainMenuInputProcessor)
  (self.gameKeyEventHandler:removeListener self.mainMenuInputProcessor)
  (self:setMenuInputProcessor (self:getPopupMenuInputProcessor))
  (values))
(java_overload AllBinaryGameCanvas "closeMenu2" 0)
(fn AllBinaryGameCanvas.open [self]
  (self.basicMotionGesturesHandler:addListenerInterface self.menuInputProcessor)
  (self.gameKeyEventHandler:addListener self.menuInputProcessor)
  (values))
(java_overload AllBinaryGameCanvas "open" 0)
(fn AllBinaryGameCanvas.close [self]
  (self.basicMotionGesturesHandler:removeListener self.menuInputProcessor)
  (self.gameKeyEventHandler:removeListener self.menuInputProcessor)
  (self.primaryPlayerQueue:clear)
  (self.secondaryPlayerQueue:clear)
  (values))
(java_overload AllBinaryGameCanvas "close" 0)
(fn AllBinaryGameCanvas.processorInit [self]
  (self:setMainStateProcessor (Processor.getInstance))
  (self:setProcessGameProcessorInit)
  (values))
(java_overload AllBinaryGameCanvas "processorInit" 0)
(fn AllBinaryGameCanvas.setProcessGameProcessorInit [self]
  (self:setProcessGameProcessor (GameProcessor.new self))
  (values))
(java_overload AllBinaryGameCanvas "setProcessGameProcessorInit" 0)
(fn AllBinaryGameCanvas.initSpecialPaint [self]
  (self.menuBehavior:initSpecialPaint self)
  (values))
(java_overload AllBinaryGameCanvas "initSpecialPaint" 0)
(fn AllBinaryGameCanvas.init [self gameLayerManager buffered]
  (self.gameStateTimeHelper:setStartTimeTNT)
  (self:setHighScoreSubmitted false)
  (self:setLayerManager gameLayerManager)
  (if (not buffered)
    (do
      (var BUFF_MESSAGE "XXX Not Buffering Causes Concurrency Issues XXX")
      (self.logUtil:putF BUFF_MESSAGE self self.commonStrings.CONSTRUCTOR))
    (do
      (error ((. (require "java.lang.Exception") "new") "Buffering is disabled") 0)))
  (self:setGameInputProcessor (Processor.getInstance))
  (var features (Features.getInstance))
  (if (features:isFeature (. (GameFeatureFactory.getInstance) "CHEATING"))
    (do
      (set self.isCheating true)
      (set self.cheatProcessor (CheatGameInputProcessor.new self))
      (self.gameKeyEventHandler:addListener self.cheatProcessor))
    (do
      (set self.isCheating false)
      (set self.cheatProcessor (NoPlayerGameInput.getInstance))))
  (set self.realEndGameProcessor (EndGameProcessor.new self))
  (self:setEndGameProcessor (Processor.getInstance))
  (set self.realStartIntermissionProcessor (StartIntermissionProcessor.new self))
  (set self.startIntermissionProcessor (Processor.getInstance))
  (self:setEndGameStatePaintable (EndGamePaintable.new self))
  (self:setEndGamePaintable (NullPaintable.getInstance))
  (self:setIntermissionPaintable (NullPaintable.getInstance))
  (: (self:getStartIntermissionInterface) "setListener" self)
  (values))
(do
  (java_overload AllBinaryGameCanvas "init" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))) (= (type java_a2) "boolean")))))
(fn AllBinaryGameCanvas.notifyIntermission [self enable]
  (if enable
    (do
      (set self.startIntermissionProcessor self.realStartIntermissionProcessor))
    (do
      (set self.startIntermissionProcessor (Processor.getInstance))))
  (if enable
    (do
      (self:setIntermissionPaintable (self:getStartIntermissionPaintable)))
    (do
      (self:setIntermissionPaintable (NullPaintable.getInstance)))))
(do
  (java_overload AllBinaryGameCanvas "notifyIntermission" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn AllBinaryGameCanvas.mediaInit [self]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (values))
(java_overload AllBinaryGameCanvas "mediaInit" 0)
(fn AllBinaryGameCanvas.initConfigurable [self abeClientInformation]
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (progressCanvas:addNormalPortion 50 "Setting Configurables")
  (: (GameInitializationUtil.getInstance) "initGame" abeClientInformation self self.gameInitializationInterfaceFactoryInterface)
  (var gameFeatureFactory (GameFeatureFactory.getInstance))
  (var changedGameFeatureListener (ChangedGameFeatureListener.getInstance))
  (if (changedGameFeatureListener:isChangedFeature gameFeatureFactory.SOUND)
    (do
      (var features (Features.getInstance))
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Sound Changing To: ") "appendboolean" (features:isFeature gameFeatureFactory.SOUND))) self "initConfigurable")
      (self:mediaInit)
      (changedGameFeatureListener:remove gameFeatureFactory.SOUND)))
  (var sensorFeatureFactory (SensorFeatureFactory.getInstance))
  (if (or (or (changedGameFeatureListener:isChangedFeature sensorFeatureFactory.ORIENTATION_SENSORS) (changedGameFeatureListener:isChangedFeature sensorFeatureFactory.NO_ORIENTATION)) (changedGameFeatureListener:isChangedFeature sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS))
    (do
      (changedGameFeatureListener:remove sensorFeatureFactory.NO_ORIENTATION)
      (changedGameFeatureListener:remove sensorFeatureFactory.ORIENTATION_SENSORS)
      (changedGameFeatureListener:remove sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)))
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (self:loadResourceLoadingLevel resourceLoadingLevelFactory.LOAD_GAME)
  (values))
(do
  (java_overload AllBinaryGameCanvas "initConfigurable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))))))
(fn AllBinaryGameCanvas.initApp [self abeClientInformation]
  (self:initConfigurable abeClientInformation)
  (self:processorInit)
  (self.sensorGameUpdateProcessor:process self.gameLayerManager)
  (self.sensorGameUpdateProcessor:sendNotifications self.gameLayerManager)
  (self:initTouch)
  (values))
(do
  (java_overload AllBinaryGameCanvas "initApp" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))))))
(fn AllBinaryGameCanvas.initTouch [self]
  (var gameInitializedEvent (. (GameInitializationUtil.getInstance) "EVENT"))
  (var resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
  (gameInitializedEvent:setResourceLoadingLevel resourceLoadingLevelFactory.LOAD_TOUCH)
  (: (GameInitializedEventHandler.getInstance) "fireEvent" gameInitializedEvent)
  (self.touchButtonFactory:defaultList)
  (self:updateTouch)
  (self:postInitTouch)
  (values))
(java_overload AllBinaryGameCanvas "initTouch" 0)
(fn AllBinaryGameCanvas.updateCurrentTouchInputFactory [self nextTouchInput]
  (if (not (rawequal nextTouchInput self.currentTouchInputFactory))
    (do
      (set self.currentTouchInputFactory nextTouchInput)
      (PreLogUtil.put (tostring self.currentTouchInputFactory) self self.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY)
      (self.touchButtonFactory:toggle (self:isPaused) (self.currentTouchInputFactory:getList)))))
(do
  (java_overload AllBinaryGameCanvas "updateCurrentTouchInputFactory" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BaseTouchInput"))))))
(fn AllBinaryGameCanvas.updateTouch [self]
  (self.gameBehavior:updateTouch self)
  (values))
(java_overload AllBinaryGameCanvas "updateTouch" 0)
(fn AllBinaryGameCanvas.updateTouch2 [self]
  (var features (Features.getInstance))
  (if (features:isFeature self.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
    (do
      (if (rawequal (- (: (self.gameLayerManager:getGameInfo) "getCurrentLevel") (self:getStartLevel)) 1)
        (do
          (self:setTouchPaintableP (NullPaintable.getInstance)))))))
(java_overload AllBinaryGameCanvas "updateTouch2" 0)
(fn AllBinaryGameCanvas.postInitTouch [self]
  (self:setTouchButtonsPaintable (TouchButtonsPaintableFactory.getInstance (self.gameLayerManager:getForegroundBasicColor)))
  (self:updateScreenButtonPaintable)
  (values))
(java_overload AllBinaryGameCanvas "postInitTouch" 0)
(fn AllBinaryGameCanvas.initCommands [self cmdListener]
  (self:removeAllCommands)
  (self:addCommands)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload AllBinaryGameCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener"))))))
(fn AllBinaryGameCanvas.addCommands [self]
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (var myCommandsFactory (MyCommandsFactory.getInstance))
  (if (not (rawequal (DebugFactory.getInstance) (NoDebug.getInstance)))
    (do
      (self:addCommand gameCommandsFactory.START_TRACE)))
  (self:addCommand gameCommandsFactory.RESTART_COMMAND)
  (self:addCommand myCommandsFactory.PAUSE_COMMAND)
  (self:addCommand gameCommandsFactory.QUIT_COMMAND)
  (var isOverScan (: (: (OperatingSystemFactory.getInstance) "getOperatingSystemInstance") "isOverScan"))
  (if (J2MEUtil.isHTML)
    nil SWTUtil.isSWT
    nil (not isOverScan)
    (do
      (if (and (: (TouchScreenFactory.getInstance) "isTouch") (: (InGameFeatures.new) "isAny"))
        (do
          (self:addCommand InGameOptionsForm.DISPLAY)))
      (self:addCommand gameCommandsFactory.SAVE)
      (self:addCommand gameCommandsFactory.DISPLAY_LOAD_FORM))))
(java_overload AllBinaryGameCanvas "addCommands" 0)
(fn AllBinaryGameCanvas.itemStateChanged [self item]
  (var (try_ok try_error try_value) (pcall (fn []
      (var itemLabel (item:getLabel))
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonLabels.ITEM_LABEL) "append" itemLabel)) self "itemStateChanged")
      (if (java_instanceof item ChoiceGroup)
        (do
          (var gameFeatureUtil (GameFeatureUtil.getInstance))
          (if (gameFeatureUtil:isExclusive itemLabel)
            (do
              (gameFeatureUtil:updateExclusiveForChoiceGroup item))
            (do
              (gameFeatureUtil:updateMultiple item)))))
      (self.sensorGameUpdateProcessor:process self.gameLayerManager)
      (self:updateTouch)
      (self:updateScreenButtonPaintable)
      (self.sensorGameUpdateProcessor:sendNotifications self.gameLayerManager)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "itemStateChanged" e))))
(do
  (java_overload AllBinaryGameCanvas "itemStateChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Item"))))))
(fn AllBinaryGameCanvas.updateScreenButtonPaintable [self]
  (self.gameBehavior:updateScreenButtonPaintable self)
  (values))
(java_overload AllBinaryGameCanvas "updateScreenButtonPaintable" 0)
(fn AllBinaryGameCanvas.updateScreenButtonPaintable2 [self]
  (var features (Features.getInstance))
  (if (features:isFeature self.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
    (do
      (self:setTouchPaintableP (self:getTouchButtonsPaintable))
      (self:setStartLevel (: (self.gameLayerManager:getGameInfo) "getCurrentLevel"))) (features:isFeature self.touchFeatureFactory.SHOW_SCREEN_BUTTONS)
    (do
      (self:setTouchPaintableP (self:getTouchButtonsPaintable))) (features:isFeature self.touchFeatureFactory.HIDE_SCREEN_BUTTONS)
    (do
      (self:setTouchPaintableP (NullPaintable.getInstance)))
    (do
      (self:setTouchPaintableP (NullPaintable.getInstance)))))
(java_overload AllBinaryGameCanvas "updateScreenButtonPaintable2" 0)
(fn AllBinaryGameCanvas.getLayerManager [self]
  self.gameLayerManager)
(java_overload AllBinaryGameCanvas "getLayerManager" 0)
(fn AllBinaryGameCanvas.setLayerManager [self layerManager]
  (set self.gameLayerManager layerManager))
(do
  (java_overload AllBinaryGameCanvas "setLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn AllBinaryGameCanvas.isGameOver [self]
  self.gameOver)
(java_overload AllBinaryGameCanvas "isGameOver" 0)
(fn AllBinaryGameCanvas.setGameOver [self gameOver]
  (set self.gameOver gameOver))
(do
  (java_overload AllBinaryGameCanvas "setGameOver" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn AllBinaryGameCanvas.processGameOver [self]
  (PreLogUtil.put self.commonStrings.START self self.gameStrings.SET_GAME_OVER)
  (self:setGameOver true)
  (self:removePauseCommand)
  (self:setGameState self.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
  (self:setEndGamePaintable (self:getEndGameStatePaintable))
  (values))
(java_overload AllBinaryGameCanvas "processGameOver" 0)
(fn AllBinaryGameCanvas.isHighScoreSubmitted [self]
  self.highScoreSubmitted)
(java_overload AllBinaryGameCanvas "isHighScoreSubmitted" 0)
(fn AllBinaryGameCanvas.setHighScoreSubmitted [self highScoreSubmitted]
  (set self.highScoreSubmitted highScoreSubmitted)
  (if highScoreSubmitted
    (do
      (self.highScoresHelper:setSelectedHighScores (NullHighScoresSingletonFactory.getInstance))))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "isHighScoreSubmitted: ") "appendboolean" highScoreSubmitted)) self "setHighScoreSubmitted")
  (values))
(do
  (java_overload AllBinaryGameCanvas "setHighScoreSubmitted" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn AllBinaryGameCanvas.getGameState [self]
  self.gameState)
(java_overload AllBinaryGameCanvas "getGameState" 0)
(fn AllBinaryGameCanvas.setGameState [self gameState]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.gameStrings.GAME_STATE) "append" (self.stringUtil:toString gameState))) self self.gameStrings.SET_GAME_STATE)
  (set self.gameState gameState)
  (self.gameStateTimeHelper:setStartTimeTNT)
  (self:updateEndGameProcessor)
  (self:updateGameKeyEventProcessor)
  (self.gameBehavior:setGameState self)
  (values))
(do
  (java_overload AllBinaryGameCanvas "setGameState" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameState"))))))
(fn AllBinaryGameCanvas.updateGameState [self]
  (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
  (gameAdState:processAdState self.gameState (: (self.gameLayerManager:getGameInfo) "getGameType"))
  (if (not (rawequal self.gameState self.gameStateFactory.PLAYING_GAME_STATE))
    (do
      (gameAdState:processPageAdState))))
(java_overload AllBinaryGameCanvas "updateGameState" 0)
(fn AllBinaryGameCanvas.updateGameKeyEventProcessor [self]
  (if (or (not (rawequal (self:getGameState) self.gameStateFactory.PLAYING_GAME_STATE)) self.isCheating)
    nil))
(java_overload AllBinaryGameCanvas "updateGameKeyEventProcessor" 0)
(fn AllBinaryGameCanvas.removeAllGameKeyInputListenersOnBuild [self]
  (self:removeAllGameKeyInputListeners)
  (values))
(java_overload AllBinaryGameCanvas "removeAllGameKeyInputListenersOnBuild" 0)
(fn AllBinaryGameCanvas.removeAllGameKeyInputListeners [self]
  (self.gameBehavior:removeAllGameKeyInputListeners self)
  (values))
(java_overload AllBinaryGameCanvas "removeAllGameKeyInputListeners" 0)
(fn AllBinaryGameCanvas.removeAllGameKeyInputListeners2 [self]
  (self.logUtil:putF "Remove PlayerInput Listeners" self "removeAllGameKeyInputListeners")
  (for [index (- (self.localPlayerGameInputList:size) 1) 0 (- 1)]
    (var playerGameInput (self.localPlayerGameInputList:get index))
    (self:removeKeyInputListener playerGameInput)
    (playerGameInput:removeNonAIInputGameKeyEvents)))
(java_overload AllBinaryGameCanvas "removeAllGameKeyInputListeners2" 0)
(fn AllBinaryGameCanvas.removeKeyInputListener [self playerGameInput]
  (self.gameKeyEventHandler:removeListener playerGameInput)
  (values))
(do
  (java_overload AllBinaryGameCanvas "removeKeyInputListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PlayerGameInput"))))))
(fn AllBinaryGameCanvas.updateEndGameProcessor [self]
  (self.gameBehavior:updateEndGameProcessor self)
  (values))
(java_overload AllBinaryGameCanvas "updateEndGameProcessor" 0)
(fn AllBinaryGameCanvas.updateEndGameProcessor2 [self]
  (if (or (rawequal (self:getGameState) self.gameStateFactory.SHOW_END_RESULT_GAME_STATE) (rawequal (self:getGameState) self.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE))
    (do
      (self:setEndGameProcessor self.realEndGameProcessor))
    (do
      (self:setEndGameProcessor (Processor.getInstance)))))
(java_overload AllBinaryGameCanvas "updateEndGameProcessor2" 0)
(fn AllBinaryGameCanvas.buildGameInit [self isPortion] nil)
(do
  (java_overload AllBinaryGameCanvas "buildGameInit" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn AllBinaryGameCanvas.cleanupGame [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CLEANUP)
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (progressCanvas:addNormalPortion 10 "Cleaning Up")
  (self.primaryPlayerQueue:clear)
  (self.secondaryPlayerQueue:clear)
  (: (GameLevelDisplayChangeEventListenersFactory.getInstance) "clear")
  (values))
(java_overload AllBinaryGameCanvas "cleanupGame" 0)
(fn AllBinaryGameCanvas.loadResourceLoadingLevel [self resourceLoadingLevel]
  (var gameInitializedEvent (. (GameInitializationUtil.getInstance) "EVENT"))
  (gameInitializedEvent:setResourceLoadingLevel resourceLoadingLevel)
  (: (GameInitializedEventHandler.getInstance) "fireEvent" gameInitializedEvent)
  (values))
(do
  (java_overload AllBinaryGameCanvas "loadResourceLoadingLevel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ResourceLoadingLevel"))))))
(fn AllBinaryGameCanvas.loadResources [self level]
  (var gameInitializedEvent (. (GameInitializationUtil.getInstance) "EVENT"))
  (gameInitializedEvent:setLevel level)
  (: (GameInitializedEventHandler.getInstance) "fireEvent" gameInitializedEvent)
  (values))
(do
  (java_overload AllBinaryGameCanvas "loadResources" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryGameCanvas.updateColor [self] nil)
(java_overload AllBinaryGameCanvas "updateColor" 0)
(fn AllBinaryGameCanvas.buildGame [self portion]
  (self.screenCapture:endRecording)
  (self.screenCapture:startRecording)
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (var features (Features.getInstance))
  (progressCanvas:addNormalPortion portion "Generic Build")
  (self:removeAllGameKeyInputListenersOnBuild)
  (self:updateTouch)
  (progressCanvas:addNormalPortion portion "High Scores")
  (self.highScoresFactoryInterface:fetchHighScores (self.gameLayerManager:getGameInfo) self.highScoresHelper)
  (self:setHighScoresPaintable (NullPaintable.getInstance))
  (progressCanvas:addNormalPortion portion "Finishing.")
  (: (self:getEndGameInfoP) "update" (: (self:getLayerManager) "getGameInfo") self)
  (set self.isSingleKeyRepeatableProcessing (features:isFeature (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")))
  (self:setGameOver false)
  (progressCanvas:addNormalPortion portion "Finishing..")
  (self:updateColor)
  (: (self:getStartIntermissionPaintable) "update")
  (if (not (pick-values 1 (self:isRunningInAnotherThread)))
    (do
      (values))
    (do
      (progressCanvas:addNormalPortion portion "Finishing...")
      (if (or (self:isMainCanvas) (not (pick-values 1 (self:isInitialized))))
        (do
          (if (features:isFeature (. (MainFeatureFactory.getInstance) "LOAD_ONDEMAND"))
            (do
              (if (not (rawequal (self:getCustomCommandListener) nil))
                (do
                  (progressCanvas:end_))))
            (do
              (progressCanvas:end_)))
          (self:setInitialized true)))
      (if (rawequal (self:getCustomCommandListener) NullCommandListener.NULL_COMMAND_LISTENER)
        (do
          (self.logUtil:putF "Show Game Paintable in DemoCanvas Thread" self self.BUILD_GAME)
          (self.gameCanvasStartListener:showGamePaintable))
        (do
          (self.logUtil:putF "No GameCanvasStartListener" self self.BUILD_GAME)))
      (self.colorFillPaintable:setBasicColorP (self.gameLayerManager:getBackgroundBasicColor))
      (self.gameBehavior:buildGame self)
      (values))))
(do
  (java_overload AllBinaryGameCanvas "buildGame" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryGameCanvas.buildGame2 [self]
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS) "appendint" (self.localPlayerGameInputList:size))) self self.BUILD_GAME)
  (var playerGameInput nil)
  (for [index (- (self.localPlayerGameInputList:size) 1) 0 (- 1)]
    (set playerGameInput (self.localPlayerGameInputList:get index))
    (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.gameInputStrings.ENABLE_PLAYER_GAME_INPUT) "append" (tostring playerGameInput))) self self.BUILD_GAME)
    (playerGameInput:removeNonAIInputGameKeyEvents)
    (self:addKeyInputListener playerGameInput)))
(java_overload AllBinaryGameCanvas "buildGame2" 0)
(fn AllBinaryGameCanvas.addKeyInputListener [self playerGameInput]
  (: (GameKeyEventHandler.getInstance) "addListenerForPlayer" playerGameInput (playerGameInput:getPlayerInputId))
  (values))
(do
  (java_overload AllBinaryGameCanvas "addKeyInputListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PlayerGameInput"))))))
(fn AllBinaryGameCanvas.setGameCanvasStartListener [self gameCanvasStartListener]
  (set self.gameCanvasStartListener gameCanvasStartListener))
(do
  (java_overload AllBinaryGameCanvas "setGameCanvasStartListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DemoPaintableInterface"))))))
(fn AllBinaryGameCanvas.loadState [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.LOAD)
  (var hashtable (self:getLoadStateHashtable))
  (if (and (not (rawequal hashtable nil)) (> (hashtable:size) 0))
    (do
      (var levelAsString (hashtable:get GameInfo.LEVEL_NAME))
      (var level ((. (require "allbinary_java") "number_value") (tostring levelAsString) "intValue"))
      (var gameInfo (self.gameLayerManager:getGameInfo))
      (gameInfo:setCurrentLevel level))))
(java_overload AllBinaryGameCanvas "loadState" 0)
(fn AllBinaryGameCanvas.getLoadStateHashtable [self]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonLabels.START_LABEL) "append" (self.stringUtil:toString self.hashtable))) self "getLoadStateHashtable")
  self.hashtable)
(java_overload AllBinaryGameCanvas "getLoadStateHashtable" 0)
(fn AllBinaryGameCanvas.setLoadStateHashtable [self hashtable]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonLabels.START_LABEL) "append" (self.stringUtil:toString hashtable))) self "setLoadStateHashtable")
  (set self.hashtable hashtable))
(do
  (java_overload AllBinaryGameCanvas "setLoadStateHashtable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABHashtable"))))))
(fn AllBinaryGameCanvas.getCurrentStateHashtable [self]
  (var hashtable (self.stdUtil:createHashtable))
  (var level (: (self.gameLayerManager:getGameInfo) "getCurrentLevel"))
  (hashtable:put (tostring GameInfo.LEVEL_NAME) (tostring level))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "End: ") "append" (self.stringUtil:toString hashtable))) self "getCurrentStateHashtable")
  hashtable)
(java_overload AllBinaryGameCanvas "getCurrentStateHashtable" 0)
(fn AllBinaryGameCanvas.paintGameOver [self graphics]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (values))
(do
  (java_overload AllBinaryGameCanvas "paintGameOver" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.draw [self graphics]
  (self.colorFillPaintable:paint graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self.gameLayerManager:getForegroundBasicColor))
  (self.gameSpecificPaintable:paint graphics)
  (values))
(do
  (java_overload AllBinaryGameCanvas "draw" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.clear [self graphics]
  (self.colorFillPaintable:paint graphics)
  (values))
(do
  (java_overload AllBinaryGameCanvas "clear" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (self.baseGameStatistics:nextRefresh)
  (self:draw graphics)
  (self.menuPaintable:paint graphics)
  (self.progressPaintable:paint graphics)
  (values))
(do
  (java_overload AllBinaryGameCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.paintThreed [self graphics] nil)
(do
  (java_overload AllBinaryGameCanvas "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.processEndLevelIntermissionGameState [self] nil)
(java_overload AllBinaryGameCanvas "processEndLevelIntermissionGameState" 0)
(fn AllBinaryGameCanvas.nonBotPaint [self graphics]
  (self.endGamePaintable:paint graphics)
  (self.intermissionPaintable:paint graphics)
  (self:paintIntermission graphics)
  (self.touchPaintable:paint graphics)
  (values))
(do
  (java_overload AllBinaryGameCanvas "nonBotPaint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.paintIntermission [self graphics] nil)
(do
  (java_overload AllBinaryGameCanvas "paintIntermission" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn AllBinaryGameCanvas.keyPressed [self keyCode]
  (self:keyPressedByDevice keyCode 0)
  (values))
(do
  (java_overload AllBinaryGameCanvas "keyPressed" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryGameCanvas.keyReleased [self keyCode]
  (self:keyReleasedByDevice keyCode 0)
  (values))
(do
  (java_overload AllBinaryGameCanvas "keyReleased" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryGameCanvas.keyRepeated [self keyCode]
  (self:keyRepeatedByDevice keyCode 0)
  (values))
(do
  (java_overload AllBinaryGameCanvas "keyRepeated" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryGameCanvas.keyPressedByDevice [self keyCode deviceId]
  (self.inputProcessor:keyPressedByDevice keyCode deviceId)
  (values))
(do
  (java_overload AllBinaryGameCanvas "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryGameCanvas.keyRepeatedByDevice [self keyCode deviceId]
  (if self.isSingleKeyRepeatableProcessing
    (do
      (self.inputProcessor:keyPressedByDevice keyCode deviceId))))
(do
  (java_overload AllBinaryGameCanvas "keyRepeatedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryGameCanvas.keyReleasedByDevice [self keyCode deviceId]
  (self.inputProcessor:keyReleasedByDevice self keyCode deviceId)
  (values))
(do
  (java_overload AllBinaryGameCanvas "keyReleasedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AllBinaryGameCanvas.handleRawKey [self keyCode deviceId repeated] nil)
(do
  (java_overload AllBinaryGameCanvas "handleRawKey" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "boolean")))))
(fn AllBinaryGameCanvas.endProgress [self isProgress]
  (var portion 30)
  (if (and isProgress (self:isMainCanvas))
    (do
      (var myCommandsFactory (MyCommandsFactory.getInstance))
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas:start)
      (: (self:getCustomCommandListener) "commandAction" myCommandsFactory.SET_DISPLAYABLE progressCanvas)
      (set portion 4)))
  portion)
(do
  (java_overload AllBinaryGameCanvas "endProgress" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn AllBinaryGameCanvas.processPlayingGame [self]
  (self.cheatProcessor:update)
  (: (self.sensorGameUpdateProcessor:getInputSensor) "update")
  (self.gameInputProcessor:process)
  (self.gameLayerManager:process)
  (self.startIntermissionProcessor:process)
  (values))
(java_overload AllBinaryGameCanvas "processPlayingGame" 0)
(fn AllBinaryGameCanvas.threadInit [self] nil)
(java_overload AllBinaryGameCanvas "threadInit" 0)
(fn AllBinaryGameCanvas.processGame [self]
  ((java_super RunnableCanvas "process" 0) self)
  (if (AllBinaryMediaManager.update)
    (do
      (if (not (pick-values 1 (self.primaryPlayerQueue:process)))
        (do
          (self.secondaryPlayerQueue:process)))))
  (self.mainStateProcessor:process)
  (self.menuInputProcessor:processInputList)
  (self.endGameProcessor:process)
  (self.baseGameStatistics:nextFrame)
  (values))
(java_overload AllBinaryGameCanvas "processGame" 0)
(fn AllBinaryGameCanvas.notifyDonePainting [self]
  (do
    (self.threadObjectUtil:notifyObject self)))
(java_overload AllBinaryGameCanvas "notifyDonePainting" 0)
(fn AllBinaryGameCanvas.shouldWait [self]
  (var features (Features.getInstance))
  (if (AndroidUtil.isAndroid)
    nil (features:isFeature self.openGLFeatureFactory.OPENGL_2D)
    nil
    (do
      (if (features:isDefault self.openGLFeatureFactory.OPENGL)
        (do
          (var openGLImageSpecificFactory (OpenGLImageSpecificFactory.getInstance))
          (while openGLImageSpecificFactory.updating
            ((. (require "java.lang.Thread") "sleep") self.YIELD_SLEEP)))))))
(java_overload AllBinaryGameCanvas "shouldWait" 0)
(fn AllBinaryGameCanvas.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas:addNormalPortion 50 "Game Thread")
      (self:setCurrentThread)
      (self:setRunning true)
      (if (rawequal (self:getCustomCommandListener) NullCommandListener.NULL_COMMAND_LISTENER)
        (do
          ((. (require "java.lang.Thread") "sleep") self.YIELD_SLEEP)))
      (self:shouldWait)
      (self:threadInit)
      (if (rawequal (self:getCustomCommandListener) NullCommandListener.NULL_COMMAND_LISTENER)
        (do
          ((. (require "java.lang.Thread") "sleep") self.YIELD_SLEEP)))
      (self:open)
      (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
      (gameAdState:init)
      (gameAdState:setGameIsReady true)
      (self.gameBehavior:run self)
      (self.logUtil:putF self.commonStrings.END_RUNNABLE self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
(java_overload AllBinaryGameCanvas "run" 0)
(fn AllBinaryGameCanvas.run2 [self]
  (var features (Features.getInstance))
  (if (or (features:isDefault self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) (J2MEUtil.isHTML))
    (do
      (if (features:isDefault self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        (do
          (self.logUtil:putF (self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD:getName) self self.commonStrings.RUN)))
      (if (J2MEUtil.isHTML)
        (do
          (self.logUtil:putF (. (GraphicsStrings.getInstance) "HTML") self self.commonStrings.RUN)))
      (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
      (currentDisplayableFactory:setRunnable self.gameRunnable)
      (currentDisplayableFactory:setDisplayable self)
      (: (OpenGLThreadUtil.getInstance) "onResume")) (features:isDefault self.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
    (do
      (self.logUtil:putF (self.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS:getName) self self.commonStrings.RUN)
      (: (OpenGLThreadUtil.getInstance) "onResume")
      (while (self:isRunning)
        (self:run3))
      (self:end_))
    (do
      (self.logUtil:putF "this thread" self self.commonStrings.RUN)
      (while (self:isRunning)
        (self:run3))
      (self:end_))))
(java_overload AllBinaryGameCanvas "run2" 0)
(fn AllBinaryGameCanvas.run3 [self]
  (self.loopTimeHelper:setStartTime (self.gameTickTimeDelayHelper:setStartTime))
  (self.gameTickDisplayInfoSingleton:update)
  (self:processGame)
  (self:processLoopSleep)
  (values))
(java_overload AllBinaryGameCanvas "run3" 0)
(fn AllBinaryGameCanvas.setRunning [self running]
  ((java_super RunnableCanvas "setRunning" 1) self running)
  (var (try_ok try_error try_value) (pcall (fn []
      (var features (Features.getInstance))
      (if running
        nil
        (do
          (if (or (features:isDefault self.openGLFeatureFactory.OPENGL) SWTUtil.isSWT)
            (do
              (if (not (rawequal (: (self.gameLayerManager:getGameInfo) "getGameType") self.gameTypeFactory.BOT))
                (do
                  (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
                  (currentDisplayableFactory:clearRunnable)))
              (self:end_))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.SET_RUNNING e))))
(do
  (java_overload AllBinaryGameCanvas "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn AllBinaryGameCanvas.end_ [self]
  (self.screenCapture:endRecording)
  (self.baseGameStatistics:add (tostring (: (: (StringMaker.new) "append" (tostring self.baseGameStatistics)) "append" (. (CommonSeps.getInstance) "NEW_LINE"))))
  (self.baseGameStatistics:init)
  (self.gameKeyEventHandler:removeListener self.cheatProcessor)
  (self:close)
  (self:removeAllGameKeyInputListeners)
  (self:endGameThread)
  (values))
(java_overload AllBinaryGameCanvas "end_" 0)
(fn AllBinaryGameCanvas.endGameThread [self]
  (: (DisplayChangeEventHandler.getInstance) "removeListener" self)
  (: (GameLevelDisplayChangeEventListenersFactory.getInstance) "clear")
  (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
  (gameAdState:notPlayingAdState)
  (values))
(java_overload AllBinaryGameCanvas "endGameThread" 0)
(fn AllBinaryGameCanvas.createHighScore [self score]
  (var gameInfo (self.gameLayerManager:getGameInfo))
  (HighScore.new 0 "NONE" (GameInfo.new (gameInfo:getGameType) (gameInfo:getGameMode) (. (PlayerTypesFactory.getInstance) "PLAYER_TYPE_ONE") 0 0) score))
(do
  (java_overload AllBinaryGameCanvas "createHighScore" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryGameCanvas.setHighScore [self abeClientInformation name score autoSubmit isLast]
  (self.gameBehavior:setHighScore abeClientInformation self name score autoSubmit isLast)
  (values))
(do
  (java_overload AllBinaryGameCanvas "setHighScore" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number")) (= (type java_a4) "boolean")) (= (type java_a5) "boolean")))))
(fn AllBinaryGameCanvas.setHighScore2 [self abeClientInformation name score autoSubmit isLast]
  (var highScore (self:createHighScore score))
  (var textBox (HighScoreTextBox.new self.highScoresFactoryInterface self.highScoresHelper abeClientInformation (self.gameLayerManager:getGameInfo) (self:getCustomCommandListener) name highScore (self.gameLayerManager:getBackgroundBasicColor) (self.gameLayerManager:getForegroundBasicColor)))
  (if isLast
    (do
      (: (self:getCustomCommandListener) "commandAction" (. (GameCommandsFactory.getInstance) "SET_MENU_DISPLAYABLE") textBox)))
  (if autoSubmit
    (do
      (: (SecondaryThreadPool.getInstance) "runTask" (SaveHighScoreRunnable.new isLast textBox)))))
(do
  (java_overload AllBinaryGameCanvas "setHighScore2" 5 (fn [java_a1 java_a2 java_a3 java_a4 java_a5]
      (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number")) (= (type java_a4) "boolean")) (= (type java_a5) "boolean")))))
(fn AllBinaryGameCanvas.getGameStateTimeHelper [self]
  self.gameStateTimeHelper)
(java_overload AllBinaryGameCanvas "getGameStateTimeHelper" 0)
(fn AllBinaryGameCanvas.setInitialized [self initialized]
  (set self.initialized initialized))
(do
  (java_overload AllBinaryGameCanvas "setInitialized" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn AllBinaryGameCanvas.isInitialized [self]
  self.initialized)
(java_overload AllBinaryGameCanvas "isInitialized" 0)
(fn AllBinaryGameCanvas.getSourceId [self]
  AllBinaryGameCanvas.id)
(java_overload AllBinaryGameCanvas "getSourceId" 0)
(fn AllBinaryGameCanvas.setProgressPaintable [self paintable]
  (set self.progressPaintable paintable))
(do
  (java_overload AllBinaryGameCanvas "setProgressPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PaintableInterface"))))))
(fn AllBinaryGameCanvas.getStartIntermissionInterface [self]
  self.startIntermissionInterface)
(java_overload AllBinaryGameCanvas "getStartIntermissionInterface" 0)
(fn AllBinaryGameCanvas.getEndLevelIntermissionInterface [self]
  self.endLevelIntermissionInterface)
(java_overload AllBinaryGameCanvas "getEndLevelIntermissionInterface" 0)
(fn AllBinaryGameCanvas.setTouchPaintableP [self paintable]
  (set self.touchPaintable paintable))
(do
  (java_overload AllBinaryGameCanvas "setTouchPaintableP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getTouchPaintableP [self]
  self.touchPaintable)
(java_overload AllBinaryGameCanvas "getTouchPaintableP" 0)
(fn AllBinaryGameCanvas.setEndGamePaintable [self endGamePaintable]
  (set self.endGamePaintable endGamePaintable))
(do
  (java_overload AllBinaryGameCanvas "setEndGamePaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getEndGamePaintable [self]
  self.endGamePaintable)
(java_overload AllBinaryGameCanvas "getEndGamePaintable" 0)
(fn AllBinaryGameCanvas.setIntermissionPaintable [self intermissionPaintable]
  (set self.intermissionPaintable intermissionPaintable))
(do
  (java_overload AllBinaryGameCanvas "setIntermissionPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getIntermissionPaintable [self]
  self.intermissionPaintable)
(java_overload AllBinaryGameCanvas "getIntermissionPaintable" 0)
(fn AllBinaryGameCanvas.getEndGameInfoP [self]
  self.endGameInfo)
(java_overload AllBinaryGameCanvas "getEndGameInfoP" 0)
(fn AllBinaryGameCanvas.setHighScoresPaintable [self highScoresPaintable]
  (set self.highScoresPaintable highScoresPaintable))
(do
  (java_overload AllBinaryGameCanvas "setHighScoresPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getHighScoresPaintable [self]
  self.highScoresPaintable)
(java_overload AllBinaryGameCanvas "getHighScoresPaintable" 0)
(fn AllBinaryGameCanvas.getRealHighScoresPaintable [self]
  self.realHighScoresPaintable)
(java_overload AllBinaryGameCanvas "getRealHighScoresPaintable" 0)
(fn AllBinaryGameCanvas.clearPlayerGameInputList [self]
  (var playerGameInput nil)
  (for [index (- (self.localPlayerGameInputList:size) 1) 0 (- 1)]
    (set playerGameInput (self.localPlayerGameInputList:get index))
    (self.gameKeyEventHandler:removeListener playerGameInput))
  (self.localPlayerGameInputList:clear)
  (values))
(java_overload AllBinaryGameCanvas "clearPlayerGameInputList" 0)
(fn AllBinaryGameCanvas.addPlayerGameInput [self playerGameInput]
  (self.localPlayerGameInputList:add playerGameInput)
  (values))
(do
  (java_overload AllBinaryGameCanvas "addPlayerGameInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PlayerGameInput"))))))
(fn AllBinaryGameCanvas.setMenuInputProcessor [self menuInputProcessor]
  (set self.menuInputProcessor menuInputProcessor))
(do
  (java_overload AllBinaryGameCanvas "setMenuInputProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicMenuInputProcessor"))))))
(fn AllBinaryGameCanvas.getMenuInputProcessor [self]
  self.menuInputProcessor)
(java_overload AllBinaryGameCanvas "getMenuInputProcessor" 0)
(fn AllBinaryGameCanvas.getMenuForm [self]
  self.menuForm)
(java_overload AllBinaryGameCanvas "getMenuForm" 0)
(fn AllBinaryGameCanvas.setMenuForm [self menuForm]
  (set self.menuForm menuForm))
(do
  (java_overload AllBinaryGameCanvas "setMenuForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ScrollSelectionForm"))))))
(fn AllBinaryGameCanvas.getStartLevel [self]
  self.startLevel)
(java_overload AllBinaryGameCanvas "getStartLevel" 0)
(fn AllBinaryGameCanvas.setStartLevel [self startLevel]
  (set self.startLevel startLevel))
(do
  (java_overload AllBinaryGameCanvas "setStartLevel" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AllBinaryGameCanvas.setTouchButtonsPaintable [self touchButtonsPaintable]
  (set self.touchButtonsPaintable touchButtonsPaintable))
(do
  (java_overload AllBinaryGameCanvas "setTouchButtonsPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getTouchButtonsPaintable [self]
  self.touchButtonsPaintable)
(java_overload AllBinaryGameCanvas "getTouchButtonsPaintable" 0)
(fn AllBinaryGameCanvas.setGameInputProcessor [self gameInputProcessor]
  (set self.gameInputProcessor gameInputProcessor))
(do
  (java_overload AllBinaryGameCanvas "setGameInputProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Processor"))))))
(fn AllBinaryGameCanvas.getGameInputProcessor [self]
  self.gameInputProcessor)
(java_overload AllBinaryGameCanvas "getGameInputProcessor" 0)
(fn AllBinaryGameCanvas.setEndGameProcessor [self endGameProcessor]
  (set self.endGameProcessor endGameProcessor))
(do
  (java_overload AllBinaryGameCanvas "setEndGameProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Processor"))))))
(fn AllBinaryGameCanvas.getEndGameProcessor [self]
  self.endGameProcessor)
(java_overload AllBinaryGameCanvas "getEndGameProcessor" 0)
(fn AllBinaryGameCanvas.setEndGameStatePaintable [self endGameStatePaintable]
  (set self.endGameStatePaintable endGameStatePaintable))
(do
  (java_overload AllBinaryGameCanvas "setEndGameStatePaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getEndGameStatePaintable [self]
  self.endGameStatePaintable)
(java_overload AllBinaryGameCanvas "getEndGameStatePaintable" 0)
(fn AllBinaryGameCanvas.setNonBotPaintableP [self nonBotPaintable]
  (set self.nonBotPaintable nonBotPaintable))
(do
  (java_overload AllBinaryGameCanvas "setNonBotPaintableP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getNonBotPaintableP [self]
  self.nonBotPaintable)
(java_overload AllBinaryGameCanvas "getNonBotPaintableP" 0)
(fn AllBinaryGameCanvas.setStartIntermissionPaintable [self startIntermissionPaintable]
  (set self.startIntermissionPaintable startIntermissionPaintable))
(do
  (java_overload AllBinaryGameCanvas "setStartIntermissionPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "InitUpdatePaintable"))))))
(fn AllBinaryGameCanvas.getStartIntermissionPaintable [self]
  self.startIntermissionPaintable)
(java_overload AllBinaryGameCanvas "getStartIntermissionPaintable" 0)
(fn AllBinaryGameCanvas.setMainStateProcessor [self mainStateProcessor]
  (set self.mainStateProcessor mainStateProcessor))
(do
  (java_overload AllBinaryGameCanvas "setMainStateProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Processor"))))))
(fn AllBinaryGameCanvas.getMainStateProcessor [self]
  self.mainStateProcessor)
(java_overload AllBinaryGameCanvas "getMainStateProcessor" 0)
(fn AllBinaryGameCanvas.setProcessGameProcessor [self processGameProcessor]
  (set self.processGameProcessor processGameProcessor))
(do
  (java_overload AllBinaryGameCanvas "setProcessGameProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Processor"))))))
(fn AllBinaryGameCanvas.getProcessGameProcessor [self]
  self.processGameProcessor)
(java_overload AllBinaryGameCanvas "getProcessGameProcessor" 0)
(fn AllBinaryGameCanvas.setOpenMenuPaintable [self openMenuPaintable]
  (set self.openMenuPaintable openMenuPaintable))
(do
  (java_overload AllBinaryGameCanvas "setOpenMenuPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getOpenMenuPaintable [self]
  self.openMenuPaintable)
(java_overload AllBinaryGameCanvas "getOpenMenuPaintable" 0)
(fn AllBinaryGameCanvas.setPopupMenuInputProcessor [self popupMenuInputProcessor]
  (set self.popupMenuInputProcessor popupMenuInputProcessor))
(do
  (java_overload AllBinaryGameCanvas "setPopupMenuInputProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicMenuInputProcessor"))))))
(fn AllBinaryGameCanvas.getPopupMenuInputProcessor [self]
  self.popupMenuInputProcessor)
(java_overload AllBinaryGameCanvas "getPopupMenuInputProcessor" 0)
(fn AllBinaryGameCanvas.getSensorGameUpdateProcessor [self]
  self.sensorGameUpdateProcessor)
(java_overload AllBinaryGameCanvas "getSensorGameUpdateProcessor" 0)
(fn AllBinaryGameCanvas.getRawGameInputProcessor [self]
  self.rawGameInputProcessor)
(java_overload AllBinaryGameCanvas "getRawGameInputProcessor" 0)
(fn AllBinaryGameCanvas.getRawInputProcessor [self]
  self.rawInputProcessor)
(java_overload AllBinaryGameCanvas "getRawInputProcessor" 0)
(fn AllBinaryGameCanvas.setInputProcessor [self inputProcessor]
  (set self.inputProcessor inputProcessor))
(do
  (java_overload AllBinaryGameCanvas "setInputProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "InputProcessor"))))))
(fn AllBinaryGameCanvas.getInputProcessor [self]
  self.inputProcessor)
(java_overload AllBinaryGameCanvas "getInputProcessor" 0)
(fn AllBinaryGameCanvas.setMenuPaintable [self menuPaintable]
  (set self.menuPaintable menuPaintable))
(do
  (java_overload AllBinaryGameCanvas "setMenuPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getMenuPaintable [self]
  self.menuPaintable)
(java_overload AllBinaryGameCanvas "getMenuPaintable" 0)
(fn AllBinaryGameCanvas.setFormPaintable [self formPaintable]
  (set self.formPaintable formPaintable))
(do
  (java_overload AllBinaryGameCanvas "setFormPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getFormPaintable [self]
  self.formPaintable)
(java_overload AllBinaryGameCanvas "getFormPaintable" 0)
(fn AllBinaryGameCanvas.setGameSpecificPaintableP [self gameSpecificPaintable]
  (set self.gameSpecificPaintable gameSpecificPaintable))
(do
  (java_overload AllBinaryGameCanvas "setGameSpecificPaintableP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(fn AllBinaryGameCanvas.getGameSpecificPaintableP [self]
  self.gameSpecificPaintable)
(java_overload AllBinaryGameCanvas "getGameSpecificPaintableP" 0)
(fn AllBinaryGameCanvas.isSingleThread [self]
  (or (: (OpenGLFeatureUtil.getInstance) "isAnyThreed") SWTUtil.isSWT))
(java_overload AllBinaryGameCanvas "isSingleThread" 0)
(fn AllBinaryGameCanvas.isRunningInAnotherThread [self]
  (var features (Features.getInstance))
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (if (features:isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    (do
      true)
    (do
      (self:isRunning))))
(java_overload AllBinaryGameCanvas "isRunningInAnotherThread" 0)
(fn AllBinaryGameCanvas.getType [self]
  AllBinaryGameCanvas.TYPE)
(java_overload AllBinaryGameCanvas "getType" 0)
(fn AllBinaryGameCanvas.getTitle [self]
  ((java_super RunnableCanvas "getTitle" 0) self))
(java_overload AllBinaryGameCanvas "getTitle" 0)
(fn AllBinaryGameCanvas.isPaused [self]
  ((java_super RunnableCanvas "isPaused" 0) self))
(java_overload AllBinaryGameCanvas "isPaused" 0)
(set AllBinaryGameCanvas.id 0)
(set AllBinaryGameCanvas.TYPE 2)
AllBinaryGameCanvas

