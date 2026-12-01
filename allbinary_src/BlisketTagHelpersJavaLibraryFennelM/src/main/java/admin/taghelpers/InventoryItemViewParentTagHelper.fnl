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
(var InventoryItemViewParentTagHelper {})
(tset package.loaded "admin.taghelpers.InventoryItemViewParentTagHelper" InventoryItemViewParentTagHelper)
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
(var RequestMapInterface (java_lazy "org.allbinary.logic.communication.http.request.RequestMapInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformInterface (java_lazy "org.allbinary.logic.visual.transform.TransformInterface"))
(var ValidationViewHelper (java_lazy "taghelpers.ValidationViewHelper"))
(var HelperTag (java_lazy "tags.HelperTag"))
(var InventoryItemView (java_lazy "views.admin.inventory.InventoryItemView"))
(var DownloadableInventoryItemView (java_lazy "views.admin.inventory.download.DownloadableInventoryItemView"))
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
(set InventoryItemViewParentTagHelper.__index InventoryItemViewParentTagHelper)
(set InventoryItemViewParentTagHelper.className "InventoryItemViewParentTagHelper")
(set InventoryItemViewParentTagHelper.javaClassName "admin.taghelpers.InventoryItemViewParentTagHelper")
(fn InventoryItemViewParentTagHelper._jinit [self]
  self)
(fn InventoryItemViewParentTagHelper.new []
  (InventoryItemViewParentTagHelper._jinit (setmetatable {} InventoryItemViewParentTagHelper)))
(fn InventoryItemViewParentTagHelper.getInstance []
  InventoryItemViewParentTagHelper.instance_f)
(fn InventoryItemViewParentTagHelper.getInventoryItemView [self inventoryTag]
  (if (not (rawequal inventoryTag nil))
    (do
      (self:checkForValidationViewHelper (inventoryTag:getHelper))
      (var validationViewHelper (inventoryTag:getHelper))
      (var viewObject (validationViewHelper:getViewObject))
      (if (not (rawequal (viewObject:getTypeId) InventoryItemView.TYPE_ID))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Must have ")
          (stringBuffer:append "InventoryItemView and not: ")
          (stringBuffer:append (or (. (getmetatable (inventoryTag:getHelper)) "javaClassName") (. (getmetatable (inventoryTag:getHelper)) "className")))
          (error ((. (require "java.lang.Exception") "new") (tostring stringBuffer)) 0)))
      viewObject)
    (do
      (error ((. (require "java.lang.Exception") "new") "Must have parent tag.") 0)
      (values))))
(fn InventoryItemViewParentTagHelper.getDownloadableInventoryItemView [self inventoryTag]
  (if (not (rawequal inventoryTag nil))
    (do
      (self:checkForValidationViewHelper (inventoryTag:getHelper))
      (var validationViewHelper (inventoryTag:getHelper))
      (var viewObject (validationViewHelper:getViewObject))
      (if (not (rawequal (viewObject:getTypeId) DownloadableInventoryItemView.TYPE_ID))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Must have ")
          (stringBuffer:append "DownloadableInventoryItemView and not: ")
          (stringBuffer:append (or (. (getmetatable (inventoryTag:getHelper)) "javaClassName") (. (getmetatable (inventoryTag:getHelper)) "className")))
          (error ((. (require "java.lang.Exception") "new") (tostring stringBuffer)) 0)))
      viewObject)
    (do
      (error ((. (require "java.lang.Exception") "new") "Must have parent tag.") 0)
      (values))))
(fn InventoryItemViewParentTagHelper.getRequestMapInterface [self inventoryTag]
  (if (not (rawequal inventoryTag nil))
    (do
      (self:checkForValidationViewHelper (inventoryTag:getHelper))
      (var validationViewHelper (inventoryTag:getHelper))
      (var viewObject (validationViewHelper:getViewObject))
      (if (and (not (rawequal (viewObject:getTypeId) InventoryItemView.TYPE_ID)) (not (rawequal (viewObject:getTypeId) DownloadableInventoryItemView.TYPE_ID)))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "Must have ")
          (stringBuffer:append "specific TYPE_ID and not: ")
          (stringBuffer:append (or (. (getmetatable (inventoryTag:getHelper)) "javaClassName") (. (getmetatable (inventoryTag:getHelper)) "className")))
          (error ((. (require "java.lang.Exception") "new") (tostring stringBuffer)) 0)))
      viewObject)
    (do
      (error ((. (require "java.lang.Exception") "new") "Must have parent tag.") 0)
      (values))))
(fn InventoryItemViewParentTagHelper.checkForValidationViewHelper [self helperObject]
  (if (not (pick-values 1 (java_instanceof helperObject ValidationViewHelper)))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Must have ")
      (stringBuffer:append "ValidationViewHelper")
      (stringBuffer:append "and not: ")
      (stringBuffer:append (or (. (getmetatable helperObject) "javaClassName") (. (getmetatable helperObject) "className")))
      (error ((. (require "java.lang.Exception") "new") (tostring stringBuffer)) 0))))
(set InventoryItemViewParentTagHelper.instance_f (InventoryItemViewParentTagHelper.new))
InventoryItemViewParentTagHelper

