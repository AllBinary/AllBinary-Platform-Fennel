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
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_13) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_13 true) (set jf_val_13 true))))))
      (when (not jf_ret_13)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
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
          (stringBuffer:append (or (. ((. (require "allbinary_java") "get_class") (inventoryTag:getHelper)) "javaClassName") (. ((. (require "allbinary_java") "get_class") (inventoryTag:getHelper)) "className")))
          (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)))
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
          (stringBuffer:append (or (. ((. (require "allbinary_java") "get_class") (inventoryTag:getHelper)) "javaClassName") (. ((. (require "allbinary_java") "get_class") (inventoryTag:getHelper)) "className")))
          (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)))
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
          (stringBuffer:append (or (. ((. (require "allbinary_java") "get_class") (inventoryTag:getHelper)) "javaClassName") (. ((. (require "allbinary_java") "get_class") (inventoryTag:getHelper)) "className")))
          (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)))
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
      (stringBuffer:append (or (. ((. (require "allbinary_java") "get_class") helperObject) "javaClassName") (. ((. (require "allbinary_java") "get_class") helperObject) "className")))
      (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0))))
(set InventoryItemViewParentTagHelper.instance_f (InventoryItemViewParentTagHelper.new))
InventoryItemViewParentTagHelper

