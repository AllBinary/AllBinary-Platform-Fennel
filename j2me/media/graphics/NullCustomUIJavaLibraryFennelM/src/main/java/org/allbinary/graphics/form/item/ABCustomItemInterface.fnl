;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form.item
(var ABCustomItemInterface {})
(tset package.loaded "org.allbinary.graphics.form.item.ABCustomItemInterface" ABCustomItemInterface)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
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
(set ABCustomItemInterface.__index ABCustomItemInterface)
(set ABCustomItemInterface.className "ABCustomItemInterface")
(set ABCustomItemInterface.javaClassName "org.allbinary.graphics.form.item.ABCustomItemInterface")
(fn ABCustomItemInterface.getMinimumWidth [self]
  (error "abstract method getMinimumWidth")
  (values))
(fn ABCustomItemInterface.getMinimumHeight [self]
  (error "abstract method getMinimumHeight")
  (values))
(fn ABCustomItemInterface.getLabel [self]
  (error "abstract method getLabel")
  (values))
(fn ABCustomItemInterface.paintXY [self graphics x y]
  (error "abstract method paintXY")
  (values))
(fn ABCustomItemInterface.paintUnselected [self graphics x y]
  (error "abstract method paintUnselected")
  (values))
ABCustomItemInterface

