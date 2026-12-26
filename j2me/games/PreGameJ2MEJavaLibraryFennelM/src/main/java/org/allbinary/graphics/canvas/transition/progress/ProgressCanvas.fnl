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
;; package org.allbinary.graphics.canvas.transition.progress
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ProgressCanvas {})
(tset package.loaded "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas" ProgressCanvas)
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
(var NullCanvas (java_lazy "javax.microedition.lcdui.NullCanvas"))
(var NullCommandListener (java_lazy "javax.microedition.lcdui.NullCommandListener"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var RunnableCanvas (require "org.allbinary.canvas.RunnableCanvas"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var ABCustomGaugeItem (java_lazy "org.allbinary.graphics.form.item.ABCustomGaugeItem"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AllBinaryMidlet (java_lazy "org.allbinary.midlet.AllBinaryMidlet"))
(var PathFindingThreadPool (java_lazy "org.allbinary.thread.PathFindingThreadPool"))
(var ThreadPool (java_lazy "org.allbinary.thread.ThreadPool"))
(var ProgressEndListener (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressEndListener"))
(var ProgressPaintable (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressPaintable"))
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
(set ProgressCanvas.__index ProgressCanvas)
(set ProgressCanvas.className "ProgressCanvas")
(set ProgressCanvas.javaClassName "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas")
(setmetatable ProgressCanvas {"__index" RunnableCanvas})
(set ProgressCanvas.java_implements " PaintableInterface UpdateMyFontInterface ")
(do
  (set ProgressCanvas.java_interfaces (fn []
      [PaintableInterface UpdateMyFontInterface])))
(fn ProgressCanvas._init_fields [self]
  (if (= self.hasPainted nil)
    (do
      (set self.hasPainted false)))
  (if (= self.backgroundBasicColor_pProgressCanvas nil)
    (do
      (set self.backgroundBasicColor_pProgressCanvas nil)))
  (set self.GAUGE_PAINTABLE (ProgressPaintable.new self))
  (set self.maxValue_pProgressCanvas 100.0)
  (if (= self.gauge nil)
    (do
      (set self.gauge nil)))
  (set self.TEXT_pProgressCanvas self.commonStrings.LOADING)
  (set self.updateMyFontProcessor_pProgressCanvas (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor_pProgressCanvas self.updateMyFontProcessor_pProgressCanvas)
  (set self.allbinaryMidlet (AllBinaryMidlet.getNullInstance))
  (if (= self.value_pProgressCanvas nil)
    (do
      (set self.value_pProgressCanvas 0.0)))
  (set self.text_pProgressCanvas self.TEXT_pProgressCanvas)
  (set self.background_pProgressCanvas true)
  (set self.paintable self.GAUGE_PAINTABLE)
  (set self.inProgress false)
  (set self.IN_GAME_PROCESSOR_pProgressCanvas ((fn []
      (var o (or (and Processor.new (Processor.new)) (setmetatable {} {"__index" Processor})))
      (set o.pathFindingThreadPool (PathFindingThreadPool.getInstance))
      (fn o.process [self]
        (self.pathFindingThreadPool:runAPriorityTask)
        (values))
      (java_overload o "process" 0 nil "")
      o)))
  (set self.inGameProcessor (Processor.getInstance))
  (set self.progressEndListener ProgressEndListener.instance_f)
  (set self.backgroundLabel_pProgressCanvas "Background AI Game Loading...")
  (set self.START_BACKGROUND_pProgressCanvas "startBackground")
  (set self.ADD_PORTION "addPortion")
  (set self.ADD_EARLY_PORTION "addEarlyPortion"))
(fn ProgressCanvas._jinit [self title backgroundBasicColor foregroundBasicColor]
  (java_super_init RunnableCanvas self NullCommandListener.NULL_COMMAND_LISTENER (. (CanvasStrings.getInstance) "EMPTY_CHILD_NAME_LIST") false)
  (ProgressCanvas._init_fields self)
  (set self.backgroundBasicColor_pProgressCanvas backgroundBasicColor)
  (set self.gauge (ABCustomGaugeItem.new (. (StringUtil.getInstance) "EMPTY_STRING") (java_int self.maxValue_pProgressCanvas) 0 backgroundBasicColor foregroundBasicColor))
  self)
(fn ProgressCanvas.new [...]
  (var self (setmetatable {} ProgressCanvas))
  (ProgressCanvas._jinit self ...)
  self)
(fn ProgressCanvas.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (self.gauge:setHeight (- (band (+ (+ (font:getHeight) 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.myFontProcessor_pProgressCanvas (MyFontProcessor.getInstance)))
(do
  (java_overload ProgressCanvas "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn ProgressCanvas.init [self gameMidlet]
  (set self.allbinaryMidlet gameMidlet))
(do
  (java_overload ProgressCanvas "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryMidlet")))) "ClassOrInterfaceType:AllBinaryMidlet"))
(fn ProgressCanvas.update [self graphics] nil)
(do
  (java_overload ProgressCanvas "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn ProgressCanvas.initCommands [self cmdListener] nil)
(do
  (java_overload ProgressCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn ProgressCanvas.getMaxValue [self]
  self.maxValue_pProgressCanvas)
(java_overload ProgressCanvas "getMaxValue" 0 nil "")
(fn ProgressCanvas.start [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.START_METHOD_NAME)
  (self:setBackground true)
  (self.gauge:setHeight 30)
  (self.gauge:setLabel self.commonStrings.PLEASE_WAIT)
  (self:setText self.TEXT_pProgressCanvas)
  (self:setValue 0)
  (set self.inGameProcessor (Processor.getInstance))
  (set self.paintable self.GAUGE_PAINTABLE)
  (set self.inProgress true))
(java_overload ProgressCanvas "start" 0 nil "")
(fn ProgressCanvas.startBackground [self background]
  (self.logUtil:putF self.commonStrings.START self self.START_BACKGROUND_pProgressCanvas)
  (self:setBackground background)
  (set self.myFontProcessor_pProgressCanvas self.updateMyFontProcessor_pProgressCanvas)
  (self.gauge:setLabel self.backgroundLabel_pProgressCanvas)
  (self:setText self.TEXT_pProgressCanvas)
  (self:setValue 0)
  (set self.inGameProcessor (Processor.getInstance))
  (set self.paintable self.GAUGE_PAINTABLE))
(do
  (java_overload ProgressCanvas "startBackground" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn ProgressCanvas.endActual [self]
  (self.allbinaryMidlet:commandAction (. (GameCommandsFactory.getInstance) "SHOW_GAME_CANVAS") NullCanvas.NULL_CANVAS)
  (set self.inProgress false)
  (self:inGame)
  (values))
(java_overload ProgressCanvas "endActual" 0 nil "")
(fn ProgressCanvas.inGame [self]
  (self.progressEndListener:onEndEvent)
  (set self.inGameProcessor self.IN_GAME_PROCESSOR_pProgressCanvas))
(java_overload ProgressCanvas "inGame" 0 nil "")
(fn ProgressCanvas.end_ [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.END_METHOD_NAME)
  (self.gauge:setValue (self:getMaxValue))
  (self:endActual)
  (set self.paintable (NullPaintable.getInstance)))
(java_overload ProgressCanvas "end_" 0 nil "")
(fn ProgressCanvas.endFromInitialLazyLoadingComplete [self]
  (self.progressEndListener:onEndEvent)
  (self.gauge:setValue (self:getMaxValue))
  (set self.inGameProcessor self.IN_GAME_PROCESSOR_pProgressCanvas))
(java_overload ProgressCanvas "endFromInitialLazyLoadingComplete" 0 nil "")
(fn ProgressCanvas.isInGame [self]
  (if (rawequal self.inGameProcessor self.IN_GAME_PROCESSOR_pProgressCanvas)
    (do
      true)
    (do
      false)))
(java_overload ProgressCanvas "isInGame" 0 nil "")
(fn ProgressCanvas.endIfPaintedSinceStart [self] nil)
(java_overload ProgressCanvas "endIfPaintedSinceStart" 0 nil "")
(fn ProgressCanvas.addEarlyPortion [self value text index]
  (self:setText ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" text) "append" ((. (require "allbinary_java") "to_string") (: (SmallIntegerSingletonFactory.getInstance) "getAt" index)))))
  (self.gauge:setValue (+ (self.gauge:getValue) (/ (self:getMaxValue) (+ value 0.0))))
  (values))
(do
  (java_overload ProgressCanvas "addEarlyPortion" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "INT:,ClassOrInterfaceType:String,INT:"))
(fn ProgressCanvas.addPortion [self value text index]
  (self:setText ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" text) "append" ((. (require "allbinary_java") "to_string") (: (SmallIntegerSingletonFactory.getInstance) "getAt" index)))))
  (PreLogUtil.put self.text_pProgressCanvas self self.ADD_PORTION)
  (self.gauge:setValue (+ (self.gauge:getValue) (/ (self:getMaxValue) (+ value 0.0))))
  (values))
(do
  (java_overload ProgressCanvas "addPortion" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "INT:,ClassOrInterfaceType:String,INT:"))
(fn ProgressCanvas.addNormalPortion [self value text]
  (if (not (rawequal self.text_pProgressCanvas text))
    (do
      (PreLogUtil.put text self self.ADD_PORTION)))
  (self:setText text)
  (self.gauge:setValue (+ (self.gauge:getValue) (/ (self:getMaxValue) (+ value 0.0))))
  (values))
(do
  (java_overload ProgressCanvas "addNormalPortion" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string")))) "INT:,ClassOrInterfaceType:String"))
(fn ProgressCanvas.setValue [self value]
  (set self.value_pProgressCanvas (+ value 0.0))
  (self.gauge:setValue (+ value 0.0))
  (values))
(do
  (java_overload ProgressCanvas "setValue" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ProgressCanvas.paint [self graphics]
  (self.paintable:paint graphics)
  (values))
(do
  (java_overload ProgressCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn ProgressCanvas.paint2 [self graphics]
  (self.myFontProcessor_pProgressCanvas:process graphics)
  (graphics:setColor ((. (require "allbinary_java") "number_value") self.backgroundBasicColor_pProgressCanvas "intValue"))
  (graphics:fillRect 0 0 (self.displayInfo:getLastWidth) (self.displayInfo:getLastHeight))
  (self.gauge:paintXY graphics 0 0)
  (set self.hasPainted true))
(do
  (java_overload ProgressCanvas "paint2" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn ProgressCanvas.paintThreed [self graphics] nil)
(do
  (java_overload ProgressCanvas "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn ProgressCanvas.getValue [self]
  self.value_pProgressCanvas)
(java_overload ProgressCanvas "getValue" 0 nil "")
(fn ProgressCanvas.setText [self text]
  (set self.text_pProgressCanvas text))
(do
  (java_overload ProgressCanvas "setText" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn ProgressCanvas.getText [self]
  self.text_pProgressCanvas)
(java_overload ProgressCanvas "getText" 0 nil "")
(fn ProgressCanvas.setBackground [self background]
  (set self.background_pProgressCanvas background))
(do
  (java_overload ProgressCanvas "setBackground" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn ProgressCanvas.isBackground [self]
  self.background_pProgressCanvas)
(java_overload ProgressCanvas "isBackground" 0 nil "")
ProgressCanvas

