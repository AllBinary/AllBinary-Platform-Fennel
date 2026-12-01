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
(var ParentInventoryTagHelper {})
(tset package.loaded "admin.tags.ParentInventoryTagHelper" ParentInventoryTagHelper)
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
(var Tag (java_lazy "javax.servlet.jsp.tagext.Tag"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var HelperTag (java_lazy "tags.HelperTag"))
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
(fn java_instanceof [object class]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_11) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_11 jf_val_11
    (do
    false)))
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
(set ParentInventoryTagHelper.__index ParentInventoryTagHelper)
(set ParentInventoryTagHelper.className "ParentInventoryTagHelper")
(set ParentInventoryTagHelper.javaClassName "admin.tags.ParentInventoryTagHelper")
(fn ParentInventoryTagHelper._jinit [self]
  self)
(fn ParentInventoryTagHelper.new []
  (ParentInventoryTagHelper._jinit (setmetatable {} ParentInventoryTagHelper)))
(fn ParentInventoryTagHelper.getInstance []
  ParentInventoryTagHelper.instance_f)
(fn ParentInventoryTagHelper.isValid [self tagClass parentTag]
  (if (rawequal parentTag nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Must have parent tag.") 0)) (not (pick-values 1 (java_instanceof parentTag HelperTag)))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Must have at least a ")
      (stringBuffer:append "tags.HelperTag")
      (stringBuffer:append " as parent")
      (stringBuffer:append "and not: ")
      (stringBuffer:append (or (. (getmetatable parentTag) "javaClassName") (. (getmetatable parentTag) "className")))
      (error ((. (require "java.lang.Exception") "new") (tostring stringBuffer)) 0))))
(set ParentInventoryTagHelper.instance_f (ParentInventoryTagHelper.new))
ParentInventoryTagHelper

