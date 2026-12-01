;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item
(var ABStringComponent {})
(tset package.loaded "org.allbinary.graphics.form.item.ABStringComponent" ABStringComponent)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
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
(set ABStringComponent.__index ABStringComponent)
(set ABStringComponent.className "ABStringComponent")
(set ABStringComponent.javaClassName "org.allbinary.graphics.form.item.ABStringComponent")
(fn ABStringComponent.getBackgroundBasicColor [self]
  (. (BasicColorFactory.getInstance) "WHITE"))
(fn ABStringComponent._jinit [self backgroundBasicColor foregroundBasicColor]
  self)
(fn ABStringComponent.new [...]
  (var self (setmetatable {} ABStringComponent))
  (ABStringComponent._jinit self ...)
  self)
(fn ABStringComponent.getForegroundBasicColor [self]
  (. (BasicColorFactory.getInstance) "WHITE"))
(fn ABStringComponent.setForegroundBasicColor [self foregroundBasicColor] nil)
(set ABStringComponent.NULL_STRING_COMPONENT (ABStringComponent.new (. (BasicColorFactory.getInstance) "BLACK") (. (BasicColorFactory.getInstance) "WHITE")))
ABStringComponent

