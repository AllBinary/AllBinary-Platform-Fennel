;; Generated Code Do Not Modify
;; package org.allbinary.graphics.form
(var ScreenInfo {})
(tset package.loaded "org.allbinary.graphics.form.ScreenInfo" ScreenInfo)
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
(set ScreenInfo.__index ScreenInfo)
(set ScreenInfo.className "ScreenInfo")
(set ScreenInfo.javaClassName "org.allbinary.graphics.form.ScreenInfo")
(fn ScreenInfo._init_fields [self]
  (set self.SMALL_WIDTH 320)
  (set self.SMALL_HEIGHT 240)
  (set self.MEDIUM_WIDTH 800)
  (set self.MEDIUM_HEIGHT 600))
(fn ScreenInfo._jinit [self]
  (ScreenInfo._init_fields self)
  self)
(fn ScreenInfo.new []
  (ScreenInfo._jinit (setmetatable {} ScreenInfo)))
(fn ScreenInfo.getInstance []
  ScreenInfo.instance_f)
(set ScreenInfo.instance_f (ScreenInfo.new))
ScreenInfo

