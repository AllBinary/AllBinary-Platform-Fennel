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
;; package admin.tags
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var FileAuthenticationTag {})
(tset package.loaded "admin.tags.FileAuthenticationTag" FileAuthenticationTag)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var TagSupport (java_lazy "javax.servlet.jsp.tagext.TagSupport"))
(var InstallerInfo (java_lazy "org.allbinary.business.init.InstallerInfo"))
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
(var BasicUserRoleFactory (java_lazy "org.allbinary.business.user.role.BasicUserRoleFactory"))
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var BasicWeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.BasicWeblisketSession"))
(var WeblisketSessionData (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var BooleanUtil (java_lazy "org.allbinary.logic.java.bool.BooleanUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LicensingException (java_lazy "org.allbinary.logic.system.security.licensing.LicensingException"))
(var CustomTagSupport (require "tags.CustomTagSupport"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set FileAuthenticationTag.__index FileAuthenticationTag)
(set FileAuthenticationTag.className "FileAuthenticationTag")
(set FileAuthenticationTag.javaClassName "admin.tags.FileAuthenticationTag")
(setmetatable FileAuthenticationTag {"__index" CustomTagSupport})
(fn FileAuthenticationTag._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.attemptsInteger nil)
    (do
      (set self.attemptsInteger nil)))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.command nil)
    (do
      (set self.command nil)))
  (if (= self.userName nil)
    (do
      (set self.userName nil)))
  (if (= self.password nil)
    (do
      (set self.password nil)))
  (if (= self.newPassword_f nil)
    (do
      (set self.newPassword_f nil)))
  (if (= self.authenticated nil)
    (do
      (set self.authenticated nil)))
  (if (= self.sessionUserName nil)
    (do
      (set self.sessionUserName nil)))
  (if (= self.role nil)
    (do
      (set self.role nil)))
  (if (= self.timeout nil)
    (do
      (set self.timeout nil)))
  (if (= self.roles nil)
    (do
      (set self.roles nil))))
(fn FileAuthenticationTag._jinit [self]
  (java_super_init CustomTagSupport self)
  (FileAuthenticationTag._init_fields self)
  self)
(fn FileAuthenticationTag.new [...]
  (var self (setmetatable {} FileAuthenticationTag))
  (FileAuthenticationTag._jinit self ...)
  self)
(fn FileAuthenticationTag.setCommand [self command]
  (set self.command command))
(do
  (java_overload FileAuthenticationTag "setCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn FileAuthenticationTag.setUserName [self userName]
  (set self.userName userName))
(do
  (java_overload FileAuthenticationTag "setUserName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn FileAuthenticationTag.setPassword [self value]
  (set self.password value))
(do
  (java_overload FileAuthenticationTag "setPassword" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn FileAuthenticationTag.setNewPassword [self value]
  (set self.newPassword_f value))
(do
  (java_overload FileAuthenticationTag "setNewPassword" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn FileAuthenticationTag.setRoles [self values_jf]
  (set self.roles values_jf))
(do
  (java_overload FileAuthenticationTag "setRoles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList")))) "ClassOrInterfaceType:BasicArrayList"))
(fn FileAuthenticationTag.makeSessionValid [self storedRole userName]
  (self.weblisketSession:setAuthenticated)
  (self.weblisketSession:setRole storedRole)
  (self.weblisketSession:setUserName userName)
  (self.request:removeAttribute WeblisketSessionData.REMOVABLEUSERNAME)
  (self.request:removeAttribute WeblisketSessionData.REMOVABLEPASSWORD)
  (values))
(do
  (java_overload FileAuthenticationTag "makeSessionValid" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "BasicUserRole"))) (or (= java_a2 nil) (= (type java_a2) "string")))) "ClassOrInterfaceType:BasicUserRole,ClassOrInterfaceType:String"))
(fn FileAuthenticationTag.getFormData [self]
  (set self.authenticated (self.weblisketSession:getAuthentication))
  (set self.sessionUserName (self.weblisketSession:getUserName))
  (set self.role (self.weblisketSession:getRole))
  (set self.attemptsInteger (self.weblisketSession:getAttempts))
  (set self.timeout (self.weblisketSession:getTimeout)))
(java_overload FileAuthenticationTag "getFormData" 0 nil "")
(fn FileAuthenticationTag.nextAttempt [self]
  (if (and (not (rawequal self.attemptsInteger nil)) (> ((. (require "allbinary_java") "number_value") self.attemptsInteger "intValue") 0))
    (do
      (self.weblisketSession:setAttempts (- (band (+ (+ ((. (require "allbinary_java") "number_value") self.attemptsInteger "intValue") 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
    (do
      (self.weblisketSession:setAttempts 1))))
(java_overload FileAuthenticationTag "nextAttempt" 0 nil "")
(fn FileAuthenticationTag.changePassword [self]
  (var jf_ret_51 false)
  (var jf_val_51 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var userName (self.request:getParameter WeblisketSessionData.REMOVABLEUSERNAME))
      (var password (self.request:getParameter WeblisketSessionData.REMOVABLEPASSWORD))
      (var newPassword (self.request:getParameter WeblisketSessionData.REMOVABLENEWPASSWORD))
      (var newReenteredPassword (self.request:getParameter WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD))
      (if (not (rawequal (or (or (and (< newPassword newReenteredPassword) (- 1)) (and (> newPassword newReenteredPassword) 1)) 0) 0))
        (do
          (do
            (values "__jreturn" false)))
        (do
          (var installerInfo (InstallerInfo.new))
          (if (installerInfo:isValid userName password)
            (do
              (installerInfo:setPassword newPassword)
              (installerInfo:write)
              (self.weblisketSession:setUserName userName)
              (self.weblisketSession:setPassword newPassword)
              (do
                (values "__jreturn" true)))
            (do
              (do
                (values "__jreturn" false)))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (error e 0)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "invalidateSession()" e)))
          (set jf_ret_51 true) (set jf_val_51 false)))))
  (if jf_ret_51 jf_val_51
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "changePassword" 0 nil "")
(fn FileAuthenticationTag.invalidateSession [self]
  (var jf_ret_53 false)
  (var jf_val_53 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.weblisketSession:clear)
      (do
        (values "__jreturn" ((. (require "allbinary_java") "number_value") TagSupport.EVAL_BODY_INCLUDE "intValue"))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "invalidateSession()" e)))
          (set jf_ret_53 true) (set jf_val_53 TagSupport.SKIP_BODY)))))
  (if jf_ret_53 jf_val_53
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "invalidateSession" 0 nil "")
(fn FileAuthenticationTag.isSessionOld [self]
  (var jf_ret_55 false)
  (var jf_val_55 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_56 false)
      (var jf_pack_56 nil)
      (if (not (rawequal self.role nil))
        (do
          (var timeCreated (self.weblisketSession:getCreationTime))
          (var sessionTimout (self.role:getSessionTimeout))
          (var calendar (Calendar.getInstance))
          (var timeFirst (- (calendar:getTimeInMillis) sessionTimout))
          (if (> timeFirst timeCreated)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
                (do
                  (var stringBuffer (StringMaker.new))
                  (stringBuffer:append "Session Is Old - Timeout: ")
                  (stringBuffer:appendlong sessionTimout)
                  (stringBuffer:append " Eval: ")
                  (stringBuffer:appendlong timeFirst)
                  (stringBuffer:append " > ")
                  (stringBuffer:appendlong timeCreated)
                  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "isSessionOld()")))
              (do
                (set jf_ret_56 true) (set jf_pack_56 (table.pack "__jreturn" true))))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
            (do
              (self.logUtil:putF "Role Is Not In Session" self "isSessionOld()")))))
      (if jf_ret_56 (if jf_pack_56 (table.unpack jf_pack_56 1 jf_pack_56.n))
        (do
        (do
          (values "__jreturn" (self:isRarelyUsedSession))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "isSessionOld()" e)))
          (set jf_ret_55 true) (set jf_val_55 false)))))
  (if jf_ret_55 jf_val_55
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "isSessionOld" 0 nil "")
(fn FileAuthenticationTag.isRarelyUsedSession [self]
  (if (not (rawequal self.role nil))
    (do
      (var timeCreated (self.weblisketSession:getCreationTime))
      (var lastAccess (self.weblisketSession:getLastAccessedTime))
      (var timePassed (self.role:getSessionInactivityTimeout))
      (var calendar (Calendar.getInstance))
      (var timeFirst (- (calendar:getTimeInMillis) lastAccess))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Session Is Rarely Used - Timeout: ")
          (stringBuffer:appendlong lastAccess)
          (stringBuffer:append " Eval: ")
          (stringBuffer:appendlong timeFirst)
          (stringBuffer:append " > ")
          (stringBuffer:appendlong timePassed)
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "isRarelyUsedSession()"))))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
        (do
          (self.logUtil:putF "Role Is Not In Session" self "isRarelyUsedSession()")))))
  false)
(java_overload FileAuthenticationTag "isRarelyUsedSession" 0 nil "")
(fn FileAuthenticationTag.isRoleValid [self]
  (var jf_ret_58 false)
  (var jf_val_58 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self:makeSessionValid (. (BasicUserRoleFactory.getInstance) "INSTALLER") self.userName)
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "isRoleValid()" e)))
          (set jf_ret_58 true) (set jf_val_58 false)))))
  (if jf_ret_58 jf_val_58
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "isRoleValid" 0 nil "")
(fn FileAuthenticationTag.validRole [self]
  (var jf_ret_60 false)
  (var jf_val_60 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Trying New login<p>")
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to set valid role")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "validRole()" e)))
          (set jf_ret_60 true) (set jf_val_60 error)))))
  (if jf_ret_60 jf_val_60
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "validRole" 0 nil "")
(fn FileAuthenticationTag.invalidRole [self]
  (var jf_ret_62 false)
  (var jf_val_62 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.weblisketSession:setAuthenticated false)
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Sorry your username and password is invalid on this page.")
      (stringBuffer:append "Trying New login<p>")
      (do
        (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var error "Failed to set role invalid")
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "invalidRole()" e)))
          (set jf_ret_62 true) (set jf_val_62 error)))))
  (if jf_ret_62 jf_val_62
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "invalidRole" 0 nil "")
(fn FileAuthenticationTag.isAuthenticationSessionValid [self]
  (var jf_ret_64 false)
  (var jf_val_64 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_65 false)
      (var jf_pack_65 nil)
      (if (: (BooleanUtil.getInstance) "getFromString" self.authenticated)
        (do
          (var size (self.roles:size))
          (for [index 0 (- size 1) &until jf_ret_65]
            (var mustBeOfRole (self.roles:get index))
            (if (and (not (rawequal self.sessionUserName nil)) ((. (require "allbinary_java") "equals") self.role mustBeOfRole))
              (do
                (do
                  (set jf_ret_65 true) (set jf_pack_65 (table.pack "__jreturn" true))))))
          (if jf_ret_65 (if jf_pack_65 (table.unpack jf_pack_65 1 jf_pack_65.n))
            (do
            (do
              (values "__jreturn" false)))))
        (do
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "isAuthenticationSessionValid()" e)))
          (set jf_ret_64 true) (set jf_val_64 false)))))
  (if jf_ret_64 jf_val_64
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "isAuthenticationSessionValid" 0 nil "")
(fn FileAuthenticationTag.processIfNewLogin [self]
  (var jf_ret_67 false)
  (var jf_val_67 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:putF (.. "Starting for User: " (.. ((. (require "allbinary_java") "to_string") self.userName) (.. " Attempt: " ((. (require "allbinary_java") "to_string") (self.weblisketSession:getAttempts))))) self "processIfNewLogin()")))
      (if (and (and (and (not (rawequal self.userName nil)) (not (rawequal (or (or (and (< self.userName (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> self.userName (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0))) (not (rawequal self.password nil))) (not (rawequal (or (or (and (< self.password (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> self.password (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0)))
        (do
          (var login nil)
          (var installerInfo (InstallerInfo.new))
          (if (installerInfo:isValid self.userName self.password)
            (do
              (set login GLOBALS2.LOGINSUCCESS))
            (do
              (set login GLOBALS2.LOGINFAILED)))
          (if (rawequal (or (or (and (< login GLOBALS2.LOGINSUCCESS) (- 1)) (and (> login GLOBALS2.LOGINSUCCESS) 1)) 0) 0)
            (do
              (self.weblisketSession:setAttempts 0)
              (do
                (values "__jreturn" true)))
            (do
              (self:nextAttempt)
              (do
                (values "__jreturn" false)))))
        (do
          (self:nextAttempt)
          (do
            (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "processIfNewLogin()" e)))
          (set jf_ret_67 true) (set jf_val_67 false)))))
  (if jf_ret_67 jf_val_67
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "processIfNewLogin" 0 nil "")
(fn FileAuthenticationTag.processInvalidation [self]
  (var jf_ret_69 false)
  (var jf_val_69 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (: (BooleanUtil.getInstance) "getFromString" self.timeout)
        (do
          (self:invalidateSession)
          (do
            (values "__jreturn" true)))
        (do
          (do
            (self.weblisketSession:setTimeout (. (BooleanFactory.getInstance) "TRUE_STRING"))
            (do
              (values "__jreturn" false))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAGERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "isSetToInvalidate()" e)))
          (set jf_ret_69 true) (set jf_val_69 false)))))
  (if jf_ret_69 jf_val_69
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "processInvalidation" 0 nil "")
(fn FileAuthenticationTag.doStartTag [self]
  (var jf_ret_71 false)
  (var jf_val_71 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringUtil (StringUtil.getInstance))
      (set self.request (self.pageContext:getRequest))
      (set self.weblisketSession (BasicWeblisketSession.new self.pageContext))
      (self:getFormData)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
        (do
          (self.logUtil:putF "Started" self self.tagStrings.DO_START_TAG)))
      (if (not (rawequal self.command nil))
        (do
          (if (rawequal (or (or (and (< self.command GLOBALS2.CHANGEPASSWORD) (- 1)) (and (> self.command GLOBALS2.CHANGEPASSWORD) 1)) 0) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                (do
                  (self.logUtil:putF "Change Password" self self.tagStrings.DO_START_TAG)))
              (if (not (pick-values 1 (self:changePassword)))
                (do
                  (: (self.pageContext:getOut) "print" "Password Change Attempt Failed.<p>")
                  (do
                    (values "__jreturn" self.EVAL_BODY_INCLUDE)))
                (do
                  (: (self.pageContext:getOut) "print" "Password Changed Successfully.<p>")
                  (do
                    (values "__jreturn" self.SKIP_BODY))))) (rawequal (or (or (and (< self.command WeblisketSessionData.INVALIDATESESSION) (- 1)) (and (> self.command WeblisketSessionData.INVALIDATESESSION) 1)) 0) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                (do
                  (self.logUtil:putF "INVALIDATESESSION" self self.tagStrings.DO_START_TAG)))
              (do
                (values "__jreturn" (self:invalidateSession))))
            (do
              (if (self:isSessionOld)
                (do
                  (if (self:processInvalidation)
                    (do
                      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                        (do
                          (self.logUtil:putF "Processing Invalidation" self self.tagStrings.DO_START_TAG)))
                      (: (self.pageContext:getOut) "print" "Please login again.<p>")
                      (if (rawequal (or (or (and (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (- 1)) (and (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) 1)) 0) 0)
                        (do
                          (do
                            (values "__jreturn" TagSupport.SKIP_BODY)))
                        (do
                          (do
                            (values "__jreturn" TagSupport.EVAL_BODY_INCLUDE)))))
                    (do
                      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                        (do
                          (self.logUtil:putF "Preparing session for invalidation" self self.tagStrings.DO_START_TAG)))
                      (if (rawequal (or (or (and (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (- 1)) (and (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) 1)) 0) 0)
                        (do
                          (do
                            (values "__jreturn" TagSupport.SKIP_BODY)))
                        (do
                          (do
                            (values "__jreturn" TagSupport.EVAL_BODY_INCLUDE)))))))
                (do
                  (if (and (and (and (or (rawequal self.userName nil) (rawequal (or (or (and (< self.userName stringUtil.EMPTY_STRING) (- 1)) (and (> self.userName stringUtil.EMPTY_STRING) 1)) 0) 0)) (or (rawequal self.password nil) (rawequal (or (or (and (< self.password stringUtil.EMPTY_STRING) (- 1)) (and (> self.password stringUtil.EMPTY_STRING) 1)) 0) 0))) (not (rawequal self.roles nil))) (self:isAuthenticationSessionValid))
                    (do
                      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                        (do
                          (self.logUtil:putF "Authenticated session is valid" self self.tagStrings.DO_START_TAG)))
                      (if (rawequal (or (or (and (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (- 1)) (and (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) 1)) 0) 0)
                        (do
                          (do
                            (values "__jreturn" TagSupport.EVAL_BODY_INCLUDE)))
                        (do
                          (do
                            (values "__jreturn" TagSupport.SKIP_BODY)))))
                    (do
                      (if (and (and (not (rawequal self.userName nil)) (not (rawequal self.password nil))) (self:processIfNewLogin))
                        (do
                          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                            (do
                              (self.logUtil:putF "Processing new login." self self.tagStrings.DO_START_TAG)))
                          (if (self:isRoleValid)
                            (do
                              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                                (do
                                  (self.logUtil:putF "Role is valid - Processing new login" self self.tagStrings.DO_START_TAG)))
                              (: (self.pageContext:getOut) "print" (self:validRole))
                              (if (rawequal (or (or (and (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (- 1)) (and (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) 1)) 0) 0)
                                (do
                                  (do
                                    (values "__jreturn" self.EVAL_BODY_INCLUDE)))
                                (do
                                  (do
                                    (values "__jreturn" self.SKIP_BODY)))))
                            (do
                              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                                (do
                                  (self.logUtil:putF "Role is not valid - Processing new login" self self.tagStrings.DO_START_TAG)))
                              (: (self.pageContext:getOut) "print" (self:invalidRole))
                              (if (rawequal (or (or (and (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (- 1)) (and (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) 1)) 0) 0)
                                (do
                                  (do
                                    (values "__jreturn" self.SKIP_BODY)))
                                (do
                                  (do
                                    (values "__jreturn" self.EVAL_BODY_INCLUDE)))))))
                        (do
                          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                            (do
                              (self.logUtil:putF "Invalid Login" self self.tagStrings.DO_START_TAG)))
                          (if (and (and (and (not (rawequal self.userName nil)) (not (rawequal (or (or (and (< self.userName (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> self.userName (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0))) (not (rawequal self.password nil))) (not (rawequal (or (or (and (< self.password (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> self.password (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0)))
                            (do
                              (: (self.pageContext:getOut) "print" "Sorry your username and/or password is invalid.<p>")))
                          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                            (do
                              (var stringBuffer (StringMaker.new))
                              (stringBuffer:append "Major authentication error - userName: ")
                              (stringBuffer:append self.userName)
                              (stringBuffer:append " Password: ")
                              (stringBuffer:append self.password)
                              (stringBuffer:append " Command: ")
                              (stringBuffer:append self.command)
                              (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.tagStrings.DO_START_TAG)))
                          (if (rawequal (or (or (and (< self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) (- 1)) (and (> self.command GLOBALS2.PROCESSBODYIFAUTHENTICATED) 1)) 0) 0)
                            (do
                              (do
                                (values "__jreturn" TagSupport.SKIP_BODY)))
                            (do
                              (do
                                (values "__jreturn" TagSupport.EVAL_BODY_INCLUDE)))))))))))))
        (do
          (do
            (values "__jreturn" self.SKIP_BODY)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "LicensingException")
        (do
          (set try_ok true)
          (var e try_error)
          (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
          (set jf_ret_71 true) (set jf_val_71 self.SKIP_BODY)) ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (AbResponseHandler.sendJspTagRedirect self.pageContext e)
          (set jf_ret_71 true) (set jf_val_71 self.SKIP_BODY)))))
  (if jf_ret_71 jf_val_71
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(java_overload FileAuthenticationTag "doStartTag" 0 nil "")
FileAuthenticationTag

