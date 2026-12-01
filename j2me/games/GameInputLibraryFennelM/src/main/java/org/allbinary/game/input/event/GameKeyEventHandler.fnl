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
;; package org.allbinary.game.input.event
(var GameKeyEventHandler {})
(tset package.loaded "org.allbinary.game.input.event.GameKeyEventHandler" GameKeyEventHandler)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var EventListenerInterface (java_lazy "org.allbinary.logic.util.event.EventListenerInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var DownGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.DownGameKeyEventHandler"))
(var PressGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.PressGameKeyEventHandler"))
(var UpGameKeyEventHandler (java_lazy "org.allbinary.game.input.event.UpGameKeyEventHandler"))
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
(set GameKeyEventHandler.__index GameKeyEventHandler)
(set GameKeyEventHandler.className "GameKeyEventHandler")
(set GameKeyEventHandler.javaClassName "org.allbinary.game.input.event.GameKeyEventHandler")
(fn GameKeyEventHandler._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.pressGameKeyEventHandler (PressGameKeyEventHandler.getInstance))
  (set self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
  (set self.downGameKeyEventHandler (DownGameKeyEventHandler.getInstance)))
(fn GameKeyEventHandler._jinit [self]
  (GameKeyEventHandler._init_fields self)
  self)
(fn GameKeyEventHandler.new []
  (GameKeyEventHandler._jinit (setmetatable {} GameKeyEventHandler)))
(fn GameKeyEventHandler.getInstance []
  GameKeyEventHandler.instance_f)
(fn GameKeyEventHandler.removeAllListeners [self]
  (self.pressGameKeyEventHandler:removeAllListeners)
  (self.upGameKeyEventHandler:removeAllListeners)
  (self.downGameKeyEventHandler:removeAllListeners)
  (values))
(fn GameKeyEventHandler.addListenerForPlayer [self eventListenerInterface playerInputId]
  (self.logUtil:putF (tostring eventListenerInterface) self self.commonStrings.ADD_LISTENER)
  (self.pressGameKeyEventHandler:addListenerSingleThreaded eventListenerInterface)
  (: (self.upGameKeyEventHandler:getInstanceForPlayer playerInputId) "addListenerSingleThreaded" eventListenerInterface)
  (: (self.downGameKeyEventHandler:getInstanceForPlayer playerInputId) "addListenerSingleThreaded" eventListenerInterface)
  (values))
(fn GameKeyEventHandler.addListener [self eventListenerInterface]
  (self.logUtil:putF (tostring eventListenerInterface) self self.commonStrings.ADD_LISTENER)
  (self.pressGameKeyEventHandler:addListenerSingleThreaded eventListenerInterface)
  (self.upGameKeyEventHandler:addListenerSingleThreaded eventListenerInterface)
  (self.downGameKeyEventHandler:addListenerSingleThreaded eventListenerInterface)
  (values))
(fn GameKeyEventHandler.removeListener [self eventListenerInterface]
  (self.logUtil:putF (tostring eventListenerInterface) self self.commonStrings.REMOVE_LISTENER)
  (self.pressGameKeyEventHandler:removeListenerSingleThreaded eventListenerInterface)
  (self.upGameKeyEventHandler:removeListenerSingleThreaded eventListenerInterface)
  (self.downGameKeyEventHandler:removeListenerSingleThreaded eventListenerInterface)
  (values))
(set GameKeyEventHandler.instance_f (GameKeyEventHandler.new))
GameKeyEventHandler

