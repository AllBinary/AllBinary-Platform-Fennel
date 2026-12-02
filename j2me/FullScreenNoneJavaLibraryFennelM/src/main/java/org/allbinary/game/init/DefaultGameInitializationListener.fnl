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
;; package org.allbinary.game.init
(var DefaultGameInitializationListener {})
(tset package.loaded "org.allbinary.game.init.DefaultGameInitializationListener" DefaultGameInitializationListener)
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
(var GameInitializedEvent (java_lazy "org.allbinary.game.configuration.event.GameInitializedEvent"))
(var GameInitializedEventHandler (java_lazy "org.allbinary.game.configuration.event.GameInitializedEventHandler"))
(var GameInitializedListenerInterface (java_lazy "org.allbinary.game.configuration.event.GameInitializedListenerInterface"))
(var FeatureResourceInitializationUtil (java_lazy "org.allbinary.game.resource.FeatureResourceInitializationUtil"))
(var SWTJOGLProcessor (java_lazy "org.allbinary.graphics.threed.SWTJOGLProcessor"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set DefaultGameInitializationListener.__index DefaultGameInitializationListener)
(set DefaultGameInitializationListener.className "DefaultGameInitializationListener")
(set DefaultGameInitializationListener.javaClassName "org.allbinary.game.init.DefaultGameInitializationListener")
(set DefaultGameInitializationListener.java_implements " GameInitializedListenerInterface ")
(do
  (set DefaultGameInitializationListener.java_interfaces (fn []
      [GameInitializedListenerInterface])))
(fn DefaultGameInitializationListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.swtJOGLProcessor (SWTJOGLProcessor.getInstance))
  (set self.firstTime true))
(fn DefaultGameInitializationListener._jinit [self]
  (DefaultGameInitializationListener._init_fields self)
  (var gameInitializedEventHandler (GameInitializedEventHandler.getInstance))
  (gameInitializedEventHandler:removeAllListeners)
  (gameInitializedEventHandler:addListenerInterface self)
  self)
(fn DefaultGameInitializationListener.new [...]
  (var self (setmetatable {} DefaultGameInitializationListener))
  (DefaultGameInitializationListener._jinit self ...)
  self)
(fn DefaultGameInitializationListener.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn DefaultGameInitializationListener.onGameInitialized [self gameInitializedEvent]
  (var ON_GAME_INITIALIZED "onGameInitialized")
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF commonStrings.START self ON_GAME_INITIALIZED)
      (while (not (pick-values 1 (self.swtJOGLProcessor:isHolderCreated)))
        (self.logUtil:putF commonStrings.UPDATE self ON_GAME_INITIALIZED)
        ((. (require "java.lang.Thread") "sleep") 20))
      (: (FeatureResourceInitializationUtil.getInstance) "init" (gameInitializedEvent:getLevel))
      (if self.firstTime
        (do
          (set self.firstTime false))
        (do
          (self.swtJOGLProcessor:onSurfaceChanged))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put commonStrings.EXCEPTION self ON_GAME_INITIALIZED e))))
DefaultGameInitializationListener

