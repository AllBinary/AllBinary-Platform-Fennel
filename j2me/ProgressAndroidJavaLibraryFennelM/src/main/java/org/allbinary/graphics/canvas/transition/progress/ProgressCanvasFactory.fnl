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
(var ProgressCanvasFactory {})
(tset package.loaded "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory" ProgressCanvasFactory)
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
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AndroidBasicTitleProgressBar (java_lazy "org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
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
(set ProgressCanvasFactory.__index ProgressCanvasFactory)
(set ProgressCanvasFactory.className "ProgressCanvasFactory")
(set ProgressCanvasFactory.javaClassName "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory")
(fn ProgressCanvasFactory._jinit [self]
  self)
(fn ProgressCanvasFactory.new []
  (ProgressCanvasFactory._jinit (setmetatable {} ProgressCanvasFactory)))
(fn ProgressCanvasFactory.getInstance []
  (if (rawequal ProgressCanvasFactory.PROGRESS_FORM_SCREEN (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set ProgressCanvasFactory.PROGRESS_FORM_SCREEN (AndroidBasicTitleProgressBar.new (. (StringUtil.getInstance) "EMPTY_STRING") (. (BasicColorFactory.getInstance) "BLACK") (. (BasicColorFactory.getInstance) "WHITE")))))
  ProgressCanvasFactory.PROGRESS_FORM_SCREEN)
(fn ProgressCanvasFactory.getLazyInstance []
  (NullPaintable.getInstance))
(set ProgressCanvasFactory.PROGRESS_FORM_SCREEN (. (NullUtil.getInstance) "NULL_OBJECT"))
ProgressCanvasFactory

