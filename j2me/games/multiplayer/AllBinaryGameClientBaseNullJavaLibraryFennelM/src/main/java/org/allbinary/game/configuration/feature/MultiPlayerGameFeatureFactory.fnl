;; Generated Code Do Not Modify
;; package org.allbinary.game.configuration.feature
(var MultiPlayerGameFeatureFactory {})
(tset package.loaded "org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory" MultiPlayerGameFeatureFactory)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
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
(set MultiPlayerGameFeatureFactory.__index MultiPlayerGameFeatureFactory)
(set MultiPlayerGameFeatureFactory.className "MultiPlayerGameFeatureFactory")
(set MultiPlayerGameFeatureFactory.javaClassName "org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory")
(fn MultiPlayerGameFeatureFactory.getInstance []
  MultiPlayerGameFeatureFactory.instance_f)
(fn MultiPlayerGameFeatureFactory._jinit [self]
  self)
(fn MultiPlayerGameFeatureFactory.new [...]
  (var self (setmetatable {} MultiPlayerGameFeatureFactory))
  (MultiPlayerGameFeatureFactory._jinit self ...)
  self)
(fn MultiPlayerGameFeatureFactory.addCommands [self anyType]
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (var canvas anyType)
  (canvas:addCommand gameCommandsFactory.QUIT_COMMAND)
  (values))
(set MultiPlayerGameFeatureFactory.instance_f (MultiPlayerGameFeatureFactory.new))
MultiPlayerGameFeatureFactory

