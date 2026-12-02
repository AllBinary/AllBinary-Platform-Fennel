;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var RawKeyEventHandler {})
(tset package.loaded "org.allbinary.game.input.event.RawKeyEventHandler" RawKeyEventHandler)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var RawKeyEventListener (java_lazy "org.allbinary.game.input.event.RawKeyEventListener"))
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
(set RawKeyEventHandler.__index RawKeyEventHandler)
(set RawKeyEventHandler.className "RawKeyEventHandler")
(set RawKeyEventHandler.javaClassName "org.allbinary.game.input.event.RawKeyEventHandler")
(fn RawKeyEventHandler._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.eventListenerInterfaceList nil)
    (do
      (set self.eventListenerInterfaceList nil))))
(fn RawKeyEventHandler.getInstance []
  RawKeyEventHandler.instance_f)
(fn RawKeyEventHandler._jinit [self]
  (RawKeyEventHandler._init_fields self)
  (set self.eventListenerInterfaceList (BasicArrayListD.new))
  self)
(fn RawKeyEventHandler.new [...]
  (var self (setmetatable {} RawKeyEventHandler))
  (RawKeyEventHandler._jinit self ...)
  self)
(fn RawKeyEventHandler.removeAllListeners [self]
  (set self.eventListenerInterfaceList (BasicArrayListD.new)))
(fn RawKeyEventHandler.addListeners [self vector]
  (var eventListenerInterface nil)
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (set eventListenerInterface (vector:get index))
    (self:addListener eventListenerInterface)))
(fn RawKeyEventHandler.addListenerSingleThreaded [self eventListenerInterface]
  (if (not (pick-values 1 (self.eventListenerInterfaceList:contains eventListenerInterface)))
    (do
      (self.eventListenerInterfaceList:add eventListenerInterface))))
(fn RawKeyEventHandler.addListener [self eventListenerInterface]
  (if (not (pick-values 1 (self.eventListenerInterfaceList:contains eventListenerInterface)))
    (do
      (self.eventListenerInterfaceList:add eventListenerInterface))))
(fn RawKeyEventHandler.removeListenerSingleThreaded [self eventListenerInterface]
  (self.eventListenerInterfaceList:remove eventListenerInterface)
  (values))
(fn RawKeyEventHandler.removeListener [self eventListenerInterface]
  (self.eventListenerInterfaceList:remove eventListenerInterface)
  (values))
(fn RawKeyEventHandler.fireEvent [self keyCode deviceId repeated]
  (var eventListenerInterface nil)
  (var index 0)
  (while (< index (self.eventListenerInterfaceList:size))
    (var (try_ok try_error try_value) (pcall (fn []
      (set eventListenerInterface (self.eventListenerInterfaceList:get index))
      (self:process keyCode deviceId repeated eventListenerInterface)
      (values))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (var commonStrings (CommonStrings.getInstance))
        (self.logUtil:put commonStrings.EXCEPTION self (. (EventStrings.getInstance) "FIRE_EVENT") e)))
    (set index (+ index 1))))
(fn RawKeyEventHandler.process [self keyCode deviceId repeated eventListenerInterface]
  (eventListenerInterface:onEventRaw keyCode deviceId repeated)
  (values))
(fn RawKeyEventHandler.getEventListenerInterfaceListP [self]
  self.eventListenerInterfaceList)
(fn RawKeyEventHandler.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append RawKeyEventHandler.TOTAL_LISTENERS)
  (stringBuffer:appendint (self.eventListenerInterfaceList:size))
  (var eventListenerInterface nil)
  (var index 0)
  (while (< index (self.eventListenerInterfaceList:size))
    (var (try_ok try_error try_value) (pcall (fn []
      (set eventListenerInterface (self.eventListenerInterfaceList:get index))
      (stringBuffer:append RawKeyEventHandler.LISTENER_LABEL)
      (stringBuffer:append (tostring eventListenerInterface))
      (values))))
    (if (not try_ok)
      (do
        (var e try_error)
        (if (not= (type e) "table")
          (do
            (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
        (var commonStrings (CommonStrings.getInstance))
        (self.logUtil:put commonStrings.EXCEPTION self commonStrings.TOSTRING e)))
    (set index (+ index 1)))
  (tostring stringBuffer))
(do
  (set RawKeyEventHandler.__tostring (fn [self]
      (self:toString))))
(set RawKeyEventHandler.instance_f (RawKeyEventHandler.new))
(set RawKeyEventHandler.TOTAL_LISTENERS "Total Listeners: ")
(set RawKeyEventHandler.LISTENER_LABEL " Listener: ")
RawKeyEventHandler

