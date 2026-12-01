;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form
(var CustomDisplayable {})
(tset package.loaded "org.allbinary.graphics.form.CustomDisplayable" CustomDisplayable)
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
(set CustomDisplayable.__index CustomDisplayable)
(set CustomDisplayable.className "CustomDisplayable")
(set CustomDisplayable.javaClassName "org.allbinary.graphics.form.CustomDisplayable")
(fn CustomDisplayable._jinit [self]
  self)
(fn CustomDisplayable.new []
  (CustomDisplayable._jinit (setmetatable {} CustomDisplayable)))
(fn CustomDisplayable.setTitle [self title] nil)
CustomDisplayable

