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
(var DemoCanvasProgressUtil {})
(tset package.loaded "org.allbinary.game.displayable.canvas.DemoCanvasProgressUtil" DemoCanvasProgressUtil)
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
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var PaintableComposite (java_lazy "org.allbinary.graphics.paint.PaintableComposite"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var DemoCanvas (java_lazy "org.allbinary.game.displayable.canvas.DemoCanvas"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set DemoCanvasProgressUtil.__index DemoCanvasProgressUtil)
(set DemoCanvasProgressUtil.className "DemoCanvasProgressUtil")
(set DemoCanvasProgressUtil.javaClassName "org.allbinary.game.displayable.canvas.DemoCanvasProgressUtil")
(fn DemoCanvasProgressUtil._jinit [self]
  self)
(fn DemoCanvasProgressUtil.new []
  (DemoCanvasProgressUtil._jinit (setmetatable {} DemoCanvasProgressUtil)))
(fn DemoCanvasProgressUtil.showProgress [demoCanvas]
  (DemoCanvasProgressUtil.showProgressOptionallyInTheBackground demoCanvas false)
  (values))
(fn DemoCanvasProgressUtil.showProgressOptionallyInTheBackground [demoCanvas background]
  (var progressCanvas (ProgressCanvasFactory.getInstance))
  (progressCanvas:startBackground background)
  (var paintableArray (java_new_array nil 2))
  (tset paintableArray 1 progressCanvas)
  (tset paintableArray 2 (demoCanvas:getDefaultPaintableInterface))
  (demoCanvas:setDefaultPaintableInterface (PaintableComposite.new paintableArray))
  (demoCanvas:setPaintableInterface (demoCanvas:getDefaultPaintableInterface))
  (values))
DemoCanvasProgressUtil

