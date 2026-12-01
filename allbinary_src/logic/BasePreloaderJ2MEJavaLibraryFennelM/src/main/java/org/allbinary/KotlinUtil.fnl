;; Generated Code Do Not Modify
;; package org.allbinary
(var KotlinUtil {})
(tset package.loaded "org.allbinary.KotlinUtil" KotlinUtil)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set KotlinUtil.__index KotlinUtil)
(set KotlinUtil.className "KotlinUtil")
(set KotlinUtil.javaClassName "org.allbinary.KotlinUtil")
(fn KotlinUtil._jinit [self]
  self)
(fn KotlinUtil.new []
  (KotlinUtil._jinit (setmetatable {} KotlinUtil)))
(fn KotlinUtil.isKotlin []
  false)
(fn KotlinUtil.getShortName []
  (. (StringUtil.getInstance) "EMPTY_STRING"))
KotlinUtil

