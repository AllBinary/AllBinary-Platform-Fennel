;; Generated Code Do Not Modify
;; package org.allbinary
(var AndroidResources {})
(tset package.loaded "org.allbinary.AndroidResources" AndroidResources)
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
(var R (java_lazy "org.allbinary.game.testgamedemo.R"))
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
(set AndroidResources.__index AndroidResources)
(set AndroidResources.className "AndroidResources")
(set AndroidResources.javaClassName "org.allbinary.AndroidResources")
(fn AndroidResources._init_fields [self]
  (set self.drawable (R.drawable.new))
  (set self.id (R.id.new))
  (set self.layout_f (R.layout.new))
  (set self.raw (R.raw.new))
  (set self.string_ (R.string.new)))
(fn AndroidResources._jinit [self]
  (AndroidResources._init_fields self)
  self)
(fn AndroidResources.new []
  (AndroidResources._jinit (setmetatable {} AndroidResources)))
(fn AndroidResources.getInstance []
  AndroidResources.instance_f)
(set AndroidResources.instance_f (AndroidResources.new))
AndroidResources

