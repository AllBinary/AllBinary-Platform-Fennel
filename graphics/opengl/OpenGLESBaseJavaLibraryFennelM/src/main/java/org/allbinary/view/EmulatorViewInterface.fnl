;; Generated Code Do Not Modify
;; package org.allbinary.view
(var EmulatorViewInterface {})
(tset package.loaded "org.allbinary.view.EmulatorViewInterface" EmulatorViewInterface)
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
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
(var MIDlet (java_lazy "javax.microedition.midlet.MIDlet"))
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
(set EmulatorViewInterface.__index EmulatorViewInterface)
(set EmulatorViewInterface.className "EmulatorViewInterface")
(set EmulatorViewInterface.javaClassName "org.allbinary.view.EmulatorViewInterface")
(fn EmulatorViewInterface.setMidlet [self midlet]
  (error "abstract method setMidlet")
  (values))
(fn EmulatorViewInterface.onEmulatorInitComplete [self midletActivity]
  (error "abstract method onEmulatorInitComplete")
  (values))
(fn EmulatorViewInterface.onSetDisplayable [self displayable]
  (error "abstract method onSetDisplayable")
  (values))
EmulatorViewInterface

