;; Generated Code Do Not Modify
;; package org.allbinary.view
(var AllBinaryMidletViewInterface {})
(tset package.loaded "org.allbinary.view.AllBinaryMidletViewInterface" AllBinaryMidletViewInterface)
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
(var GameInitializedListenerInterface (require "org.allbinary.game.configuration.event.GameInitializedListenerInterface"))
(var DemoGameMidletEventListener (require "org.allbinary.game.midlet.DemoGameMidletEventListener"))
(var MidletCompositeInterface (require "org.allbinary.midlet.MidletCompositeInterface"))
(var EmulatorViewInterface (require "org.allbinary.view.EmulatorViewInterface"))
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
(set AllBinaryMidletViewInterface.__index AllBinaryMidletViewInterface)
(set AllBinaryMidletViewInterface.className "AllBinaryMidletViewInterface")
(set AllBinaryMidletViewInterface.javaClassName "org.allbinary.view.AllBinaryMidletViewInterface")
(setmetatable AllBinaryMidletViewInterface {"__index" MidletCompositeInterface})
(do
  (set AllBinaryMidletViewInterface.java_interfaces (fn []
      [MidletCompositeInterface EmulatorViewInterface DemoGameMidletEventListener GameInitializedListenerInterface])))
(fn AllBinaryMidletViewInterface.onResume [self]
  (error "abstract method onResume")
  (values))
(fn AllBinaryMidletViewInterface.onPause [self]
  (error "abstract method onPause")
  (values))
(fn AllBinaryMidletViewInterface.onDestroy [self]
  (error "abstract method onDestroy")
  (values))
AllBinaryMidletViewInterface

