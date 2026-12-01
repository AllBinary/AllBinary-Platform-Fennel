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
;; package org.allbinary.business.user.username
(var UserName {})
(tset package.loaded "org.allbinary.business.user.username.UserName" UserName)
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
(var UserData (java_lazy "org.allbinary.business.user.UserData"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set UserName.__index UserName)
(set UserName.className "UserName")
(set UserName.javaClassName "org.allbinary.business.user.username.UserName")
(fn UserName._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.userName nil)
    (do
      (set self.userName nil))))
(fn UserName._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (UserName._new0 self ...)) (= count 1)
    (do
      (UserName._new1 self ...))
    (do
      (error (.. "No constructor of UserName takes " (.. count " arguments")))
      (values))))
(fn UserName.new [...]
  (var self (setmetatable {} UserName))
  (UserName._jinit self ...)
  self)
(fn UserName.getInstance []
  UserName.instance_f)
(fn UserName._new0 [self]
  (UserName._init_fields self)
  self)
(fn UserName._new1 [self hashMap]
  (UserName._init_fields self)
  (set self.userName (hashMap:get UserData.USERNAME))
  self)
(fn UserName.isValid_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (self:isValid self.userName))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to validate form" self "isUserNameValid()" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn UserName.get [self]
  self.userName)
(fn UserName.isValid_j1 [self aUserName]
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var booleanFactory (BooleanFactory.getInstance))
      (var valid booleanFactory.TRUE)
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATION"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "UserName: ") ((. (require "allbinary_java") "to_string") aUserName)) self commonStrings.IS_VALID)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" aUserName 5 UserData.MAXLEN)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VALIDATION"))
            (do
              (self.logUtil:putF "UserName is invalid" self commonStrings.IS_VALID)))
          (set valid booleanFactory.FALSE)))
      (do
        (values "__jreturn" valid)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SQLTAGSERROR"))
        (do
          (self.logUtil:put "Failed to validate form" self commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn UserName.isValid [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:isValid_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:isValid_j1 ...))
        (do
          (error (.. "No method isValid takes " (.. count " arguments")))
          (values))))))
(set UserName.isValid__jdispatcher UserName.isValid)
(fn UserName.getValidationInfo [aUserName]
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" aUserName 5 UserData.MAXLEN)))
    (do
      "Please enter a User Name with more than 5 characters.<br/>")
    (do
      (. (StringUtil.getInstance) "EMPTY_STRING"))))
(set UserName.instance_f (UserName.new))
UserName

