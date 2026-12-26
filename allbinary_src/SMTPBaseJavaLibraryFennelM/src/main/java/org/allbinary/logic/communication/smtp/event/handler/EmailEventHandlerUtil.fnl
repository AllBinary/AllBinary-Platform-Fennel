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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "getEventHandler")))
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

