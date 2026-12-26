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
(var GameCommandCanvas {})
(tset package.loaded "org.allbinary.game.displayable.canvas.GameCommandCanvas" GameCommandCanvas)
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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var NullCommandListener (java_lazy "javax.microedition.lcdui.NullCommandListener"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var RepaintBehavior (java_lazy "org.allbinary.game.displayable.RepaintBehavior"))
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
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyCanvas (require "org.allbinary.graphics.displayable.MyCanvas"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var DisplayChangeEventHandler (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler"))
(var DisplayChangeEventListener (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEventListener"))
(var ScreenRepaintProcessorFactory (java_lazy "org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var CommandCurrentSelectionFormFactory (java_lazy "org.allbinary.graphics.form.CommandCurrentSelectionFormFactory"))
(var FormPaintable (java_lazy "org.allbinary.graphics.form.FormPaintable"))
(var FormTypeFactory (java_lazy "org.allbinary.graphics.form.FormTypeFactory"))
(var PaintableForm (java_lazy "org.allbinary.graphics.form.PaintableForm"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var ScrollSelectionFormNoneFactory (java_lazy "org.allbinary.graphics.form.ScrollSelectionFormNoneFactory"))
(var CommandTextItemArrayFactory (java_lazy "org.allbinary.graphics.form.item.CommandTextItemArrayFactory"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var AllCommandsVisitor (java_lazy "org.allbinary.graphics.form.item.validation.AllCommandsVisitor"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var MenuListener (require "org.allbinary.game.displayable.canvas.MenuListener"))
(var BasicMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.BasicMenuInputProcessor"))
(var ImmediateCommandFormInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor"))
(var NoMenuInputProcessor (java_lazy "org.allbinary.game.displayable.canvas.NoMenuInputProcessor"))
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
(set GameCommandCanvas.__index GameCommandCanvas)
(set GameCommandCanvas.className "GameCommandCanvas")
(set GameCommandCanvas.javaClassName "org.allbinary.game.displayable.canvas.GameCommandCanvas")
(setmetatable GameCommandCanvas {"__index" MyCanvas})
(set GameCommandCanvas.java_implements " MenuListener DisplayChangeEventListener UpdateMyFontInterface ")
(do
  (set GameCommandCanvas.java_interfaces (fn []
      [MenuListener DisplayChangeEventListener UpdateMyFontInterface])))
(fn GameCommandCanvas._init_fields [self]
  (set self.repaintProcessor_pGameCommandCanvas (: (ScreenRepaintProcessorFactory.getInstance) "create" self))
  (set self.gameInputStrings (GameInputStrings.getInstance))
  (if (= self.foregroundBasicColor nil)
    (do
      (set self.foregroundBasicColor nil)))
  (if (= self.backgroundBasicColor nil)
    (do
      (set self.backgroundBasicColor nil)))
  (set self.inputToGameKeyMapping (: (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance") "getInputMapping"))
  (set self.gameKeyFactory (GameKeyFactory.getInstance))
  (set self.gameKeyEventFactory_pGameCommandCanvas (GameKeyEventFactory.getInstance))
  (set self.downGameKeyEventHandler_pGameCommandCanvas (DownGameKeyEventHandler.getInstance))
  (set self.upGameKeyEventHandler_pGameCommandCanvas (UpGameKeyEventHandler.getInstance))
  (if (= self.repaintBehavior nil)
    (do
      (set self.repaintBehavior nil)))
  (set self.updateMyFontProcessor (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor self.updateMyFontProcessor)
  (if (= self.foregroundColor nil)
    (do
      (set self.foregroundColor 0)))
  (if (= self.backgroundColor nil)
    (do
      (set self.backgroundColor 0)))
  (set self.menuInputProcessor_pGameCommandCanvas (NoMenuInputProcessor.getInstance))
  (set self.menuPaintable_pGameCommandCanvas (NullPaintable.getInstance))
  (set self.menuForm_pGameCommandCanvas (PaintableForm.getNullPaintableForm))
  (set self.isSingleKeyRepeatableProcessing_pGameCommandCanvas (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")))
  (set self.fontHeight 0))
(fn GameCommandCanvas._jinit [self cmdListener name backgroundBasicColor foregroundBasicColor]
  (java_super_init MyCanvas self name (. (CanvasStrings.getInstance) "EMPTY_CHILD_NAME_LIST"))
  (GameCommandCanvas._init_fields self)
  (set self.repaintBehavior (RepaintBehavior.getInstance))
  (set self.foregroundBasicColor foregroundBasicColor)
  (set self.backgroundBasicColor backgroundBasicColor)
  (set self.foregroundColor ((. (require "allbinary_java") "number_value") self.foregroundBasicColor "intValue"))
  (set self.backgroundColor ((. (require "allbinary_java") "number_value") self.backgroundBasicColor "intValue"))
  (self:initCommands cmdListener)
  (if (not (rawequal cmdListener NullCommandListener.NULL_COMMAND_LISTENER))
    (do
      (var (try_ok try_error try_value) (pcall (fn []
      (self:initMenu)
      (self.repaintProcessor_pGameCommandCanvas:process)
      (values))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (error ((. (require "java.lang.RuntimeException") "new")) 0)))))
      (if (not try_ok)
        (do
          (error try_error 0)))))
  self)
(fn GameCommandCanvas.new [...]
  (var self (setmetatable {} GameCommandCanvas))
  (GameCommandCanvas._jinit self ...)
  self)
(fn GameCommandCanvas.updateMeasurement [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (var font (graphics:getFont))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" self.commonStrings.START) "append" self.canvasStrings.FD_WIDTH) "appendint" (MyFontProcessor.defaultCharWidth font)) "append" self.canvasStrings.FD_HEIGHT) "appendint" (font:getHeight))) self self.canvasStrings.UPDATE_MEASUREMENT)
      (set self.fontHeight (font:getHeight))
      (var rectangle (self:createRectangle (self.menuForm_pGameCommandCanvas:size)))
      (self.menuForm_pGameCommandCanvas:init rectangle (. (FormTypeFactory.getInstance) "VERTICAL_CENTER_FORM"))
      (self:update)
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
      (error try_error 0)))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload GameCommandCanvas "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn GameCommandCanvas.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(do
  (java_overload GameCommandCanvas "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn GameCommandCanvas.onDisplayChangeEvent [self displayChangeEvent]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings.START) "append" ((. (require "allbinary_java") "to_string") (DisplayInfoSingleton.getInstance)))) self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
  (set self.myFontProcessor self.updateMyFontProcessor))
(do
  (java_overload GameCommandCanvas "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent")))) "ClassOrInterfaceType:DisplayChangeEvent"))
(fn GameCommandCanvas.initCommands [self cmdListener]
  (self:removeAllCommands)
  (self:addCommand (. (GameCommandsFactory.getInstance) "CLOSE_AND_SHOW_GAME_CANVAS"))
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload GameCommandCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn GameCommandCanvas.initMenu [self]
  (var form (self:createForm))
  (set self.menuForm_pGameCommandCanvas form)
  (if (not (rawequal form (ScrollSelectionFormNoneFactory.getInstance)))
    (do
      (self:setMenuInputProcessor (ImmediateCommandFormInputProcessor.new (BasicArrayListD.new) (- 1) self form))
      (set self.menuPaintable_pGameCommandCanvas (FormPaintable.new form))))
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(java_overload GameCommandCanvas "initMenu" 0 nil "")
(fn GameCommandCanvas.createForm [self]
  (var items (: (CommandTextItemArrayFactory.new (AllCommandsVisitor.new)) "getInstance" (self:getCommandStack) self.backgroundBasicColor self.foregroundBasicColor))
  (var rectangle (self:createRectangle (or items.n (length items))))
  (CommandCurrentSelectionFormFactory.getInstance (. (StringUtil.getInstance) "EMPTY_STRING") items rectangle (. (FormTypeFactory.getInstance) "VERTICAL_CENTER_FORM") 15 false self.backgroundBasicColor self.foregroundBasicColor))
(java_overload GameCommandCanvas "createForm" 0 nil "")
(fn GameCommandCanvas.createRectangle [self size]
  (var height (- (band (+ (* size self.fontHeight) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var startY (- (band (+ (- (pick-values 1 (java_idiv (- (band (+ (* (self.displayInfo:getLastHeight) 2) 0x80000000) 0xFFFFFFFF) 0x80000000) 3)) height) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var pointFactory (PointFactory.getInstance))
  (var rectangle (Rectangle.new (pointFactory:createXY 30 startY) (- (band (+ (- (self.displayInfo:getLastWidth) 30) 0x80000000) 0xFFFFFFFF) 0x80000000) startY))
  rectangle)
(do
  (java_overload GameCommandCanvas "createRectangle" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GameCommandCanvas.open [self]
  (self.logUtil:putF self.commonStrings.START self "open")
  (: (BasicMotionGesturesHandler.getInstance) "addListenerInterface" (self:getMenuInputProcessor))
  (: (GameKeyEventHandler.getInstance) "addListener" (self:getMenuInputProcessor))
  (: (DisplayChangeEventHandler.getInstance) "addListenerInterface" self)
  (values))
(java_overload GameCommandCanvas "open" 0 nil "")
(fn GameCommandCanvas.close [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CLOSE)
  (: (BasicMotionGesturesHandler.getInstance) "removeListener" (self:getMenuInputProcessor))
  (: (GameKeyEventHandler.getInstance) "removeListener" (self:getMenuInputProcessor))
  (: (DisplayChangeEventHandler.getInstance) "removeListener" self)
  (values))
(java_overload GameCommandCanvas "close" 0 nil "")
(fn GameCommandCanvas.update [self]
  (self.repaintProcessor_pGameCommandCanvas:process)
  (values))
(java_overload GameCommandCanvas "update" 0 nil "")
(fn GameCommandCanvas.getSourceId [self]
  GameCommandCanvas.id)
(java_overload GameCommandCanvas "getSourceId" 0 nil "")
(fn GameCommandCanvas.keyPressed [self keyCode]
  (self:keyPressedByDevice keyCode 0)
  (values))
(do
  (java_overload GameCommandCanvas "keyPressed" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GameCommandCanvas.keyReleased [self keyCode]
  (self:keyReleasedByDevice keyCode 0)
  (values))
(do
  (java_overload GameCommandCanvas "keyReleased" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GameCommandCanvas.keyRepeated [self keyCode]
  (self:keyRepeatedByDevice keyCode 0)
  (values))
(do
  (java_overload GameCommandCanvas "keyRepeated" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn GameCommandCanvas.keyPressedByDevice [self keyCode deviceId]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (. (CommonSeps.getInstance) "SPACE")) "appendint" keyCode)) self self.gameInputStrings.KEY_PRESSED)
  (self:addGameKeyEvent keyCode 0 false)
  (values))
(do
  (java_overload GameCommandCanvas "keyPressedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn GameCommandCanvas.keyReleasedByDevice [self keyCode deviceId]
  (self:removeGameKeyEvent keyCode deviceId false)
  (values))
(do
  (java_overload GameCommandCanvas "keyReleasedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn GameCommandCanvas.keyRepeatedByDevice [self keyCode deviceId]
  (if self.isSingleKeyRepeatableProcessing_pGameCommandCanvas
    (do
      (self:addGameKeyEvent keyCode deviceId true))))
(do
  (java_overload GameCommandCanvas "keyRepeatedByDevice" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn GameCommandCanvas.addGameKeyEvent [self keyCode deviceId repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping:getInstanceForCanvas self keyCode))
      (if (not (rawequal gameKey self.gameKeyFactory.NONE))
        (do
          (var gameKeyEvent (self.gameKeyEventFactory_pGameCommandCanvas:getInstanceForInput self gameKey))
          (self.downGameKeyEventHandler_pGameCommandCanvas:fireEvent gameKeyEvent)
          (: (self.downGameKeyEventHandler_pGameCommandCanvas:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent))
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
  (java_overload GameCommandCanvas "addGameKeyEvent" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "boolean"))) "INT:,INT:,BOOLEAN:"))
(fn GameCommandCanvas.removeGameKeyEvent [self keyCode deviceId repeated]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameKey (self.inputToGameKeyMapping:getInstanceForCanvas self keyCode))
      (if (not (rawequal gameKey self.gameKeyFactory.NONE))
        (do
          (var gameKeyEvent (self.gameKeyEventFactory_pGameCommandCanvas:getInstanceForInput self gameKey))
          (self.upGameKeyEventHandler_pGameCommandCanvas:fireEvent gameKeyEvent)
          (: (self.upGameKeyEventHandler_pGameCommandCanvas:getInstanceForDevice deviceId) "fireEvent" gameKeyEvent))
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
  (java_overload GameCommandCanvas "removeGameKeyEvent" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "boolean"))) "INT:,INT:,BOOLEAN:"))
(fn GameCommandCanvas.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (self.menuPaintable_pGameCommandCanvas:paint graphics)
  (self.repaintBehavior:repaint self)
  (values))
(do
  (java_overload GameCommandCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn GameCommandCanvas.setMenuInputProcessor [self menuInputProcessor]
  (set self.menuInputProcessor_pGameCommandCanvas menuInputProcessor))
(do
  (java_overload GameCommandCanvas "setMenuInputProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicMenuInputProcessor")))) "ClassOrInterfaceType:BasicMenuInputProcessor"))
(fn GameCommandCanvas.getMenuInputProcessor [self]
  self.menuInputProcessor_pGameCommandCanvas)
(java_overload GameCommandCanvas "getMenuInputProcessor" 0 nil "")
(set GameCommandCanvas.id 0)
GameCommandCanvas

