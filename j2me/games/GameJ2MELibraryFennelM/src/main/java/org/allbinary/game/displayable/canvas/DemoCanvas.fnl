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
(var DemoCanvas {})
(tset package.loaded "org.allbinary.game.displayable.canvas.DemoCanvas" DemoCanvas)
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
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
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
(var HighScoresHelperBase (java_lazy "org.allbinary.game.score.HighScoresHelperBase"))
(var HighScoresPaintable (java_lazy "org.allbinary.game.score.HighScoresPaintable"))
(var NullHighScoresSingletonFactory (java_lazy "org.allbinary.game.score.NullHighScoresSingletonFactory"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var ResizableListenerHandler (java_lazy "org.allbinary.graphics.ResizableListenerHandler"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var MyCommandsFactory (java_lazy "org.allbinary.graphics.displayable.command.MyCommandsFactory"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var DisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler"))
(var DisplayChangeEventListener (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventListener"))
(var FullScreenPaintableFactory (java_lazy "org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory"))
(var CommandCurrentSelectionFormFactory (java_lazy "org.allbinary.graphics.form.CommandCurrentSelectionFormFactory"))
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var OperatingSystemFactory (java_lazy "org.allbinary.logic.system.os.OperatingSystemFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var InApplicationPurchaseFactory (java_lazy "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory"))
(var LockableFeature (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeature"))
(var LockableFeatureFactory (java_lazy "org.allbinary.logic.system.security.licensing.LockableFeatureFactory"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var AllBinaryMediaManager (java_lazy "org.allbinary.media.audio.AllBinaryMediaManager"))
(var EarlySoundsFactory (java_lazy "org.allbinary.media.audio.EarlySoundsFactory"))
(var PrimaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.PrimaryPlayerQueueFactory"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var NullThread (java_lazy "org.allbinary.thread.NullThread"))
(var ThreadFactoryUtil (java_lazy "org.allbinary.thread.ThreadFactoryUtil"))
(var ThreadUtil (java_lazy "org.allbinary.thread.ThreadUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GameCanvasRunnableInterface (require "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
(var MenuListener (require "org.allbinary.game.displayable.canvas.MenuListener"))
(var DemoPaintableInterface (require "org.allbinary.game.displayable.canvas.DemoPaintableInterface"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var BasicMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.BasicMenuInputProcessor"))
(var CommandFormInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.CommandFormInputProcessor"))
(var DemoCanvasProgressUtil (java_lazy "org.allbinary.game.displayable.canvas.DemoCanvasProgressUtil"))
(var DemoGameRunnable (java_lazy "org.allbinary.game.displayable.canvas.DemoGameRunnable"))
(var DemoGameStartupRunnable (java_lazy "org.allbinary.game.displayable.canvas.DemoGameStartupRunnable"))
(var DemoLimitedCommandTextItemArrayFactory (java_lazy "org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory"))
(var FormUtil (java_lazy "org.allbinary.game.displayable.canvas.FormUtil"))
(var GameInputMappingCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameInputMappingCanvas"))
(var GameRunnable (java_lazy "org.allbinary.game.displayable.canvas.GameRunnable"))
(var NoMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.NoMenuInputProcessor"))
(var NullGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.NullGameCanvas"))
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
(set DemoCanvas.__index DemoCanvas)
(set DemoCanvas.className "DemoCanvas")
(set DemoCanvas.javaClassName "org.allbinary.game.displayable.canvas.DemoCanvas")
(setmetatable DemoCanvas {"__index" RunnableCanvas})
(set DemoCanvas.java_implements " GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface ")
(do
  (set DemoCanvas.java_interfaces (fn []
      [GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface])))
(fn DemoCanvas._init_fields [self]
  (set self.basicColorFactory (BasicColorFactory.getInstance))
  (set self.myCommandsFactory (MyCommandsFactory.getInstance))
  (set self.gameAdStateFactory (GameAdStateFactory.getInstance))
  (set self.gameInputStrings (GameInputStrings.getInstance))
  (set self.gameStateFactory (GameStateFactory.getInstance))
  (set self.threadFactoryUtil_pDemoCanvas (ThreadFactoryUtil.getInstance))
  (set self.formUtil (FormUtil.getInstance))
  (set self.fullscreenPaintable (. (FullScreenPaintableFactory.getInstance) "paintable"))
  (set self.basicGameDemoPaintable_pDemoCanvas (StatePaintableFactory.getInstance))
  (set self.specialAnimationInterface_pDemoCanvas (SpecialAnimation.getInstance))
  (set self.paintedSpecialAnimationInterface_pDemoCanvas (SpecialAnimation.getInstance))
  (set self.fullScreenUtil_pDemoCanvas (FullScreenUtil.getInstance))
  (set self.gameCanvas_pDemoCanvas (NullGameCanvas.getInstance))
  (if (= self.demoEnded_pDemoCanvas nil)
    (do
      (set self.demoEnded_pDemoCanvas false)))
  (set self.highScoresHelper_pDemoCanvas (HighScoresHelper.new))
  (set self.realHighScoresPaintable_pDemoCanvas (HighScoresPaintable.new))
  (set self.highScoresPaintable_pDemoCanvas (NullPaintable.getInstance))
  (set self.state_pDemoCanvas 0)
  (set self.canvasThread_pDemoCanvas NullThread.NULL_THREAD)
  (set self.timeDelayHelper_pDemoCanvas (TimeDelayHelper.new 6000))
  (set self.basicColor_pDemoCanvas self.basicColorFactory.RED)
  (if (= self.abeClientInformation nil)
    (do
      (set self.abeClientInformation nil)))
  (if (= self.highScoresFactoryInterface_pDemoCanvas nil)
    (do
      (set self.highScoresFactoryInterface_pDemoCanvas nil)))
  (set self.menuInputProcessor_pDemoCanvas (NoMenuInputProcessor.getInstance))
  (set self.menuForm_pDemoCanvas (ScrollSelectionForm.getNullScrollSelectionForm))
  (if (= self.gameInitializationInterfaceFactoryInterface_pDemoCanvas nil)
    (do
      (set self.gameInitializationInterfaceFactoryInterface_pDemoCanvas nil)))
  (if (= self.initialized_pDemoCanvas nil)
    (do
      (set self.initialized_pDemoCanvas false)))
  (if (= self.demoGameRunnable_pDemoCanvas nil)
    (do
      (set self.demoGameRunnable_pDemoCanvas nil)))
  (set self.defaultPaintableInterface_pDemoCanvas (NullPaintable.getInstance))
  (set self.paintableInterface_pDemoCanvas (NullPaintable.getInstance))
  (if (= self.overlayPaintable_pDemoCanvas nil)
    (do
      (set self.overlayPaintable_pDemoCanvas nil)))
  (set self.progressPaintable_pDemoCanvas (ProgressCanvasFactory.getLazyInstance))
  (set self.tempWait_pDemoCanvas (. (NullWaitGameRunnable.getInstance) "WAIT"))
  (set self.inputToGameKeyMapping_pDemoCanvas (: (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance") "getInputMapping"))
  (set self.gameRunnable (NullWaitGameRunnable.getInstance))
  (set self.isSingleKeyRepeatableProcessing_pDemoCanvas (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")))
  (set self.NONE_pDemoCanvas (. (GameKeyFactory.getInstance) "NONE"))
  (set self.gameKeyEventFactory_pDemoCanvas (GameKeyEventFactory.getInstance))
  (set self.lastKeyNotMapped_pDemoCanvas (- 1))
  (set self.SET_STATE_pDemoCanvas "setState")
  (set self.baseGameStatistics_pDemoCanvas (GameStatisticsFactory.getInstance)))
(fn DemoCanvas._jinit [self abeClientInformation commandListener highScoresFactoryInterface paintable overlayPaintable gameInitializationInterfaceFactoryInterface isContinue]
  (java_super_init RunnableCanvas self commandListener (. (CurrentDisplayableFactory.getInstance) "DEFAULT_CHILD_NAME_LIST") true)
  (DemoCanvas._init_fields self)
  (set self.abeClientInformation abeClientInformation)
  (self:setWait (. (NullWaitGameRunnable.getInstance) "WAIT"))
  (set self.gameInitializationInterfaceFactoryInterface_pDemoCanvas gameInitializationInterfaceFactoryInterface)
  (: (GameInitializationUtil.getInstance) "initDemo" abeClientInformation self gameInitializationInterfaceFactoryInterface)
  (: (ResizableListenerHandler.getInstance) "fireEvent" false)
  (set self.overlayPaintable_pDemoCanvas overlayPaintable)
  (set self.highScoresFactoryInterface_pDemoCanvas highScoresFactoryInterface)
  (self:setDefaultPaintableInterface paintable)
  (self:setPaintableInterface (self:getDefaultPaintableInterface))
  (if isContinue
    (do
      (self:addCommand (. (GameCommandsFactory.getInstance) "CONTINUE_COMMAND"))))
  (if (: (ChangedGameFeatureListener.getInstance) "isChangedFeature" (. (GameFeatureFactory.getInstance) "SOUND"))
    (do
      (self:mediaInit)))
  (set self.demoGameRunnable_pDemoCanvas (DemoGameStartupRunnable.new self))
  (: (DisplayChangeEventHandler.getInstance) "addListenerInterface" self)
  self)
(fn DemoCanvas.new [...]
  (var self (setmetatable {} DemoCanvas))
  (DemoCanvas._jinit self ...)
  self)
(fn DemoCanvas.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload DemoCanvas "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn DemoCanvas.onDisplayChangeEvent [self displayChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonLabels.START_LABEL) "append" ((. (require "allbinary_java") "to_string") self.displayInfo))) self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
      (var scrollSelectionForm (self:getMenuForm))
      (if (not (rawequal scrollSelectionForm nil))
        (do
          (var formType (: (FormTypeFactory.getInstance) "getFormType"))
          (var rectangle (self.formUtil:createFormRectangle))
          (scrollSelectionForm:init rectangle formType)))
      (self.overlayPaintable_pDemoCanvas:init)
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
  (java_overload DemoCanvas "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent")))) "ClassOrInterfaceType:DisplayChangeEvent"))
(fn DemoCanvas.getCustomCommands [self]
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
(java_overload DemoCanvas "getCustomCommands" 0 nil "")
(fn DemoCanvas.initCommands [self cmdListener]
  (self:removeAllCommands)
  (var commandArray (self:getCustomCommands))
  (var size (or commandArray.n (length commandArray)))
  (for [index 0 (- size 1)]
    (self:addCommand (. commandArray (+ index 1))))
  (CustomGameMenuUtil.add self)
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload DemoCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn DemoCanvas.initPostPaint [self] nil)
(java_overload DemoCanvas "initPostPaint" 0 nil "")
(fn DemoCanvas.mediaInit [self]
  (AllBinaryMediaManager.init (EarlySoundsFactory.getInstance))
  (values))
(java_overload DemoCanvas "mediaInit" 0 nil "")
(fn DemoCanvas.itemStateChanged [self item]
  (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
  (values))
(do
  (java_overload DemoCanvas "itemStateChanged" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Item")))) "ClassOrInterfaceType:Item"))
(fn DemoCanvas.initMenu [self]
  (self:close)
  (var commandTextItemArrayFactory (: (DemoLimitedCommandTextItemArrayFactory.getInstance) "getCommandTextItemArrayFactory"))
  (var items (commandTextItemArrayFactory:getInstance (self:getCommandStack) self.basicColorFactory.BLACK self.basicColorFactory.WHITE))
  (var formType (: (FormTypeFactory.getInstance) "getFormType"))
  (var rectangle (self.formUtil:createFormRectangle))
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonLabels.START_LABEL) "append" ((. (require "allbinary_java") "to_string") self.displayInfo))) self "initMenu")
  (var scrollSelectionForm (CommandCurrentSelectionFormFactory.getInstance (. (StringUtil.getInstance) "EMPTY_STRING") items rectangle formType 15 true self.basicColorFactory.BLACK self.basicColorFactory.WHITE))
  (self:setMenuForm scrollSelectionForm)
  (var formType2 (: (FormTypeFactory.getInstance) "getFormType"))
  (var rectangle2 (self.formUtil:createFormRectangle))
  (scrollSelectionForm:init rectangle2 formType2)
  (if (not (rawequal (self:getMenuForm) (ScrollSelectionFormNoneFactory.getInstance)))
    (do
      (self:setMenuInputProcessor (CommandFormInputProcessor.new (BasicArrayListD.new) (- 1) self (self:getMenuForm)))))
  (self:open)
  (values))
(java_overload DemoCanvas "initMenu" 0 nil "")
(fn DemoCanvas.open [self]
  (: (BasicMotionGesturesHandler.getInstance) "addListenerInterface" (self:getMenuInputProcessor))
  (: (GameKeyEventHandler.getInstance) "addListener" (self:getMenuInputProcessor))
  (values))
(java_overload DemoCanvas "open" 0 nil "")
(fn DemoCanvas.close [self]
  (: (BasicMotionGesturesHandler.getInstance) "removeListener" (self:getMenuInputProcessor))
  (: (GameKeyEventHandler.getInstance) "removeListener" (self:getMenuInputProcessor))
  (values))
(java_overload DemoCanvas "close" 0 nil "")
(fn DemoCanvas.getSourceId [self]
  DemoCanvas.id)
(java_overload DemoCanvas "getSourceId" 0 nil "")
(fn DemoCanvas.keyPressed [self keyCode]
  (self:keyPressedByDevice keyCode 0)
  (values))
(do
  (java_overload DemoCanvas "keyPressed" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DemoCanvas.keyReleased [self keyCode]
  (self:keyReleasedByDevice keyCode 0)
  (values))
(do
  (java_overload DemoCanvas "keyReleased" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DemoCanvas.keyRepeated [self keyCode]
  (self:keyRepeatedByDevice keyCode 0)
  (values))
(do
  (java_overload DemoCanvas "keyRepeated" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DemoCanvas.keyPressedByDevice [self keyCode deviceId]
  (self:addGameKeyEvent keyCode false)
  (values))
(do
  (java_overload DemoCanvas "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn DemoCanvas.keyReleasedByDevice [self keyCode deviceId]
  (self:removeGameKeyEvent keyCode false)
  (values))
(do
  (java_overload DemoCanvas "keyReleasedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn DemoCanvas.keyRepeatedByDevice [self keyCode deviceId]
  (if self.isSingleKeyRepeatableProcessing_pDemoCanvas
    (do
      (self:addGameKeyEvent keyCode true))))
(do
  (java_overload DemoCanvas "keyRepeatedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn DemoCanvas.addGameKeyEvent [self keyCode repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping_pDemoCanvas:getInstanceForCanvas self keyCode))
      (if (not (rawequal gameKey self.NONE_pDemoCanvas))
        (do
          (var gameKeyEvent (self.gameKeyEventFactory_pDemoCanvas:getInstanceForInput self gameKey))
          (: (DownGameKeyEventHandler.getInstance) "fireEvent" gameKeyEvent))
        (do
          (if (not (rawequal self.lastKeyNotMapped_pDemoCanvas keyCode))
            (do
              (set self.lastKeyNotMapped_pDemoCanvas keyCode)
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.gameInputStrings.NO_KEY) "appendint" keyCode)) self self.gameInputStrings.ADD_KEY_EVENT))))))))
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
  (java_overload DemoCanvas "addGameKeyEvent" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "boolean"))) "INT:,BOOLEAN:"))
(fn DemoCanvas.removeGameKeyEvent [self keyCode repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping_pDemoCanvas:getInstanceForCanvas self keyCode))
      (if (not (rawequal gameKey self.NONE_pDemoCanvas))
        (do
          (var gameKeyEvent (self.gameKeyEventFactory_pDemoCanvas:getInstanceForInput self gameKey))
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
  (java_overload DemoCanvas "removeGameKeyEvent" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "boolean"))) "INT:,BOOLEAN:"))
(fn DemoCanvas.pause [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:close)
    (self:setPaused true)
    (set self.gameRunnable (NullWaitGameRunnable.getInstance))
    (self.gameCanvas_pDemoCanvas:pause)))
(java_overload DemoCanvas "pause" 0 nil "")
(fn DemoCanvas.unPause [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:open)
    (self.gameCanvas_pDemoCanvas:unPause)
    (set self.gameRunnable self.gameCanvas_pDemoCanvas.gameRunnable)
    (self:setPaused false)))
(java_overload DemoCanvas "unPause" 0 nil "")
(fn DemoCanvas.isPausable [self]
  (if (rawequal (: (CurrentDisplayableFactory.getInstance) "getUsedRunnable") (NullWaitGameRunnable.getInstance))
    (do
      true)
    (do
      false)))
(java_overload DemoCanvas "isPausable" 0 nil "")
(fn DemoCanvas.isGameOver [self]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings.NOT_IMPLEMENTED) "append" " since not a game")) self "isGameOver")
  false)
(java_overload DemoCanvas "isGameOver" 0 nil "")
(fn DemoCanvas.setLoadStateHashtable [self hashtable]
  (self.logUtil:putF "Trying to continue a demo lol - only continue a game canvas not the demo" self "setLoadStateHashtable")
  (values))
(do
  (java_overload DemoCanvas "setLoadStateHashtable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ABHashtable")))) "ClassOrInterfaceType:ABHashtable"))
(fn DemoCanvas.getLoadStateHashtable [self]
  (self.logUtil:putF "Trying to continue a demo lol - only continue a game canvas not the demo" self "getLoadStateHashtable")
  self.stdUtil.NULL_TABLE)
(java_overload DemoCanvas "getLoadStateHashtable" 0 nil "")
(fn DemoCanvas.getCurrentStateHashtable [self]
  (self.logUtil:putF "Trying to save the AI lol" self "getCurrentStateHashtable")
  self.stdUtil.NULL_TABLE)
(java_overload DemoCanvas "getCurrentStateHashtable" 0 nil "")
(fn DemoCanvas.setHighScoreSubmitted [self isNotUsed] nil)
(do
  (java_overload DemoCanvas "setHighScoreSubmitted" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn DemoCanvas.paint [self graphics]
  (self.paintableInterface_pDemoCanvas:paint graphics)
  (self.paintedSpecialAnimationInterface_pDemoCanvas:paintXY graphics 0 0)
  (self.highScoresPaintable_pDemoCanvas:paint graphics)
  (: (self:getBasicGameDemoPaintable) "paint" graphics)
  (self.overlayPaintable_pDemoCanvas:paint graphics)
  (self.fullscreenPaintable:paint graphics)
  (self.progressPaintable_pDemoCanvas:paint graphics)
  (values))
(do
  (java_overload DemoCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn DemoCanvas.paintThreed [self graphics]
  (self.paintableInterface_pDemoCanvas:paintThreed graphics)
  (self.paintedSpecialAnimationInterface_pDemoCanvas:paintThreedXYZ graphics 0 0 0)
  (values))
(do
  (java_overload DemoCanvas "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn DemoCanvas.processGameOver [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.logUtil:putF "Not Implemented since not a game" self "setGameOver")))
(java_overload DemoCanvas "processGameOver" 0 nil "")
(fn DemoCanvas.demoStateChange [self]
  (var newState (- (band (+ (+ self.state_pDemoCanvas 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (> newState 2)
    (do
      (set newState 0)) (rawequal newState 2)
    (do
      (if (not (pick-values 1 (self.highScoresHelper_pDemoCanvas:isAnyHighScores)))
        (do
          (set newState 0))
        (do
          (var highScores (self.highScoresHelper_pDemoCanvas:getNextHighScores))
          (if (rawequal highScores (NullHighScoresSingletonFactory.getInstance))
            (do
              (set newState 0))
            (do
              (: (self:getRealHighScoresPaintable) "setHighScores" highScores)))))))
  (self:setState newState)
  (self:updateDemoState)
  (values))
(java_overload DemoCanvas "demoStateChange" 0 nil "")
(fn DemoCanvas.updateDemoState [self]
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (SmallIntegerSingletonFactory.getInstance) "createInstance" self.state_pDemoCanvas)) self self.SET_STATE_pDemoCanvas)
  (: (self:getBasicGameDemoPaintable) "setState" self.state_pDemoCanvas)
  (if (rawequal self.state_pDemoCanvas 0)
    (do
      (set self.highScoresPaintable_pDemoCanvas (NullPaintable.getInstance))
      (set self.paintedSpecialAnimationInterface_pDemoCanvas (self:getSpecialAnimationInterface))
      (if (and (not (pick-values 1 (self.demoGameRunnable_pDemoCanvas:isRunning))) (self.gameCanvas_pDemoCanvas:isInitialized))
        (do
          (: (self:getSpecialAnimationInterface) "reset")))) (rawequal self.state_pDemoCanvas 1)
    (do
      (set self.paintedSpecialAnimationInterface_pDemoCanvas (SpecialAnimation.getInstance))) (rawequal self.state_pDemoCanvas 2)
    (do
      (set self.highScoresPaintable_pDemoCanvas (self:getRealHighScoresPaintable))))
  (var gameAdState (self.gameAdStateFactory:getCurrentInstance))
  (gameAdState:processPageAdState)
  (values))
(java_overload DemoCanvas "updateDemoState" 0 nil "")
(fn DemoCanvas.getNextRandom [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(java_overload DemoCanvas "getNextRandom" 0 nil "")
(fn DemoCanvas.createGameLayerManager [self randomValue]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(do
  (java_overload DemoCanvas "createGameLayerManager" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DemoCanvas.createRunnable [self randomLevel]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(do
  (java_overload DemoCanvas "createRunnable" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DemoCanvas.create [self]
  (PreLogUtil.put self.commonStrings.START self "create")
  (set self.highScoresPaintable_pDemoCanvas (NullPaintable.getInstance))
  (var randomLevel (self:getNextRandom))
  (set self.gameCanvas_pDemoCanvas (self:createRunnable randomLevel))
  (set self.basicColor_pDemoCanvas (: (self.gameCanvas_pDemoCanvas:getLayerManager) "getForegroundBasicColor"))
  (: (self:getRealHighScoresPaintable) "setBasicColorP" self.basicColor_pDemoCanvas)
  (self.gameCanvas_pDemoCanvas:setGameCanvasStartListener self)
  (var gameInfo (: (self.gameCanvas_pDemoCanvas:getLayerManager) "getGameInfo"))
  (: (self:getHighScoresFactoryInterface) "fetchHighScores" gameInfo self.highScoresHelper_pDemoCanvas)
  (values))
(java_overload DemoCanvas "create" 0 nil "")
(fn DemoCanvas.start [self]
  (var gameCanvas self.gameCanvas_pDemoCanvas)
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Game Thread in DemoCanvas: ") "append" (self.stringUtil:toString gameCanvas))) self self.commonStrings.START)
  (set self.canvasThread_pDemoCanvas (self.threadFactoryUtil_pDemoCanvas:getInstanceGameCanvasRunnable gameCanvas))
  (self.gameCanvas_pDemoCanvas:setThread self.canvasThread_pDemoCanvas)
  (self.threadFactoryUtil_pDemoCanvas:start self.canvasThread_pDemoCanvas)
  (if (rawequal (self:getWait) (. (NullWaitGameRunnable.getInstance) "WAIT"))
    (do
      (self:setWait (self:getTempWait)))))
(java_overload DemoCanvas "start" 0 nil "")
(fn DemoCanvas.preDemoProcess [self]
  (if (or (not (pick-values 1 (self.gameCanvas_pDemoCanvas:isInitialized))) (rawequal (self.gameCanvas_pDemoCanvas:getTitle) NullGameCanvas.NO_GAME))
    (do
      (if (AllBinaryMediaManager.update)
        (do
          (if (not (pick-values 1 (: (PrimaryPlayerQueueFactory.getInstance) "process")))
            (do
              (: (SecondaryPlayerQueueFactory.getInstance) "process")))))))
  (self.overlayPaintable_pDemoCanvas:update)
  (values))
(java_overload DemoCanvas "preDemoProcess" 0 nil "")
(fn DemoCanvas.process [self]
  ((java_super RunnableCanvas "process" 0) self)
  (: (self:getMenuInputProcessor) "processInputList")
  (self:preDemoProcess)
  (if (rawequal self.state_pDemoCanvas 0)
    (do
      (var indexedAnimationBehavior (pick-values 1 (: (self:getSpecialAnimationInterface) "getAnimationBehavior")))
      (if (< indexedAnimationBehavior.loopIndex 1)
        (do
          (self.timeDelayHelper_pDemoCanvas:setStartTimeTNT)))
      (var demoGameMidlet (self:getCustomCommandListener))
      (if (and (not (rawequal self.gameCanvas_pDemoCanvas (NullGameCanvas.getInstance))) (self.gameCanvas_pDemoCanvas:isGameOver))
        (do
          (self:stopGameDemo)
          (var randomLevel (self:getNextRandom))
          (var gameInfo (: (self.gameCanvas_pDemoCanvas:getLayerManager) "getGameInfo"))
          (gameInfo:setCurrentLevel randomLevel)
          (self.gameCanvas_pDemoCanvas:setGameOver false)
          (self:start)) (and (rawequal self.gameCanvas_pDemoCanvas (NullGameCanvas.getInstance)) (demoGameMidlet:isReady))
        (do
          (if (not (pick-values 1 (self.demoGameRunnable_pDemoCanvas:isRunning)))
            (do
              (self:startDemoGame)
              (self.demoGameRunnable_pDemoCanvas:setRunning true)
              (var thread (self.threadFactoryUtil_pDemoCanvas:getInstanceForRunnable self.demoGameRunnable_pDemoCanvas))
              (self.demoGameRunnable_pDemoCanvas:setThread thread)
              (self.threadFactoryUtil_pDemoCanvas:start thread))))))))
(java_overload DemoCanvas "process" 0 nil "")
(fn DemoCanvas.startDemoGame [self]
  (DemoCanvasProgressUtil.showProgress self)
  (values))
(java_overload DemoCanvas "startDemoGame" 0 nil "")
(fn DemoCanvas.stopGameDemo [self]
  (if (not (rawequal self.gameCanvas_pDemoCanvas (NullGameCanvas.getInstance)))
    (do
      (self.logUtil:putF "Set Running False" self "stopGameDemo")
      (self.gameCanvas_pDemoCanvas:setRunning false)))
  (: (ThreadUtil.getInstance) "join" self.canvasThread_pDemoCanvas)
  (values))
(java_overload DemoCanvas "stopGameDemo" 0 nil "")
(fn DemoCanvas.showGamePaintable [self]
  (var METHOD_NAME "showGamePaintable")
  (PreLogUtil.put self.commonStrings.START self METHOD_NAME)
  (var isDefault (J2MEUtil.isHTML))
  (if (and (and (not (rawequal self.gameCanvas_pDemoCanvas (NullGameCanvas.getInstance))) (or (or (self.gameCanvas_pDemoCanvas:isRunning) isDefault) SWTUtil.isSWT)) (not (pick-values 1 (rawequal (self.gameCanvas_pDemoCanvas:getType) NullGameCanvas.TYPE))))
    (do
      (set self.gameRunnable self.gameCanvas_pDemoCanvas.gameRunnable)
      (PreLogUtil.put "Showing Game" self METHOD_NAME)
      (self:setPaintableInterface self.gameCanvas_pDemoCanvas))
    (do
      (set self.gameRunnable (NullWaitGameRunnable.getInstance))
      (PreLogUtil.put "Not Showing Game" self METHOD_NAME)
      (self:setPaintableInterface (self:getDefaultPaintableInterface)))))
(java_overload DemoCanvas "showGamePaintable" 0 nil "")
(fn DemoCanvas.isReadyForStateChange [self]
  (and (not (pick-values 1 (self.demoGameRunnable_pDemoCanvas:isRunning))) (self.gameCanvas_pDemoCanvas:isInitialized)))
(java_overload DemoCanvas "isReadyForStateChange" 0 nil "")
(fn DemoCanvas.processGame [self]
  (self.gameRunnable:run)
  (if (and (not (pick-values 1 (self.specialAnimationInterface_pDemoCanvas:isComplete))) (self:isReadyForStateChange))
    (do
      (self.specialAnimationInterface_pDemoCanvas:nextFrame)))
  (if (and (self.timeDelayHelper_pDemoCanvas:isTimeTNT) (self:isReadyForStateChange))
    (do
      (self:demoStateChange))
    (do
      (self:process))))
(java_overload DemoCanvas "processGame" 0 nil "")
(fn DemoCanvas.run [self]
  (self.logUtil:putF self.commonStrings.START_RUNNABLE self self.commonStrings.RUN)
  (var (try_ok try_error try_value) (pcall (fn []
      (var progressCanvas (ProgressCanvasFactory.getInstance))
      (var features (Features.getInstance))
      (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (progressCanvas:addNormalPortion 50 "Demo Thread")
      (self:setCurrentThread)
      (self:setRunning true)
      (if (features:isFeature (. (MainFeatureFactory.getInstance) "LOAD_ONDEMAND"))
        (do
          (progressCanvas:end_))
        (do
          (progressCanvas:addNormalPortion 50 "Demo Thread Running")))
      (self.fullScreenUtil_pDemoCanvas:initOnRun self (self:getCustomCommandListener))
      (self:initMenu)
      (self:initPostPaint)
      (self:updateDemoState)
      (if (features:isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        (do
          (while (or (rawequal self.gameCanvas_pDemoCanvas (NullGameCanvas.getInstance)) (not (pick-values 1 (self.gameCanvas_pDemoCanvas:isInitialized))))
            (self.loopTimeHelper:setStartTimeTNT)
            (self:processGame)
            (self:processLoopSleep))
          (var demoGameRunnable (DemoGameRunnable.new self))
          (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
          (currentDisplayableFactory:setRunnable demoGameRunnable)
          (currentDisplayableFactory:setMyCanvas self)
          (: (OpenGLThreadUtil.getInstance) "onResume")))
      (if (or (features:isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD) (J2MEUtil.isHTML))
        (do
          (var demoGameRunnable (DemoGameRunnable.new self))
          (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
          (currentDisplayableFactory:setRunnable demoGameRunnable)
          (currentDisplayableFactory:setMyCanvas self))
        (do
          (self:runCanvasLoop))))))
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
(java_overload DemoCanvas "run" 0 nil "")
(fn DemoCanvas.runCanvasLoop [self]
  (while (self:isRunning)
    (self:run3))
  (self:end_)
  (values))
(java_overload DemoCanvas "runCanvasLoop" 0 nil "")
(fn DemoCanvas.run3 [self]
  (self.loopTimeHelper:setStartTimeTNT)
  (self:processGame)
  (self:processLoopSleep)
  (values))
(java_overload DemoCanvas "run3" 0 nil "")
(fn DemoCanvas.setRunning [self running]
  (if running
    (do
      (do
        (if (= self nil)
          (do
            (error ((. (require "java.lang.NullPointerException") "new")) 0)))
        (set self.demoEnded_pDemoCanvas false))))
  ((java_super RunnableCanvas "setRunning" 1) self running)
  (var (try_ok try_error try_value) (pcall (fn []
      (var features (Features.getInstance))
      (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (if running
        nil
        (do
          (if (or (or (features:isDefault openGLFeatureFactory.OPENGL) (J2MEUtil.isHTML)) SWTUtil.isSWT)
            (do
              (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
              (currentDisplayableFactory:clearRunnable)
              (self:end_))))))))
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
  (java_overload DemoCanvas "setRunning" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn DemoCanvas.end_ [self]
  (var jf_ret_135 false)
  (var jf_val_135 nil)
  (do
    (if (= self nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if self.demoEnded_pDemoCanvas
      (do
        (set jf_ret_135 true)))
    (when (not jf_ret_135)
      (set self.demoEnded_pDemoCanvas true)))
  (if jf_ret_135 jf_val_135
    (do
    (var progressCanvas (ProgressCanvasFactory.getInstance))
    (var features (Features.getInstance))
    (self.baseGameStatistics_pDemoCanvas:add ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" DemoCanvas.BOT_GAME_STATS) "append" ((. (require "allbinary_java") "to_string") self.baseGameStatistics_pDemoCanvas)) "append" (. (CommonSeps.getInstance) "NEW_LINE"))))
    (self.baseGameStatistics_pDemoCanvas:init)
    (if (features:isFeature (. (MainFeatureFactory.getInstance) "LOAD_ONDEMAND"))
      (do
        (progressCanvas:start)))
    (self.logUtil:putF "Demo End" self self.commonStrings.RUN)
    (self:close)
    (: (DisplayChangeEventHandler.getInstance) "removeListener" self)
    (self:stopGameDemo)
    (values))))
(java_overload DemoCanvas "end_" 0 nil "")
(fn DemoCanvas.setGameState [self gameState] nil)
(do
  (java_overload DemoCanvas "setGameState" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameState")))) "ClassOrInterfaceType:GameState"))
(fn DemoCanvas.getGameState [self]
  self.gameStateFactory.PLAYING_GAME_STATE)
(java_overload DemoCanvas "getGameState" 0 nil "")
(fn DemoCanvas.getGameCanvasRunnableInterface [self]
  self.gameCanvas_pDemoCanvas)
(java_overload DemoCanvas "getGameCanvasRunnableInterface" 0 nil "")
(fn DemoCanvas.isDemoLoading [self]
  (var gameCanvas self.gameCanvas_pDemoCanvas)
  (if (rawequal gameCanvas (NullGameCanvas.getInstance))
    (do
      true) (gameCanvas:isInitialized)
    (do
      false)
    (do
      true)))
(java_overload DemoCanvas "isDemoLoading" 0 nil "")
(fn DemoCanvas.getState [self]
  self.state_pDemoCanvas)
(java_overload DemoCanvas "getState" 0 nil "")
(fn DemoCanvas.setState [self state]
  (set self.state_pDemoCanvas state))
(do
  (java_overload DemoCanvas "setState" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DemoCanvas.isHighScoreSubmitted [self]
  (self.logUtil:putF "Wow the AI got a high score!" self "isHighScoreSubmitted")
  false)
(java_overload DemoCanvas "isHighScoreSubmitted" 0 nil "")
(fn DemoCanvas.getRealHighScoresPaintable [self]
  self.realHighScoresPaintable_pDemoCanvas)
(java_overload DemoCanvas "getRealHighScoresPaintable" 0 nil "")
(fn DemoCanvas.setSpecialAnimationInterface [self specialAnimationInterface]
  (specialAnimationInterface:setFrame 0)
  (set self.specialAnimationInterface_pDemoCanvas specialAnimationInterface))
(do
  (java_overload DemoCanvas "setSpecialAnimationInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "SpecialAnimation")))) "ClassOrInterfaceType:SpecialAnimation"))
(fn DemoCanvas.getSpecialAnimationInterface [self]
  self.specialAnimationInterface_pDemoCanvas)
(java_overload DemoCanvas "getSpecialAnimationInterface" 0 nil "")
(fn DemoCanvas.setPaintableInterface [self paintableInterface]
  (set self.paintableInterface_pDemoCanvas paintableInterface))
(do
  (java_overload DemoCanvas "setPaintableInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PaintableInterface")))) "ClassOrInterfaceType:PaintableInterface"))
(fn DemoCanvas.getPaintableInterface [self]
  self.paintableInterface_pDemoCanvas)
(java_overload DemoCanvas "getPaintableInterface" 0 nil "")
(fn DemoCanvas.setDefaultPaintableInterface [self defaultPaintableInterface]
  (set self.defaultPaintableInterface_pDemoCanvas defaultPaintableInterface))
(do
  (java_overload DemoCanvas "setDefaultPaintableInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable")))) "ClassOrInterfaceType:Paintable"))
(fn DemoCanvas.getDefaultPaintableInterface [self]
  self.defaultPaintableInterface_pDemoCanvas)
(java_overload DemoCanvas "getDefaultPaintableInterface" 0 nil "")
(fn DemoCanvas.getHighScoresFactoryInterface [self]
  self.highScoresFactoryInterface_pDemoCanvas)
(java_overload DemoCanvas "getHighScoresFactoryInterface" 0 nil "")
(fn DemoCanvas.setMenuInputProcessor [self menuInputProcessor]
  (set self.menuInputProcessor_pDemoCanvas menuInputProcessor))
(do
  (java_overload DemoCanvas "setMenuInputProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicMenuInputProcessor")))) "ClassOrInterfaceType:BasicMenuInputProcessor"))
(fn DemoCanvas.getMenuInputProcessor [self]
  self.menuInputProcessor_pDemoCanvas)
(java_overload DemoCanvas "getMenuInputProcessor" 0 nil "")
(fn DemoCanvas.getMenuForm [self]
  self.menuForm_pDemoCanvas)
(java_overload DemoCanvas "getMenuForm" 0 nil "")
(fn DemoCanvas.setMenuForm [self menuForm]
  (set self.menuForm_pDemoCanvas menuForm))
(do
  (java_overload DemoCanvas "setMenuForm" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ScrollSelectionForm")))) "ClassOrInterfaceType:ScrollSelectionForm"))
(fn DemoCanvas.isInitialized [self]
  self.initialized_pDemoCanvas)
(java_overload DemoCanvas "isInitialized" 0 nil "")
(fn DemoCanvas.getOverlayPaintable [self]
  self.overlayPaintable_pDemoCanvas)
(java_overload DemoCanvas "getOverlayPaintable" 0 nil "")
(fn DemoCanvas.setBasicGameDemoPaintable [self basicGameDemoPaintable]
  (set self.basicGameDemoPaintable_pDemoCanvas basicGameDemoPaintable))
(do
  (java_overload DemoCanvas "setBasicGameDemoPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StatePaintable")))) "ClassOrInterfaceType:StatePaintable"))
(fn DemoCanvas.getBasicGameDemoPaintable [self]
  self.basicGameDemoPaintable_pDemoCanvas)
(java_overload DemoCanvas "getBasicGameDemoPaintable" 0 nil "")
(fn DemoCanvas.setTempWait [self tempWait]
  (set self.tempWait_pDemoCanvas tempWait))
(do
  (java_overload DemoCanvas "setTempWait" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn DemoCanvas.getTempWait [self]
  self.tempWait_pDemoCanvas)
(java_overload DemoCanvas "getTempWait" 0 nil "")
(fn DemoCanvas.isSingleThread [self]
  (or (: (OpenGLFeatureUtil.getInstance) "isAnyThreed") SWTUtil.isSWT))
(java_overload DemoCanvas "isSingleThread" 0 nil "")
(fn DemoCanvas.isRunningInAnotherThread [self]
  (var features (Features.getInstance))
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (if (features:isDefault openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    (do
      true)
    (do
      (self:isRunning))))
(java_overload DemoCanvas "isRunningInAnotherThread" 0 nil "")
(fn DemoCanvas.getGameInitializationInterfaceFactoryInterface [self]
  self.gameInitializationInterfaceFactoryInterface_pDemoCanvas)
(java_overload DemoCanvas "getGameInitializationInterfaceFactoryInterface" 0 nil "")
(fn DemoCanvas.getType [self]
  DemoCanvas.TYPE)
(java_overload DemoCanvas "getType" 0 nil "")
(fn DemoCanvas.getTitle [self]
  ((java_super RunnableCanvas "getTitle" 0) self))
(java_overload DemoCanvas "getTitle" 0 nil "")
(fn DemoCanvas.isPaused [self]
  ((java_super RunnableCanvas "isPaused" 0) self))
(java_overload DemoCanvas "isPaused" 0 nil "")
(set DemoCanvas.id 0)
(set DemoCanvas.BOT_GAME_STATS "Bot Game Statistics: ")
(set DemoCanvas.TYPE 3)
DemoCanvas

