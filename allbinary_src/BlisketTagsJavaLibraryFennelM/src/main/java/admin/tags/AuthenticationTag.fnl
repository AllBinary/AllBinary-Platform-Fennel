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
(var AuthenticationTag {})
(tset package.loaded "admin.tags.AuthenticationTag" AuthenticationTag)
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
(var Method (java_lazy "java.lang.reflect.Method"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var TagSupport (java_lazy "javax.servlet.jsp.tagext.TagSupport"))
(var AuthenticationHelperFactory (java_lazy "admin.taghelpers.AuthenticationHelperFactory"))
(var AuthenticationRequestHelperFactory (java_lazy "admin.taghelpers.AuthenticationRequestHelperFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var WeblisketSessionData (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set AuthenticationTag.__index AuthenticationTag)
(set AuthenticationTag.className "AuthenticationTag")
(set AuthenticationTag.javaClassName "admin.tags.AuthenticationTag")
(setmetatable AuthenticationTag {"__index" CustomTagSupport})
(fn AuthenticationTag._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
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
  (if (= self.roles nil)
    (do
      (set self.roles nil)))
  (if (= self.propertiesHashMap nil)
    (do
      (set self.propertiesHashMap nil))))
(fn AuthenticationTag._jinit [self]
  (java_super_init CustomTagSupport self)
  (AuthenticationTag._init_fields self)
  (var stringUtil (StringUtil.getInstance))
  (set self.userName stringUtil.EMPTY_STRING)
  (set self.password stringUtil.EMPTY_STRING)
  self)
(fn AuthenticationTag.new [...]
  (var self (setmetatable {} AuthenticationTag))
  (AuthenticationTag._jinit self ...)
  self)
(fn AuthenticationTag.setCommand [self command]
  (set self.command command))
(do
  (java_overload AuthenticationTag "setCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AuthenticationTag.setUserName [self userName]
  (set self.userName userName))
(do
  (java_overload AuthenticationTag "setUserName" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AuthenticationTag.setPassword [self value]
  (set self.password value))
(do
  (java_overload AuthenticationTag "setPassword" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AuthenticationTag.setNewPassword [self value]
  (set self.newPassword_f value))
(do
  (java_overload AuthenticationTag "setNewPassword" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AuthenticationTag.setRoles [self values_jf]
  (set self.roles values_jf))
(do
  (java_overload AuthenticationTag "setRoles" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn AuthenticationTag.changePassword [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "changePassword" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "changePassword" 0)
(fn AuthenticationTag.newPassword [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "newPassword" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "newPassword" 0)
(fn AuthenticationTag.invalidateSession [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "invalidateSession" nil))
      (var resultInteger (method:invoke anyType nil))
      (do
        (values "__jreturn" ((. (require "allbinary_java") "number_value") resultInteger "intValue"))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "invalidateSession" 0)
(fn AuthenticationTag.isSessionOld [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var helperClass (getmetatable anyType))
      (var method (helperClass:getMethod "isSessionOld" nil))
      (var resultBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" resultBoolean)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "isSessionOld" 0)
(fn AuthenticationTag.isRoleValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationRequestHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var methodParams [(getmetatable self.userName) (getmetatable self.password) (getmetatable self.roles)])
      (var method (addressHelperClass:getMethod "isRoleValid" methodParams))
      (var methodArgs [self.userName self.password self.roles])
      (var resultBoolean (method:invoke anyType methodArgs))
      (do
        (values "__jreturn" resultBoolean)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "isRoleValid" 0)
(fn AuthenticationTag.validRole [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "validRole" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "validRole" 0)
(fn AuthenticationTag.invalidRole [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "invalidRole" nil))
      (var result (method:invoke anyType nil))
      (do
        (values "__jreturn" result)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "invalidRole" 0)
(fn AuthenticationTag.isAuthenticationSessionValid [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var methodParams [(getmetatable self.roles)])
      (var method (addressHelperClass:getMethod "isAuthenticationSessionValid" methodParams))
      (var methodArgs [self.roles])
      (var resultBoolean (method:invoke anyType methodArgs))
      (do
        (values "__jreturn" resultBoolean)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "isAuthenticationSessionValid" 0)
(fn AuthenticationTag.processIfNewLogin [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var helperClass (getmetatable anyType))
      (var methodParams [(getmetatable self.userName) (getmetatable self.password)])
      (var method (helperClass:getMethod "processIfNewLogin" methodParams))
      (var methodArgs [self.userName self.password])
      (var resultBoolean (method:invoke anyType methodArgs))
      (do
        (values "__jreturn" resultBoolean)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "processIfNewLogin" 0)
(fn AuthenticationTag.processInvalidation [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var anyType (: (AuthenticationHelperFactory.new) "getInstance" self.propertiesHashMap self.pageContext))
      (var addressHelperClass (getmetatable anyType))
      (var method (addressHelperClass:getMethod "processInvalidation" nil))
      (var resultBoolean (method:invoke anyType nil))
      (do
        (values "__jreturn" resultBoolean)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload AuthenticationTag "processInvalidation" 0)
(fn AuthenticationTag.doStartTag [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringUtil (StringUtil.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
        (do
          (var request (self.pageContext:getRequest))
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append " Request URI: ")
          (stringBuffer:append (request:getRequestURI))
          (self.logUtil:putF (tostring stringBuffer) self self.tagStrings.DO_START_TAG)))
      (if (not (rawequal self.command nil))
        (do
          (set self.propertiesHashMap (: (StdUtil.getInstance) "createHashMap"))
          (if (rawequal (or (or (and (< self.command GLOBALS2.NEWPASSWORD) (- 1)) (and (> self.command GLOBALS2.NEWPASSWORD) 1)) 0) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                (do
                  (self.logUtil:putF "New Password" self self.tagStrings.DO_START_TAG)))
              (if (not (pick-values 1 (self:newPassword)))
                (do
                  (: (self.pageContext:getOut) "print" "New Password Request Failed.<p/>")
                  (do
                    (values "__jreturn" self.EVAL_BODY_INCLUDE)))
                (do
                  (: (self.pageContext:getOut) "print" "New Password Was Sent.<p/>")
                  (do
                    (values "__jreturn" self.SKIP_BODY))))) (rawequal (or (or (and (< self.command GLOBALS2.CHANGEPASSWORD) (- 1)) (and (> self.command GLOBALS2.CHANGEPASSWORD) 1)) 0) 0)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                (do
                  (self.logUtil:putF "Change Password" self self.tagStrings.DO_START_TAG)))
              (if (not (pick-values 1 (self:changePassword)))
                (do
                  (: (self.pageContext:getOut) "print" "Password Change Attempt Failed.<p/>")
                  (do
                    (values "__jreturn" self.EVAL_BODY_INCLUDE)))
                (do
                  (: (self.pageContext:getOut) "print" "Password Changed Successfully.<p/>")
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
                          (if (and (and (and (not (rawequal self.userName nil)) (not (rawequal (or (or (and (< self.userName stringUtil.EMPTY_STRING) (- 1)) (and (> self.userName stringUtil.EMPTY_STRING) 1)) 0) 0))) (not (rawequal self.password nil))) (not (rawequal (or (or (and (< self.password stringUtil.EMPTY_STRING) (- 1)) (and (> self.password stringUtil.EMPTY_STRING) 1)) 0) 0)))
                            (do
                              (: (self.pageContext:getOut) "print" "Sorry your username and/or password is invalid.<p/>")))
                          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "JSPTAG"))
                            (do
                              (self.logUtil:putF (tostring (: (: (: (: (: (: (StringMaker.new) "append" "Major authentication error - userName: ") "append" self.userName) "append" " Password: ") "append" self.password) "append" " Command: ") "append" self.command)) self self.tagStrings.DO_START_TAG)))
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
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
      self.SKIP_BODY)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationTag "doStartTag" 0)
AuthenticationTag

