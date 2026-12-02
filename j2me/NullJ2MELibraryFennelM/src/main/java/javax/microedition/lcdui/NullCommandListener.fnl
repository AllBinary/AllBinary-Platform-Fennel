;; Generated Code Do Not Modify
;; package javax.microedition.lcdui
(var NullCommandListener {})
(tset package.loaded "javax.microedition.lcdui.NullCommandListener" NullCommandListener)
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
(var CommandListener (require "javax.microedition.lcdui.CommandListener"))
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var Displayable (java_lazy "javax.microedition.lcdui.Displayable"))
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
(set NullCommandListener.__index NullCommandListener)
(set NullCommandListener.className "NullCommandListener")
(set NullCommandListener.javaClassName "javax.microedition.lcdui.NullCommandListener")
(set NullCommandListener.java_implements " CommandListener ")
(do
  (set NullCommandListener.java_interfaces (fn []
      [CommandListener])))
(fn NullCommandListener._jinit [self]
  self)
(fn NullCommandListener.new []
  (NullCommandListener._jinit (setmetatable {} NullCommandListener)))
(fn NullCommandListener.commandAction [self c d] nil)
(set NullCommandListener.NULL_COMMAND_LISTENER (NullCommandListener.new))
NullCommandListener

