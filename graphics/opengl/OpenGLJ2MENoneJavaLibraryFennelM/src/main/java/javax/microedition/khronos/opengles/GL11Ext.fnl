;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles
(var GL11Ext {})
(tset package.loaded "javax.microedition.khronos.opengles.GL11Ext" GL11Ext)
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
(var GL (require "javax.microedition.khronos.opengles.GL"))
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
(set GL11Ext.__index GL11Ext)
(set GL11Ext.className "GL11Ext")
(set GL11Ext.javaClassName "javax.microedition.khronos.opengles.GL11Ext")
(setmetatable GL11Ext {"__index" GL})
(do
  (set GL11Ext.java_interfaces (fn []
      [GL])))
GL11Ext

