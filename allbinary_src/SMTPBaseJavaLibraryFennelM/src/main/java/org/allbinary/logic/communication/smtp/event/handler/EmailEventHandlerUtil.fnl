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
;; package org.allbinary.logic.communication.smtp.event.handler
(var EmailEventHandlerUtil {})
(tset package.loaded "org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil" EmailEventHandlerUtil)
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
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var UserConfigurationInterface (java_lazy "org.allbinary.business.user.modules.configuration.UserConfigurationInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var UserEmailConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface"))
(var UserEmailEventsConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface"))
(var UserEmailEventListenerInterface (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface"))
(var UserEmailEventNameData (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData"))
(var LogUserEmailEventListenerModule (java_lazy "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var UserEmailEventHandler (java_lazy "org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler"))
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
(set EmailEventHandlerUtil.__index EmailEventHandlerUtil)
(set EmailEventHandlerUtil.className "EmailEventHandlerUtil")
(set EmailEventHandlerUtil.javaClassName "org.allbinary.logic.communication.smtp.event.handler.EmailEventHandlerUtil")
(fn EmailEventHandlerUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn EmailEventHandlerUtil.getInstance []
  EmailEventHandlerUtil.instance_f)
(fn EmailEventHandlerUtil._jinit [self]
  (EmailEventHandlerUtil._init_fields self)
  self)
(fn EmailEventHandlerUtil.new [...]
  (var self (setmetatable {} EmailEventHandlerUtil))
  (EmailEventHandlerUtil._jinit self ...)
  self)
(fn EmailEventHandlerUtil.getEventHandler [self abeClientInformation userEmailEventNameData userVector]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Returning UserEmailEventHandler for ")
      (stringBuffer:appendint (userVector:size))
      (stringBuffer:append " users.")
      (self.logUtil:putF (tostring stringBuffer) self "getEventHandler")))
  (var userEmailEventHandler (UserEmailEventHandler.new))
  (userEmailEventHandler:addListener (LogUserEmailEventListenerModule.new))
  (var size (userVector:size))
  (for [index 0 (- size 1)]
    (var userInterface (userVector:get index))
    (var vector (EmailEventHandlerUtil.getUserEmailEventListenerVector abeClientInformation userEmailEventNameData userInterface))
    (userEmailEventHandler:addListener vector))
  userEmailEventHandler)
(fn EmailEventHandlerUtil.getUserEmailEventListenerVector [abeClientInformation userEmailEventNameData userInterface]
  (var userConfigurationInterface (userInterface:getUserConfigurationInterface))
  (var userEmailConfigurationInterface (userConfigurationInterface:getUserEmailConfigurationInterface))
  (var userEmailEventsConfigurationInterface (userEmailConfigurationInterface:getUserEmailEventsConfigurationInterface))
  (var userEmailEventListenerInterface (userEmailEventsConfigurationInterface:getEventListener abeClientInformation userEmailEventNameData userInterface))
  (var vector (BasicArrayListD.new))
  (vector:add userEmailEventListenerInterface)
  vector)
(set EmailEventHandlerUtil.instance_f (EmailEventHandlerUtil.new))
EmailEventHandlerUtil

