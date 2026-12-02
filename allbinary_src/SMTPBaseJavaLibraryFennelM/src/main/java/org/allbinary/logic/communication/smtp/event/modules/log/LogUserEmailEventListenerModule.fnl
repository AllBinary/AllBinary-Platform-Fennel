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
;; package org.allbinary.logic.communication.smtp.event.modules.log
(var LogUserEmailEventListenerModule {})
(tset package.loaded "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule" LogUserEmailEventListenerModule)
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
(var EmailEvent (java_lazy "org.allbinary.logic.communication.smtp.event.EmailEvent"))
(var UserEmailEventListenerInterface (java_lazy "org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set LogUserEmailEventListenerModule.__index LogUserEmailEventListenerModule)
(set LogUserEmailEventListenerModule.className "LogUserEmailEventListenerModule")
(set LogUserEmailEventListenerModule.javaClassName "org.allbinary.logic.communication.smtp.event.modules.log.LogUserEmailEventListenerModule")
(set LogUserEmailEventListenerModule.java_implements " UserEmailEventListenerInterface ")
(do
  (set LogUserEmailEventListenerModule.java_interfaces (fn []
      [UserEmailEventListenerInterface])))
(fn LogUserEmailEventListenerModule._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn LogUserEmailEventListenerModule._jinit [self]
  (LogUserEmailEventListenerModule._init_fields self)
  self)
(fn LogUserEmailEventListenerModule.new [...]
  (var self (setmetatable {} LogUserEmailEventListenerModule))
  (LogUserEmailEventListenerModule._jinit self ...)
  self)
(fn LogUserEmailEventListenerModule.onEmailSendRequest [self userEmailInfoEvent]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
    (do
      (var message (.. ((. (require "allbinary_java") "to_string") "Logging EmailEvent - Temporary Listener for debugging.\n\n") ((. (require "allbinary_java") "to_string") (tostring userEmailInfoEvent))))
      (self.logUtil:putF message self "onEmailSendRequest"))))
LogUserEmailEventListenerModule

