;; Generated Code Do Not Modify
;; package org.allbinary.input.automation.actions.script
(var JTreeInterface {})
(tset package.loaded "org.allbinary.input.automation.actions.script.JTreeInterface" JTreeInterface)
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
(var JTree (java_lazy "javax.swing.JTree"))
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
(set JTreeInterface.__index JTreeInterface)
(set JTreeInterface.className "JTreeInterface")
(set JTreeInterface.javaClassName "org.allbinary.input.automation.actions.script.JTreeInterface")
(fn JTreeInterface.updateJTree [self]
  (error "abstract method updateJTree")
  (values))
(fn JTreeInterface.getActionScriptJTree [self]
  (error "abstract method getActionScriptJTree")
  (values))
JTreeInterface

