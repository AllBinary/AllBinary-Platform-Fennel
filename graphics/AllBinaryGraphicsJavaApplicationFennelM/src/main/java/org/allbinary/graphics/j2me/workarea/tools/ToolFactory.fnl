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
;; package org.allbinary.graphics.j2me.workarea.tools
(var ToolFactory {})
(tset package.loaded "org.allbinary.graphics.j2me.workarea.tools.ToolFactory" ToolFactory)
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
(var StatusFactory (java_lazy "org.allbinary.graphics.j2me.StatusFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GraphicItemFactory (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory"))
(var GraphicsItemInterfaceFactoryInterface (java_lazy "org.allbinary.graphics.j2me.workarea.tools.GraphicsItemInterfaceFactoryInterface"))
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
(set ToolFactory.__index ToolFactory)
(set ToolFactory.className "ToolFactory")
(set ToolFactory.javaClassName "org.allbinary.graphics.j2me.workarea.tools.ToolFactory")
(fn ToolFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.selectedTool nil)
  (set self.tool nil)
  (set self.SELECTED_LABEL "Selected: "))
(fn ToolFactory._jinit [self]
  (ToolFactory._init_fields self)
  self)
(fn ToolFactory.new []
  (ToolFactory._jinit (setmetatable {} ToolFactory)))
(fn ToolFactory.getInstance []
  ToolFactory.instance_f)
(fn ToolFactory.setSelectedTool [self tool]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (StatusFactory.getInstance) "setStatus" (.. ((. (require "allbinary_java") "to_string") self.SELECTED_LABEL) ((. (require "allbinary_java") "to_string") tool)))
      (set self.tool tool))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "setSelectionTool" e))))
(fn ToolFactory.getSelectedToolFactory [self]
  (: (StatusFactory.getInstance) "setStatus" (.. ((. (require "allbinary_java") "to_string") "Tool In Use: ") ((. (require "allbinary_java") "to_string") self.tool)))
  (if (not (rawequal self.tool nil))
    (do
      (set self.selectedTool (: (GraphicItemFactory.getInstance) "getInstance" self.tool))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "New Tool: ") ((. (require "allbinary_java") "to_string") self.selectedTool)) self "getSelectedToolFactory")
      self.selectedTool)
    (do
      nil)))
(set ToolFactory.instance_f (ToolFactory.new))
ToolFactory

