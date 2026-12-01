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
;; package org.allbinary.business.user
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var NewUserFactory {})
(tset package.loaded "org.allbinary.business.user.NewUserFactory" NewUserFactory)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var User (java_lazy "org.allbinary.business.user.modules.User"))
(var UserRoleData (java_lazy "org.allbinary.business.user.role.UserRoleData"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CreateUserFactory (java_lazy "org.allbinary.business.user.CreateUserFactory"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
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
(set NewUserFactory.__index NewUserFactory)
(set NewUserFactory.className "NewUserFactory")
(set NewUserFactory.javaClassName "org.allbinary.business.user.NewUserFactory")
(fn NewUserFactory._jinit [self]
  self)
(fn NewUserFactory.new [...]
  (var self (setmetatable {} NewUserFactory))
  (NewUserFactory._jinit self ...)
  self)
(fn NewUserFactory.getInstance_j0 []
  (User.new))
(fn NewUserFactory.getInstance_j1 [transformInfoInterface]
  (var httpTransformInfoInterface transformInfoInterface)
  (var httpServletRequest (: (httpTransformInfoInterface:getPageContext) "getRequest"))
  (var hashMap (: (RequestParams.new httpServletRequest) "toHashMap"))
  (var role (: (httpTransformInfoInterface:getPropertiesHashMap) "get" (tostring UserRoleData.NAME)))
  (hashMap:put (tostring UserRoleData.NAME) role)
  (CreateUserFactory.getInstance hashMap))
(fn NewUserFactory.getInstance_j2 [httpServletRequest propertiesHashMap]
  (if (not (rawequal propertiesHashMap nil))
    (do
      (var requestHashMap (: (RequestParams.new httpServletRequest) "toHashMap"))
      (var roleString (propertiesHashMap:get (tostring UserRoleData.NAME)))
      (requestHashMap:put (tostring UserRoleData.NAME) roleString)
      (CreateUserFactory.getInstance requestHashMap))
    (do
      (error ((. (require "java.lang.Exception") "new") "Null HashMap") 0)
      (values))))
(fn NewUserFactory.getInstance [...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (NewUserFactory.getInstance_j0 ...))
    (do
      (if (= count 1)
        (do
          (NewUserFactory.getInstance_j1 ...))
        (do
          (if (= count 2)
            (do
              (NewUserFactory.getInstance_j2 ...))
            (do
              (error (.. "No method getInstance takes " (.. count " arguments")))
              (values))))))))
(set NewUserFactory.getInstance__jdispatcher NewUserFactory.getInstance)
NewUserFactory

