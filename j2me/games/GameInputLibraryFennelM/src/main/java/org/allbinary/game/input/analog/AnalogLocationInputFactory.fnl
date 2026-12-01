;; Generated Code Do Not Modify
;; package org.allbinary.game.input.analog
(var AnalogLocationInputFactory {})
(tset package.loaded "org.allbinary.game.input.analog.AnalogLocationInputFactory" AnalogLocationInputFactory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AnalogLocationInput (java_lazy "org.allbinary.game.input.analog.AnalogLocationInput"))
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
(set AnalogLocationInputFactory.__index AnalogLocationInputFactory)
(set AnalogLocationInputFactory.className "AnalogLocationInputFactory")
(set AnalogLocationInputFactory.javaClassName "org.allbinary.game.input.analog.AnalogLocationInputFactory")
(fn AnalogLocationInputFactory._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn AnalogLocationInputFactory.getInstance []
  AnalogLocationInputFactory.instance_f)
(fn AnalogLocationInputFactory._jinit [self]
  (AnalogLocationInputFactory._init_fields self)
  self)
(fn AnalogLocationInputFactory.new [...]
  (var self (setmetatable {} AnalogLocationInputFactory))
  (AnalogLocationInputFactory._jinit self ...)
  self)
(fn AnalogLocationInputFactory.addPlayer [self playerInputId]
  (var analogLocationInput AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT)
  (if (< playerInputId (: (. self "list") "size"))
    (do
      (set analogLocationInput (: (. self "list") "get" playerInputId))))
  (if (rawequal analogLocationInput AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT)
    (do
      (set analogLocationInput (AnalogLocationInput.new playerInputId))
      (: (. self "list") "add" analogLocationInput))))
(fn AnalogLocationInputFactory.getInstanceForPlayer [self playerInputId]
  (: (. self "list") "get" playerInputId))
(fn AnalogLocationInputFactory.getList [self]
  (. self "list"))
(set AnalogLocationInputFactory.instance_f (AnalogLocationInputFactory.new))
AnalogLocationInputFactory

