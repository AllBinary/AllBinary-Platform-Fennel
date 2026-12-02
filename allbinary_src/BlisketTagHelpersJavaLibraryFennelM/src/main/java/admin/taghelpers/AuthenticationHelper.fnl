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
;; package admin.taghelpers
(var AuthenticationHelper {})
(tset package.loaded "admin.taghelpers.AuthenticationHelper" AuthenticationHelper)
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
(var Calendar (java_lazy "java.util.Calendar"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var TagSupport (java_lazy "javax.servlet.jsp.tagext.TagSupport"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserRoleFactory (java_lazy "org.allbinary.business.user.role.UserRoleFactory"))
(var UserEntityFactory (java_lazy "org.allbinary.data.tables.user.UserEntityFactory"))
(var UserEntityInterface (java_lazy "org.allbinary.data.tables.user.UserEntityInterface"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var BooleanUtil (java_lazy "org.allbinary.logic.java.bool.BooleanUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TagHelper (require "admin.taghelpers.TagHelper"))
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set AuthenticationHelper.__index AuthenticationHelper)
(set AuthenticationHelper.className "AuthenticationHelper")
(set AuthenticationHelper.javaClassName "admin.taghelpers.AuthenticationHelper")
(setmetatable AuthenticationHelper {"__index" TagHelper})
(fn AuthenticationHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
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
  (if (= self.attemptsInteger nil)
    (do
      (set self.attemptsInteger nil))))
(fn AuthenticationHelper._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (AuthenticationHelper._new2 self ...))
    (do
      (error (.. "No constructor of AuthenticationHelper takes " (.. count " arguments")))
      (values))))
(fn AuthenticationHelper.new [...]
  (var self (setmetatable {} AuthenticationHelper))
  (AuthenticationHelper._jinit self ...)
  self)
(fn AuthenticationHelper._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "PageContext")))
    (do
      (AuthenticationHelper._new2_1 self ...))
    (do
      (AuthenticationHelper._new2_2 self ...))))
(fn AuthenticationHelper._new2_1 [self hashMap pageContext]
  (AuthenticationHelper._jinit self hashMap (pageContext:getRequest))
  self)
(fn AuthenticationHelper._new2_2 [self hashMap httpServletRequest]
  (java_super_init TagHelper self)
  (AuthenticationHelper._init_fields self)
  (set self.weblisketSession (WeblisketSession.new hashMap httpServletRequest))
  (self:getFormData)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
    (do
      (self.logUtil:putF (self:outputSessionInfo) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn AuthenticationHelper.getFormData [self]
  (set self.authenticated (self.weblisketSession:getAuthentication))
  (set self.sessionUserName (self.weblisketSession:getUserName))
  (set self.role (self.weblisketSession:getRole))
  (set self.attemptsInteger (self.weblisketSession:getAttempts))
  (set self.timeout (self.weblisketSession:getTimeout)))
(java_overload AuthenticationHelper "getFormData" 0)
(fn AuthenticationHelper.invalidateSession [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.weblisketSession:clear)
      (do
        (values "__jreturn" TagSupport.EVAL_BODY_INCLUDE)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATIONERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "invalidateSession()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationHelper "invalidateSession" 0)
(fn AuthenticationHelper.isSessionOld [self]
  (var jf_ret_28 false)
  (var jf_val_28 nil)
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
              (self.logUtil:putF (tostring stringBuffer) self "isSessionOld()")))
          (set jf_ret_28 true) (set jf_val_28 true))))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
        (do
          (self.logUtil:putF "Role Is Not In Session" self "isSessionOld()")))))
  (if jf_ret_28 jf_val_28
    (do
    (self:isRarelyUsedSession))))
(java_overload AuthenticationHelper "isSessionOld" 0)
(fn AuthenticationHelper.isRarelyUsedSession [self]
  (if (not (rawequal self.role nil))
    (do
      (var timeCreated (self.weblisketSession:getCreationTime))
      (var lastAccess (self.weblisketSession:getLastAccessedTime))
      (var inactivityAllowed (self.role:getSessionInactivityTimeout))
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
          (stringBuffer:appendlong inactivityAllowed)
          (self.logUtil:putF (tostring stringBuffer) self "isRarelyUsedSession()"))))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
        (do
          (self.logUtil:putF "Role Is Not In Session" self "isRarelyUsedSession()")))))
  false)
(java_overload AuthenticationHelper "isRarelyUsedSession" 0)
(fn AuthenticationHelper.validRole [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Trying New login<p/>")
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to set valid role")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATIONERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "validRole()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationHelper "validRole" 0)
(fn AuthenticationHelper.invalidRole [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.weblisketSession:setAuthenticated false)
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Sorry your username and password is invalid on this page. ")
      (stringBuffer:append "Trying New login<p/>")
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var error "Failed to set role invalid")
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATIONERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "invalidRole()" e)))
      error)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationHelper "invalidRole" 0)
(fn AuthenticationHelper.isAuthenticated [self]
  (if (: (BooleanUtil.getInstance) "getFromString" self.authenticated)
    (do
      true)
    (do
      false)))
(java_overload AuthenticationHelper "isAuthenticated" 0)
(fn AuthenticationHelper.isAuthenticationSessionValid [self roles]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_36 false)
      (var jf_pack_36 nil)
      (if (not (rawequal self.role nil))
        (do
          (if (self:isAuthenticated)
            (do
              (if (not (rawequal self.sessionUserName nil))
                (do
                  (var basicUserRole (self.role:getBasicUserRole))
                  (var basicUserRoleArray (roles:toArray))
                  (var size (or basicUserRoleArray.n (length basicUserRoleArray)))
                  (for [index 0 (- size 1) &until jf_ret_36]
                    (var mustBeOfRole (. basicUserRoleArray (+ index 1)))
                    (if ((. (require "allbinary_java") "equals") basicUserRole mustBeOfRole)
                      (do
                        (if ((. (require "allbinary_java") "equals") basicUserRole (. (UserRoleFactory.getInstance) "CUSTOMER"))
                          (do
                            (var userEntityInterface (UserEntityFactory.getInstance))
                            (var userInterface (userEntityInterface:getUser self.sessionUserName))
                            (if (not (pick-values 1 (userInterface:isSessionValid)))
                              (do
                                (do
                                  (set jf_ret_36 true) (set jf_pack_36 (table.pack "__jreturn" false)))))))
                        (when (not jf_ret_36)
                          (do
                            (set jf_ret_36 true) (set jf_pack_36 (table.pack "__jreturn" true)))))))))
              (when (not jf_ret_36)
                (do
                  (set jf_ret_36 true) (set jf_pack_36 (table.pack "__jreturn" false)))))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATION"))
            (do
              (self.logUtil:putF "Role Is Not In Session" self "isAuthenticationSessionValid()")))))
      (if jf_ret_36 (if jf_pack_36 (table.unpack jf_pack_36 1 jf_pack_36.n))
        (do
        (do
          (values "__jreturn" false)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATIONERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "isAuthenticatedSessionValid()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AuthenticationHelper "isAuthenticationSessionValid" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn AuthenticationHelper.nextAttempt [self]
  (if (and (not (rawequal self.attemptsInteger nil)) (> ((. (require "allbinary_java") "number_value") self.attemptsInteger "intValue") 0))
    (do
      (self.weblisketSession:setAttempts (+ ((. (require "allbinary_java") "number_value") self.attemptsInteger "intValue") 1)))
    (do
      (self.weblisketSession:setAttempts 1))))
(java_overload AuthenticationHelper "nextAttempt" 0)
(fn AuthenticationHelper.processIfNewLogin [self userName password]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_42 false)
      (var jf_pack_42 nil)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATIONERROR"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Starting: ") ((. (require "allbinary_java") "to_string") userName)) self "processIfNewLogin()")))
      (if (and (and (and (not (rawequal userName nil)) (not (rawequal (or (or (and (< userName (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> userName (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0))) (not (rawequal password nil))) (not (rawequal (or (or (and (< password (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> password (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0)))
        (do
          (var login nil)
          (var userEntityInterface (UserEntityFactory.getInstance))
          (set login (userEntityInterface:login userName password))
          (if (rawequal (or (or (and (< login GLOBALS2.LOGINSUCCESS) (- 1)) (and (> login GLOBALS2.LOGINSUCCESS) 1)) 0) 0)
            (do
              (var userInterface (userEntityInterface:getUser userName))
              (if (userInterface:isSessionValid)
                (do
                  (self.weblisketSession:setAttempts 0)
                  (do
                    (set jf_ret_42 true) (set jf_pack_42 (table.pack "__jreturn" true)))))))
          (if jf_ret_42 (if jf_pack_42 (table.unpack jf_pack_42 1 jf_pack_42.n))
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATIONERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "processIfNewLogin()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AuthenticationHelper "processIfNewLogin" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))))))
(fn AuthenticationHelper.processInvalidation [self]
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "AUTHENTICATIONERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "processInvalidation()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationHelper "processInvalidation" 0)
(fn AuthenticationHelper.outputSessionInfo [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var calendar (Calendar.getInstance))
      (var timeCreated (self.weblisketSession:getCreationTime))
      (var stringBuffer (StringMaker.new))
      (var lastAccess (self.weblisketSession:getLastAccessedTime))
      (stringBuffer:append (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Time Since Last Access: ") ((. (require "allbinary_java") "to_string") (- (calendar:getTimeInMillis) lastAccess)))) ((. (require "allbinary_java") "to_string") "<br/>\n")))
      (if (not (rawequal self.role nil))
        (do
          (stringBuffer:append "Auth: ")
          (stringBuffer:append self.authenticated)
          (stringBuffer:append " UserName: ")
          (stringBuffer:append self.sessionUserName)
          (stringBuffer:append " Role: ")
          (stringBuffer:append (tostring self.role))
          (stringBuffer:append "<br/>\n")
          (stringBuffer:append "Time Left: ")
          (stringBuffer:appendlong (java_int (- (self.role:getSessionTimeout) (- (calendar:getTimeInMillis) timeCreated))))
          (stringBuffer:append "<br/>\n")
          (stringBuffer:append "Inactivity Time Allowed: ")
          (stringBuffer:appendlong (java_int (self.role:getSessionTimeout)))
          (stringBuffer:append "<br/>\n")
          (stringBuffer:append "Inactivity Time Allowed: ")
          (stringBuffer:appendlong (java_int (self.role:getSessionInactivityTimeout)))
          (stringBuffer:append "<br/>\n"))
        (do
          (stringBuffer:append "Role Is Not Set<br/>\n")))
      (do
        (values "__jreturn" (tostring stringBuffer))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      "Error")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationHelper "outputSessionInfo" 0)
(fn AuthenticationHelper.getRole [self]
  self.role)
(java_overload AuthenticationHelper "getRole" 0)
AuthenticationHelper

