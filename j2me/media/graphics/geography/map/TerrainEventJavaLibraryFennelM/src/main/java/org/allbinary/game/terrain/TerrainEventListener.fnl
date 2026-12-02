;; Generated Code Do Not Modify
;; package org.allbinary.game.terrain
(var TerrainEventListener {})
(tset package.loaded "org.allbinary.game.terrain.TerrainEventListener" TerrainEventListener)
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
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TerrainEventListenerInterface (require "org.allbinary.game.terrain.TerrainEventListenerInterface"))
(var TerrainEvent (java_lazy "org.allbinary.game.terrain.TerrainEvent"))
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
(set TerrainEventListener.__index TerrainEventListener)
(set TerrainEventListener.className "TerrainEventListener")
(set TerrainEventListener.javaClassName "org.allbinary.game.terrain.TerrainEventListener")
(set TerrainEventListener.java_implements " TerrainEventListenerInterface ")
(do
  (set TerrainEventListener.java_interfaces (fn []
      [TerrainEventListenerInterface])))
(fn TerrainEventListener._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn TerrainEventListener._jinit [self]
  (TerrainEventListener._init_fields self)
  self)
(fn TerrainEventListener.new []
  (TerrainEventListener._jinit (setmetatable {} TerrainEventListener)))
(fn TerrainEventListener.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn TerrainEventListener.onTerrainEvent [self terrainEvent]
  (: (. self "list") "clear")
  (: (. self "list") "add" terrainEvent)
  (values))
(fn TerrainEventListener.getList [self]
  (. self "list"))
TerrainEventListener

