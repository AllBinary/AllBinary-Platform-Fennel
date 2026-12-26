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
;; package org.allbinary.graphics.opengles
(var CurrentDisplayableFactory {})
(tset package.loaded "org.allbinary.graphics.opengles.CurrentDisplayableFactory" CurrentDisplayableFactory)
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
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var DemoCanvas (java_lazy "org.allbinary.game.displayable.canvas.DemoCanvas"))
(var GameInputMappingCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameInputMappingCanvas"))
(var GameInputMappingInstructionsCanvas (java_lazy "org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas"))
(var GameRunnable (java_lazy "org.allbinary.game.displayable.canvas.GameRunnable"))
(var NullDisplayable (java_lazy "org.allbinary.game.displayable.canvas.NullDisplayable"))
(var NullWaitGameRunnable (java_lazy "org.allbinary.game.displayable.canvas.NullWaitGameRunnable"))
(var SWTUtil (java_lazy "org.allbinary.game.layer.SWTUtil"))
(var HighScoresCanvas (java_lazy "org.allbinary.game.score.displayable.HighScoresCanvas"))
(var GraphicsStrings (java_lazy "org.allbinary.graphics.GraphicsStrings"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var NullRunnable (java_lazy "org.allbinary.thread.NullRunnable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_8) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_8 true) (set jf_val_8 true))))))
      (when (not jf_ret_8)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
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
(set CurrentDisplayableFactory.__index CurrentDisplayableFactory)
(set CurrentDisplayableFactory.className "CurrentDisplayableFactory")
(set CurrentDisplayableFactory.javaClassName "org.allbinary.graphics.opengles.CurrentDisplayableFactory")
(fn CurrentDisplayableFactory._init_fields [self]
  (set self.commonStrings_pCurrentDisplayableFactory (CommonStrings.getInstance))
  (set self.canvasStrings_pCurrentDisplayableFactory (CanvasStrings.getInstance))
  (set self.stringUtil_pCurrentDisplayableFactory (StringUtil.getInstance))
  (set self.SET_DISPLAYABLE_pCurrentDisplayableFactory "setDisplayable")
  (set self.SET_RUNNABLE_pCurrentDisplayableFactory "setRunnable")
  (set self.CLEAR_RUNNABLE_pCurrentDisplayableFactory "clearRunnable")
  (set self.SET_USED_RUNNABLE_pCurrentDisplayableFactory "setUsedRunnable")
  (set self.RUNNABLE_pCurrentDisplayableFactory "Runnable: ")
  (set self.RUNNABLE_WAS_ALREADY_IN_USE_pCurrentDisplayableFactory "Runnable was already in use: ")
  (set self.DEFAULT_CHILD_NAME_LIST (BasicArrayListD.new))
  (set self.displayable_pCurrentDisplayableFactory (NullDisplayable.getInstance))
  (set self.openGlReadydisplayable_pCurrentDisplayableFactory (NullDisplayable.getInstance))
  (set self.runnable_pCurrentDisplayableFactory (NullWaitGameRunnable.getInstance))
  (set self.usedRunnable_pCurrentDisplayableFactory (NullWaitGameRunnable.getInstance)))
(fn CurrentDisplayableFactory.getInstance []
  CurrentDisplayableFactory.instance_f)
(fn CurrentDisplayableFactory._jinit [self]
  (CurrentDisplayableFactory._init_fields self)
  (self.DEFAULT_CHILD_NAME_LIST:add self.canvasStrings_pCurrentDisplayableFactory.ABOUT)
  (self.DEFAULT_CHILD_NAME_LIST:add self.canvasStrings_pCurrentDisplayableFactory.OPTIONS)
  (self.DEFAULT_CHILD_NAME_LIST:add GameInputMappingCanvas.NAME)
  (self.DEFAULT_CHILD_NAME_LIST:add GameInputMappingInstructionsCanvas.NAME)
  (self.DEFAULT_CHILD_NAME_LIST:add HighScoresCanvas.NAME)
  self)
(fn CurrentDisplayableFactory.new [...]
  (var self (setmetatable {} CurrentDisplayableFactory))
  (CurrentDisplayableFactory._jinit self ...)
  self)
(fn CurrentDisplayableFactory.setMyCanvas [self displayable]
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (if (java_instanceof self.displayable_pCurrentDisplayableFactory MyCanvas)
    (do
      (if (displayable:hasChild self.displayable_pCurrentDisplayableFactory)
        (do
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Child Displayable is already set for: ") "append" (self.stringUtil_pCurrentDisplayableFactory:toString displayable))) self self.SET_DISPLAYABLE_pCurrentDisplayableFactory)
          (set jf_ret_24 true)))))
  (if jf_ret_24 jf_val_24
    (do
    (self:setDisplayable displayable)
    (values))))
(fn CurrentDisplayableFactory.setDisplayable [self displayable]
  (set self.displayable_pCurrentDisplayableFactory displayable)
  (self:setOpenGlReadydisplayable displayable)
  (values))
(fn CurrentDisplayableFactory.setOpenGlReadydisplayable [self openGlReadydisplayable]
  (set self.openGlReadydisplayable_pCurrentDisplayableFactory openGlReadydisplayable)
  (self:update)
  (values))
(fn CurrentDisplayableFactory.getOpenGlReadydisplayable [self]
  self.openGlReadydisplayable_pCurrentDisplayableFactory)
(fn CurrentDisplayableFactory.setRunnable [self runnable]
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.RUNNABLE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString runnable))) self self.SET_RUNNABLE_pCurrentDisplayableFactory)
  (set self.runnable_pCurrentDisplayableFactory runnable)
  (if (not (rawequal self.usedRunnable_pCurrentDisplayableFactory self.runnable_pCurrentDisplayableFactory))
    (do
      (self:update))
    (do
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.RUNNABLE_WAS_ALREADY_IN_USE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString runnable))) self self.SET_RUNNABLE_pCurrentDisplayableFactory))))
(fn CurrentDisplayableFactory.clearRunnable [self]
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.RUNNABLE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString (NullRunnable.getInstance)))) self self.CLEAR_RUNNABLE_pCurrentDisplayableFactory)
  (self:setUsedRunnable (NullWaitGameRunnable.getInstance))
  (values))
(fn CurrentDisplayableFactory.update [self]
  (do
    (if (= self nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var commonSeps (CommonSeps.getInstance))
    (var features (Features.getInstance))
    (var stringMaker (StringMaker.new))
    (stringMaker:append (self.stringUtil_pCurrentDisplayableFactory:toString self.openGlReadydisplayable_pCurrentDisplayableFactory))
    (if (and SWTUtil.isSWT (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
      (do
        (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (stringMaker:append commonSeps.SPACE) "append" SWTUtil.SWT) "append" commonSeps.SPACE) "append" self.RUNNABLE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString (NullRunnable.getInstance)))) self self.commonStrings_pCurrentDisplayableFactory.UPDATE)
        (self:setUsedRunnable (NullWaitGameRunnable.getInstance))) (J2MEUtil.isHTML)
      (do
        (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (stringMaker:append commonSeps.SPACE) "append" (. (GraphicsStrings.getInstance) "HTML")) "append" commonSeps.SPACE) "append" self.RUNNABLE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString self.runnable_pCurrentDisplayableFactory))) self self.commonStrings_pCurrentDisplayableFactory.UPDATE)
        (self:setUsedRunnable self.runnable_pCurrentDisplayableFactory)) (or (or (java_instanceof self.openGlReadydisplayable_pCurrentDisplayableFactory DemoCanvas) (java_instanceof self.openGlReadydisplayable_pCurrentDisplayableFactory AllBinaryGameCanvas)) (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))
      (do
        (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (stringMaker:append commonSeps.SPACE) "append" ((. (require "allbinary_java") "to_string") (. (OpenGLFeatureFactory.getInstance) "OPENGL"))) "append" commonSeps.SPACE) "append" self.RUNNABLE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString self.runnable_pCurrentDisplayableFactory))) self self.commonStrings_pCurrentDisplayableFactory.UPDATE)
        (self:setUsedRunnable self.runnable_pCurrentDisplayableFactory))
      (do
        (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (stringMaker:append self.RUNNABLE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString (NullRunnable.getInstance)))) self self.commonStrings_pCurrentDisplayableFactory.UPDATE)
        (self:setUsedRunnable (NullWaitGameRunnable.getInstance))))))
(fn CurrentDisplayableFactory.getDisplayable [self]
  self.displayable_pCurrentDisplayableFactory)
(fn CurrentDisplayableFactory.getUsedRunnable [self]
  self.usedRunnable_pCurrentDisplayableFactory)
(fn CurrentDisplayableFactory.setUsedRunnable [self usedRunnable]
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" self.RUNNABLE_pCurrentDisplayableFactory) "append" (self.stringUtil_pCurrentDisplayableFactory:toString self.runnable_pCurrentDisplayableFactory)) "append" (. (CommonSeps.getInstance) "COLON_SEP")) "append" (self.stringUtil_pCurrentDisplayableFactory:toString usedRunnable))) self self.SET_USED_RUNNABLE_pCurrentDisplayableFactory)
  (set self.usedRunnable_pCurrentDisplayableFactory usedRunnable))
(set CurrentDisplayableFactory.instance_f (CurrentDisplayableFactory.new))
CurrentDisplayableFactory

