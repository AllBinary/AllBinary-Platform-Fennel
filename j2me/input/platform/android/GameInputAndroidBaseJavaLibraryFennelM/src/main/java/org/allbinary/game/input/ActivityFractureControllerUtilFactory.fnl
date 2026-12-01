;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var ActivityFractureControllerUtilFactory {})
(tset package.loaded "org.allbinary.game.input.ActivityFractureControllerUtilFactory" ActivityFractureControllerUtilFactory)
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
(var AndroidInfoFactory (java_lazy "org.allbinary.android.AndroidInfoFactory"))
(var AndroidAPI12KeyFactory (java_lazy "org.allbinary.game.input.AndroidAPI12KeyFactory"))
(var AndroidAPI1KeyFactory (java_lazy "org.allbinary.game.input.AndroidAPI1KeyFactory"))
(var AndroidAPI9KeyFactory (java_lazy "org.allbinary.game.input.AndroidAPI9KeyFactory"))
(var AndroidKeyFactory (java_lazy "org.allbinary.game.input.AndroidKeyFactory"))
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
(set ActivityFractureControllerUtilFactory.__index ActivityFractureControllerUtilFactory)
(set ActivityFractureControllerUtilFactory.className "ActivityFractureControllerUtilFactory")
(set ActivityFractureControllerUtilFactory.javaClassName "org.allbinary.game.input.ActivityFractureControllerUtilFactory")
(fn ActivityFractureControllerUtilFactory._jinit [self]
  self)
(fn ActivityFractureControllerUtilFactory.new []
  (ActivityFractureControllerUtilFactory._jinit (setmetatable {} ActivityFractureControllerUtilFactory)))
(fn ActivityFractureControllerUtilFactory.getInstance []
  (var SDK_VERSION (: (AndroidInfoFactory.getInstance) "getVersion"))
  (if (<= SDK_VERSION 8)
    (do
      (AndroidAPI1KeyFactory.getInstance)) (<= SDK_VERSION 11)
    (do
      (AndroidAPI9KeyFactory.getInstance))
    (do
      (AndroidAPI12KeyFactory.getAPI12Instance))))
ActivityFractureControllerUtilFactory

