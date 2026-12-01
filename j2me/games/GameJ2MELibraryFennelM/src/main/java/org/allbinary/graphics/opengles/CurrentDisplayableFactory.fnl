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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CurrentDisplayableFactory {})
(tset package.loaded "org.allbinary.graphics.opengles.CurrentDisplayableFactory" CurrentDisplayableFactory)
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
(fn java_instanceof [object class]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_6) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_6 true) (set jf_val_6 true)))
    (when (not jf_ret_6)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_6 jf_val_6
    (do
    false)))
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
(set CurrentDisplayableFactory.__index CurrentDisplayableFactory)
(set CurrentDisplayableFactory.className "CurrentDisplayableFactory")
(set CurrentDisplayableFactory.javaClassName "org.allbinary.graphics.opengles.CurrentDisplayableFactory")
(fn CurrentDisplayableFactory._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.canvasStrings (CanvasStrings.getInstance))
  (set self.stringUtil (StringUtil.getInstance))
  (set self.SET_DISPLAYABLE "setDisplayable")
  (set self.SET_RUNNABLE "setRunnable")
  (set self.CLEAR_RUNNABLE "clearRunnable")
  (set self.SET_USED_RUNNABLE "setUsedRunnable")
  (set self.RUNNABLE "Runnable: ")
  (set self.RUNNABLE_WAS_ALREADY_IN_USE "Runnable was already in use: ")
  (set self.DEFAULT_CHILD_NAME_LIST (BasicArrayListD.new))
  (set self.displayable (NullDisplayable.getInstance))
  (set self.openGlReadydisplayable (NullDisplayable.getInstance))
  (set self.runnable (NullWaitGameRunnable.getInstance))
  (set self.usedRunnable (NullWaitGameRunnable.getInstance)))
(fn CurrentDisplayableFactory.getInstance []
  CurrentDisplayableFactory.instance_f)
(fn CurrentDisplayableFactory._jinit [self]
  (CurrentDisplayableFactory._init_fields self)
  (self.DEFAULT_CHILD_NAME_LIST:add self.canvasStrings.ABOUT)
  (self.DEFAULT_CHILD_NAME_LIST:add self.canvasStrings.OPTIONS)
  (self.DEFAULT_CHILD_NAME_LIST:add GameInputMappingCanvas.NAME)
  (self.DEFAULT_CHILD_NAME_LIST:add GameInputMappingInstructionsCanvas.NAME)
  (self.DEFAULT_CHILD_NAME_LIST:add HighScoresCanvas.NAME)
  self)
(fn CurrentDisplayableFactory.new [...]
  (var self (setmetatable {} CurrentDisplayableFactory))
  (CurrentDisplayableFactory._jinit self ...)
  self)
(fn CurrentDisplayableFactory.setMyCanvas [self displayable]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
  (if (java_instanceof self.displayable MyCanvas)
    (do
      (if (displayable:hasChild self.displayable)
        (do
          (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" "Child Displayable is already set for: ") "append" (self.stringUtil:toString displayable))) self self.SET_DISPLAYABLE)
          (set jf_ret_14 true)))))
  (if jf_ret_14 jf_val_14
    (do
    (self:setDisplayable displayable)
    (values))))
(fn CurrentDisplayableFactory.setDisplayable [self displayable]
  (set self.displayable displayable)
  (self:setOpenGlReadydisplayable displayable)
  (values))
(fn CurrentDisplayableFactory.setOpenGlReadydisplayable [self openGlReadydisplayable]
  (set self.openGlReadydisplayable openGlReadydisplayable)
  (self:update)
  (values))
(fn CurrentDisplayableFactory.getOpenGlReadydisplayable [self]
  self.openGlReadydisplayable)
(fn CurrentDisplayableFactory.setRunnable [self runnable]
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.RUNNABLE) "append" (self.stringUtil:toString runnable))) self self.SET_RUNNABLE)
  (set self.runnable runnable)
  (if (not (rawequal self.usedRunnable self.runnable))
    (do
      (self:update))
    (do
      (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.RUNNABLE_WAS_ALREADY_IN_USE) "append" (self.stringUtil:toString runnable))) self self.SET_RUNNABLE))))
(fn CurrentDisplayableFactory.clearRunnable [self]
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.RUNNABLE) "append" (self.stringUtil:toString (NullRunnable.getInstance)))) self self.CLEAR_RUNNABLE)
  (self:setUsedRunnable (NullWaitGameRunnable.getInstance))
  (values))
(fn CurrentDisplayableFactory.update [self]
  (do
    (var commonSeps (CommonSeps.getInstance))
    (var features (Features.getInstance))
    (var stringMaker (StringMaker.new))
    (stringMaker:append (self.stringUtil:toString self.openGlReadydisplayable))
    (if (and SWTUtil.isSWT (not (pick-values 1 (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))))
      (do
        (PreLogUtil.put (tostring (: (: (: (: (stringMaker:append commonSeps.SPACE) "append" SWTUtil.SWT) "append" commonSeps.SPACE) "append" self.RUNNABLE) "append" (self.stringUtil:toString (NullRunnable.getInstance)))) self self.commonStrings.UPDATE)
        (self:setUsedRunnable (NullWaitGameRunnable.getInstance))) (J2MEUtil.isHTML)
      (do
        (PreLogUtil.put (tostring (: (: (: (: (stringMaker:append commonSeps.SPACE) "append" (. (GraphicsStrings.getInstance) "HTML")) "append" commonSeps.SPACE) "append" self.RUNNABLE) "append" (self.stringUtil:toString self.runnable))) self self.commonStrings.UPDATE)
        (self:setUsedRunnable self.runnable)) (or (or (java_instanceof self.openGlReadydisplayable DemoCanvas) (java_instanceof self.openGlReadydisplayable AllBinaryGameCanvas)) (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL")))
      (do
        (PreLogUtil.put (tostring (: (: (: (: (stringMaker:append commonSeps.SPACE) "append" (tostring (. (OpenGLFeatureFactory.getInstance) "OPENGL"))) "append" commonSeps.SPACE) "append" self.RUNNABLE) "append" (self.stringUtil:toString self.runnable))) self self.commonStrings.UPDATE)
        (self:setUsedRunnable self.runnable))
      (do
        (PreLogUtil.put (tostring (: (stringMaker:append self.RUNNABLE) "append" (self.stringUtil:toString (NullRunnable.getInstance)))) self self.commonStrings.UPDATE)
        (self:setUsedRunnable (NullWaitGameRunnable.getInstance))))))
(fn CurrentDisplayableFactory.getDisplayable [self]
  self.displayable)
(fn CurrentDisplayableFactory.getUsedRunnable [self]
  self.usedRunnable)
(fn CurrentDisplayableFactory.setUsedRunnable [self usedRunnable]
  (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.RUNNABLE) "append" (self.stringUtil:toString self.runnable)) "append" (. (CommonSeps.getInstance) "COLON_SEP")) "append" (self.stringUtil:toString usedRunnable))) self self.SET_USED_RUNNABLE)
  (set self.usedRunnable usedRunnable))
(set CurrentDisplayableFactory.instance_f (CurrentDisplayableFactory.new))
CurrentDisplayableFactory

