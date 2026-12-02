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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AuthenticationRequestHelper {})
(tset package.loaded "admin.taghelpers.AuthenticationRequestHelper" AuthenticationRequestHelper)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var Password (java_lazy "org.allbinary.business.user.password.Password"))
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
(var UserEntityFactory (java_lazy "org.allbinary.data.tables.user.UserEntityFactory"))
(var UserEntityInterface (java_lazy "org.allbinary.data.tables.user.UserEntityInterface"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var WeblisketSessionData (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionData"))
(var WeblisketSessionInterface (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var NewPasswordEmail (java_lazy "org.allbinary.logic.communication.smtp.email.NewPasswordEmail"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var ServiceClientInformationInterfaceFactory (java_lazy "org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var TagHelper (require "admin.taghelpers.TagHelper"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set AuthenticationRequestHelper.__index AuthenticationRequestHelper)
(set AuthenticationRequestHelper.className "AuthenticationRequestHelper")
(set AuthenticationRequestHelper.javaClassName "admin.taghelpers.AuthenticationRequestHelper")
(setmetatable AuthenticationRequestHelper {"__index" TagHelper})
(fn AuthenticationRequestHelper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
  (if (= self.weblisketSession nil)
    (do
      (set self.weblisketSession nil)))
  (if (= self.request nil)
    (do
      (set self.request nil))))
(fn AuthenticationRequestHelper._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (AuthenticationRequestHelper._new2 self ...))
    (do
      (error (.. "No constructor of AuthenticationRequestHelper takes " (.. count " arguments")))
      (values))))
(fn AuthenticationRequestHelper.new [...]
  (var self (setmetatable {} AuthenticationRequestHelper))
  (AuthenticationRequestHelper._jinit self ...)
  self)
(fn AuthenticationRequestHelper._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "HashMap"))) (or (= java_a2 nil) (java_is java_a2 "PageContext")))
    (do
      (AuthenticationRequestHelper._new2_1 self ...))
    (do
      (AuthenticationRequestHelper._new2_2 self ...))))
(fn AuthenticationRequestHelper._new2_1 [self hashMap pageContext]
  (java_super_init TagHelper self)
  (AuthenticationRequestHelper._init_fields self)
  (set self.weblisketSession (WeblisketSession.new hashMap pageContext))
  (set self.request (pageContext:getRequest))
  self)
(fn AuthenticationRequestHelper._new2_2 [self hashMap httpServletRequest]
  (java_super_init TagHelper self)
  (AuthenticationRequestHelper._init_fields self)
  (set self.weblisketSession (WeblisketSession.new hashMap httpServletRequest))
  (set self.request httpServletRequest)
  self)
(fn AuthenticationRequestHelper.generateNewPassword [self]
  (if (and (not (rawequal self.weblisketSession nil)) (not (rawequal (self.weblisketSession:getId) nil)))
    (do
      (var startIndex (: (self.weblisketSession:getId) "length"))
      (if (>= startIndex 8)
        (do
          (: (self.weblisketSession:getId) "substring" (- startIndex 8)))
        (do
          (error ((. (require "java.lang.Exception") "new") "Error Generating New Password") 0)
          (values))))
    (do
      (error ((. (require "java.lang.Exception") "new") "No Session Available For Generating New Password") 0)
      (values))))
(java_overload AuthenticationRequestHelper "generateNewPassword" 0)
(fn AuthenticationRequestHelper.newPassword [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_32 false)
      (var jf_pack_32 nil)
      (var userName (self.request:getParameter WeblisketSessionData.REMOVABLEUSERNAME))
      (var email (self.request:getParameter UserData.MAINEMAIL))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Generating New Password For: ") ((. (require "allbinary_java") "to_string") userName)) self "newPassword()")))
      (var userEntityInterface (UserEntityFactory.getInstance))
      (var userInterface (userEntityInterface:getUser userName))
      (if (not (rawequal (: (userInterface:getMainEmail) "compareTo" email) 0))
        (do
          (if (and (not (rawequal (userInterface:getSecondaryEmail) nil)) (not (rawequal (: (userInterface:getSecondaryEmail) "compareTo" email) 0)))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
                (do
                  (self.logUtil:putF "Requested Email Is Not In User Profile" self "newPassword()")))
              (do
                (set jf_ret_32 true) (set jf_pack_32 (table.pack "__jreturn" false)))))))
      (if jf_ret_32 (if jf_pack_32 (table.unpack jf_pack_32 1 jf_pack_32.n))
        (do
        (var newPassword (self:generateNewPassword))
        (userInterface:setPassword newPassword)
        (var newPasswordHashMap (userInterface:toPasswordHashMap))
        (: (UserEntityFactory.getInstance) "update" userName newPasswordHashMap)
        (: (NewPasswordEmail.new self.abeClientInformation userInterface newPassword) "process")
        (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
          (do
            (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Generated New Password For: ") ((. (require "allbinary_java") "to_string") userName)) self "newPassword()")))
        (do
          (values "__jreturn" true)))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "newPassword()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationRequestHelper "newPassword" 0)
(fn AuthenticationRequestHelper.changePassword [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var userName (self.request:getParameter WeblisketSessionData.REMOVABLEUSERNAME))
      (var passwordString (self.request:getParameter WeblisketSessionData.REMOVABLEPASSWORD))
      (var newPassword (self.request:getParameter WeblisketSessionData.REMOVABLENEWPASSWORD))
      (var newReenteredPassword (self.request:getParameter WeblisketSessionData.REMOVABLEREENTERNEWPASSWORD))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Changing Password For User: ") ((. (require "allbinary_java") "to_string") userName)) self "changePassword()")))
      (var password (Password.new newPassword))
      (if (not (pick-values 1 (password:isValid)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
            (do
              (self.logUtil:putF "New Password Is Not Valid" self "changePassword()")))
          (do
            (values "__jreturn" false)))
        (do
          (if (not (rawequal (or (or (and (< newPassword newReenteredPassword) (- 1)) (and (> newPassword newReenteredPassword) 1)) 0) 0))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
                (do
                  (self.logUtil:putF "New Password Fields Do Not Match" self "changePassword()")))
              (do
                (values "__jreturn" false)))
            (do
              (var sessionPassword (self.weblisketSession:getPassword))
              (var userEntityInterface (UserEntityFactory.getInstance))
              (var userInterface (userEntityInterface:getUser userName))
              (var login (userEntityInterface:login userName passwordString))
              (if (rawequal (or (or (and (< login GLOBALS2.LOGINSUCCESS) (- 1)) (and (> login GLOBALS2.LOGINSUCCESS) 1)) 0) 0)
                (do
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
                    (do
                      (self.logUtil:putF "Authentication Successful" self "changePassword()")))
                  (var newPasswordHashMap (password:toHashMap nil))
                  (: (UserEntityFactory.getInstance) "update" userName newPasswordHashMap)
                  (: (NewPasswordEmail.new self.abeClientInformation userInterface newPassword) "process")
                  (do
                    (values "__jreturn" true)))
                (do
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
                    (do
                      (self.logUtil:putF "Authentication Failed" self "changePassword()")))
                  (do
                    (values "__jreturn" false)))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put "Authentication Failed" self "changePassword()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload AuthenticationRequestHelper "changePassword" 0)
(fn AuthenticationRequestHelper.isRoleValid [self userName password roles]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_36 false)
      (var jf_pack_36 nil)
      (var userEntityInterface (UserEntityFactory.getInstance))
      (var userInterface (userEntityInterface:getUser userName))
      (if (rawequal (userInterface:getRole) nil)
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Role is null: ") ((. (require "allbinary_java") "to_string") (userInterface:getRole)))) ((. (require "allbinary_java") "to_string") " Valid Roles: "))) ((. (require "allbinary_java") "to_string") (tostring roles))) self "isRoleValid()")))
          (do
            (values "__jreturn" false)))
        (do
          (var basicUserRoleArray (roles:toArray))
          (var size (or basicUserRoleArray.n (length basicUserRoleArray)))
          (for [index 0 (- size 1) &until jf_ret_36]
            (var nextRole (. basicUserRoleArray (+ index 1)))
            (if ((. (require "allbinary_java") "equals") (: (userInterface:getRole) "getBasicUserRole") nextRole)
              (do
                (userInterface:validateSession self.weblisketSession)
                (self.request:removeAttribute WeblisketSessionData.REMOVABLEUSERNAME)
                (self.request:removeAttribute WeblisketSessionData.REMOVABLEPASSWORD)
                (do
                  (set jf_ret_36 true) (set jf_pack_36 (table.pack "__jreturn" true))))))
          (if jf_ret_36 (if jf_pack_36 (table.unpack jf_pack_36 1 jf_pack_36.n))
            (do
            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPER"))
              (do
                (var stringBuffer (StringMaker.new))
                (stringBuffer:append "Role is not valid: ")
                (stringBuffer:append (tostring (userInterface:getRole)))
                (stringBuffer:append " Valid Roles: ")
                (stringBuffer:append (tostring roles))
                (self.logUtil:putF (tostring stringBuffer) self "isRoleValid()")))
            (do
              (values "__jreturn" false)))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "TAGHELPERERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "isRoleValid()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload AuthenticationRequestHelper "isRoleValid" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (java_is java_a3 "BasicArrayList"))))))
AuthenticationRequestHelper

