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
;; package org.allbinary.graphics.paint
(var InitUpdatePaintableInterface {})
(tset package.loaded "org.allbinary.graphics.paint.InitUpdatePaintableInterface" InitUpdatePaintableInterface)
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
(var InitInterface (require "org.allbinary.init.InitInterface"))
(var UpdateInterface (require "org.allbinary.init.UpdateInterface"))
(var PaintableInterface (require "org.allbinary.graphics.paint.PaintableInterface"))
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
(set InitUpdatePaintableInterface.__index InitUpdatePaintableInterface)
(set InitUpdatePaintableInterface.className "InitUpdatePaintableInterface")
(set InitUpdatePaintableInterface.javaClassName "org.allbinary.graphics.paint.InitUpdatePaintableInterface")
(setmetatable InitUpdatePaintableInterface {"__index" InitInterface})
(do
  (set InitUpdatePaintableInterface.java_interfaces (fn []
      [InitInterface UpdateInterface PaintableInterface])))
InitUpdatePaintableInterface

