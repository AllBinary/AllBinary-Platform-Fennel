;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.drop
(var PlacedLayerFactory {})
(tset package.loaded "org.allbinary.game.layer.drop.PlacedLayerFactory" PlacedLayerFactory)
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
(var AllBinaryLayerFactoryInterface (java_lazy "org.allbinary.layer.AllBinaryLayerFactoryInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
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
(set PlacedLayerFactory.__index PlacedLayerFactory)
(set PlacedLayerFactory.className "PlacedLayerFactory")
(set PlacedLayerFactory.javaClassName "org.allbinary.game.layer.drop.PlacedLayerFactory")
(fn PlacedLayerFactory._init_fields [self]
  (tset self "list" (BasicArrayListD.new))
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance)))
(fn PlacedLayerFactory._jinit [self]
  (PlacedLayerFactory._init_fields self)
  self)
(fn PlacedLayerFactory.new [...]
  (var self (setmetatable {} PlacedLayerFactory))
  (PlacedLayerFactory._jinit self ...)
  self)
(fn PlacedLayerFactory.clear [self]
  (: (. self "list") "clear")
  (values))
(fn PlacedLayerFactory.getInstance []
  PlacedLayerFactory.instance_f)
(fn PlacedLayerFactory.getSize [self]
  (: (. self "list") "size"))
(fn PlacedLayerFactory.getRandomInstance [self]
  (self.basicArrayListUtil:getRandom (. self "list")))
(fn PlacedLayerFactory.add [self layerInterfaceFactoryInterface]
  (: (. self "list") "add" layerInterfaceFactoryInterface)
  (values))
(set PlacedLayerFactory.instance_f (PlacedLayerFactory.new))
PlacedLayerFactory

