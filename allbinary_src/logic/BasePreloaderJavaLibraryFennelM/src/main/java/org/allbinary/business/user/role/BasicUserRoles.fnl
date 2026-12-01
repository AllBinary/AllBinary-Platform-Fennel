;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary.business.user.role
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicUserRoles {})
(tset package.loaded "org.allbinary.business.user.role.BasicUserRoles" BasicUserRoles)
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
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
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
(set BasicUserRoles.__index BasicUserRoles)
(set BasicUserRoles.className "BasicUserRoles")
(set BasicUserRoles.javaClassName "org.allbinary.business.user.role.BasicUserRoles")
(fn BasicUserRoles._init_fields [self]
  (set self.roleVector (BasicArrayListD.new)))
(fn BasicUserRoles._jinit [self]
  (BasicUserRoles._init_fields self)
  self)
(fn BasicUserRoles.new []
  (BasicUserRoles._jinit (setmetatable {} BasicUserRoles)))
(fn BasicUserRoles.getInstance []
  BasicUserRoles.instance_f)
(fn BasicUserRoles.getRole [self role]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var roleVector (self:getAll))
  (var size (roleVector:size))
  (for [index 0 (- size 1) &until jf_ret_17]
    (var userRole (roleVector:get index))
    (if (rawequal (or (or (and (< role (tostring userRole)) (- 1)) (and (> role (tostring userRole)) 1)) 0) 0)
      (do
        (set jf_ret_17 true) (set jf_val_17 userRole))))
  (if jf_ret_17 jf_val_17
    (do
    (error ((. (require "java.lang.Exception") "new") "Unable to get role - Unknown Role") 0)
    (values))))
(fn BasicUserRoles.getAll [self]
  self.roleVector)
(set BasicUserRoles.instance_f (BasicUserRoles.new))
BasicUserRoles

