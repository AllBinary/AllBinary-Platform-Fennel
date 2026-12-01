;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.logic.communication.log.config.type
(var LogConfigTypeFactory {})
(tset package.loaded "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory" LogConfigTypeFactory)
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
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigType (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigType"))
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
(set LogConfigTypeFactory.__index LogConfigTypeFactory)
(set LogConfigTypeFactory.className "LogConfigTypeFactory")
(set LogConfigTypeFactory.javaClassName "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory")
(fn LogConfigTypeFactory._init_fields [self]
  (set self.NO_DESCRIPTION "No Description")
  (set self.INIT_SERVER (LogConfigType.new "Init Server" self.NO_DESCRIPTION))
  (set self.LOBBY_SERVER (LogConfigType.new "Lobby Server" self.NO_DESCRIPTION))
  (set self.GAME_SERVER (LogConfigType.new "Game Server" self.NO_DESCRIPTION))
  (set self.GAME_SIMULATOR (LogConfigType.new "Game Simulator" self.NO_DESCRIPTION))
  (set self.CUSTOM_TYPES (LogConfigType.new "Custom Types" self.NO_DESCRIPTION)))
(fn LogConfigTypeFactory.getInstance []
  LogConfigTypeFactory.instance_f)
(fn LogConfigTypeFactory._jinit [self]
  (LogConfigTypeFactory._init_fields self)
  (LogConfigTypes.LOGGING:add self.INIT_SERVER)
  self)
(fn LogConfigTypeFactory.new [...]
  (var self (setmetatable {} LogConfigTypeFactory))
  (LogConfigTypeFactory._jinit self ...)
  self)
(set LogConfigTypeFactory.instance_f (LogConfigTypeFactory.new))
LogConfigTypeFactory

