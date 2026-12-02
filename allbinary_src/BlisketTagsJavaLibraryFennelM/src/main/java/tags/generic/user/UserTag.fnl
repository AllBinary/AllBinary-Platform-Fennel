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
;; package tags.generic.user
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UserTag {})
(tset package.loaded "tags.generic.user.UserTag" UserTag)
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
(var JspTagException (java_lazy "javax.servlet.jsp.JspTagException"))
(var UserRoleData (java_lazy "org.allbinary.business.user.role.UserRoleData"))
(var AbResponseHandler (java_lazy "org.allbinary.logic.communication.http.request.AbResponseHandler"))
(var StoreValidationTransformTag (require "tags.StoreValidationTransformTag"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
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
(fn java_super [class name count]
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
    (do
    (. class name))))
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
(set UserTag.__index UserTag)
(set UserTag.className "UserTag")
(set UserTag.javaClassName "tags.generic.user.UserTag")
(setmetatable UserTag {"__index" StoreValidationTransformTag})
(fn UserTag._init_fields [self]
  (if (= self.role nil)
    (do
      (set self.role nil))))
(fn UserTag._jinit [self]
  (java_super_init StoreValidationTransformTag self)
  (UserTag._init_fields self)
  self)
(fn UserTag.new [...]
  (var self (setmetatable {} UserTag))
  (UserTag._jinit self ...)
  self)
(fn UserTag.setRole [self value]
  (set self.role value)
  (: (self:getPropertiesHashMap) "put" UserRoleData.NAME self.role)
  (values))
(do
  (java_overload UserTag "setRole" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn UserTag.doStartTag [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal (self:getCommand) nil))
        (do
          (if (rawequal (: (self:getCommand) "compareTo" (+ GLOBALS2.EDIT GLOBALS2.EDIT)) 0)
            (do
              (self:setName "Edit Session Validation User View - i.e. User Profile Edit")
              (self:setObjectFile "views.generic.user.EditValidationView")))
          (if (rawequal (: (self:getCommand) "compareTo" GLOBALS2.NEW) 0)
            (do
              (self:setName "New User View")
              (self:setObjectFile "views.generic.user.NewUserView")) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.INSERT) 0)
            (do
              (self:setName "Add Validation User View")
              (self:setObjectFile "views.generic.user.AddValidationUserView")) (rawequal (: (self:getCommand) "compareTo" GLOBALS2.VIEW) 0)
            (do
              (self:setName "Validation User View")
              (self:setObjectFile "views.generic.user.ViewValidationUserView")) (rawequal (: (self:getCommand) "compareTo" GLOBALS2.EDIT) 0)
            (do
              (self:setName "Validation User View")
              (self:setObjectFile "views.generic.user.EditValidationUserView")) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.UPDATE) 0)
            (do
              (self:setName "Update Validation User View")
              (self:setObjectFile "views.generic.user.UpdateValidationUserView")) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.DELETE) 0)
            (do
              (self:setName "Delete Validation User View")
              (self:setObjectFile "views.generic.user.DeleteValidationUserView")) (rawequal (: (self:getCommand) "compareTo" GLOBALS2.BACKUP) 0)
            (do
              (error ((. (require "java.lang.Exception") "new") "View not implemented") 0)) (rawequal (: (self:getCommand) "compareTo" GLOBALS2.RESTORE) 0)
            (do
              (error ((. (require "java.lang.Exception") "new") "View not implemented") 0)) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.DROP) 0)
            (do
              (error ((. (require "java.lang.Exception") "new") "View not implemented") 0)) (rawequal (: (self:getCommand) "compareTo" self.commonStrings.CREATE) 0)
            (do
              (error ((. (require "java.lang.Exception") "new") "View not implemented") 0))
            (do
              (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No Such View Command: ") ((. (require "allbinary_java") "to_string") (self:getCommand)))) 0)))
          (do
            (values "__jreturn" ((java_super StoreValidationTransformTag "doStartTag" 0) self))))
        (do
          (error ((. (require "java.lang.Exception") "new") "Command Null") 0)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (AbResponseHandler.sendJspTagRedirect self.pageContext e)
      self.SKIP_BODY)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(java_overload UserTag "doStartTag" 0)
UserTag

