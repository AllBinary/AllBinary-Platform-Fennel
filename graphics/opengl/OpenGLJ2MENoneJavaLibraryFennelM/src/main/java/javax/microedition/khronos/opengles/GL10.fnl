;; Generated Code Do Not Modify
;; package javax.microedition.khronos.opengles
(var GL10 {})
(tset package.loaded "javax.microedition.khronos.opengles.GL10" GL10)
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
(set GL10.__index GL10)
(set GL10.className "GL10")
(set GL10.javaClassName "javax.microedition.khronos.opengles.GL10")
(setmetatable GL10 {"__index" GL})
(do
  (set GL10.java_interfaces (fn []
      [GL])))
GL10

