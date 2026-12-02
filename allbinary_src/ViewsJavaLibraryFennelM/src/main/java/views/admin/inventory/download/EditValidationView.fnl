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
;; package views.admin.inventory.download
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var EditValidationView {})
(tset package.loaded "views.admin.inventory.download.EditValidationView" EditValidationView)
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
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var DownloadItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData"))
(var DownloadableItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var DownloadItemsEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity"))
(var DownloadItemsEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory"))
(var RequestParams (java_lazy "org.allbinary.logic.communication.http.request.RequestParams"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var DownloadableInventoryItemView (require "views.admin.inventory.download.DownloadableInventoryItemView"))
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
(set EditValidationView.__index EditValidationView)
(set EditValidationView.className "EditValidationView")
(set EditValidationView.javaClassName "views.admin.inventory.download.EditValidationView")
(setmetatable EditValidationView {"__index" DownloadableInventoryItemView})
(set EditValidationView.java_implements " ValidationComponentInterface ")
(do
  (set EditValidationView.java_interfaces (fn []
      [ValidationComponentInterface])))
(fn EditValidationView._init_fields [self]
  (if (= self.downloadItemId nil)
    (do
      (set self.downloadItemId nil))))
(fn EditValidationView._jinit [self transformInfoInterface]
  (java_super_init DownloadableInventoryItemView self transformInfoInterface (. (StringUtil.getInstance) "EMPTY_STRING"))
  (EditValidationView._init_fields self)
  (self:getFormData)
  self)
(fn EditValidationView.new [...]
  (var self (setmetatable {} EditValidationView))
  (EditValidationView._jinit self ...)
  self)
(fn EditValidationView.getFormData [self]
  (var hashMap (: (RequestParams.new self.request) "toHashMap"))
  (if (rawequal hashMap nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "No Request Params Found") 0)))
  (set self.id (hashMap:get self.basicItemData.ID))
  (set self.downloadItemId (hashMap:get DownloadItemData.ID)))
(java_overload EditValidationView "getFormData" 0)
(fn EditValidationView.isValid [self]
  (var jf_ret_32 false)
  (var jf_val_32 nil)
  (if (or (rawequal self.id nil) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" self.id))))
    (do
      false)
    (do
      (set self.itemInterface (: (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance") "getItem" self.id))
      (if (rawequal self.itemInterface nil)
        (do
          false)
        (do
          (var downloadable (math.tointeger (tonumber (self.itemInterface:getDownloads))))
          (if (not (rawequal downloadable 0))
            (do
              (var downloadItemsEntity (: (DownloadItemsEntityFactory.getInstance) "getDownloadItemsEntityInstance"))
              (var vector (downloadItemsEntity:getForItem self.id self.downloadItemId))
              (if (not (rawequal (vector:size) 1))
                (do
                  (set jf_ret_32 true) (set jf_val_32 false)))
              (when (not jf_ret_32)
                (set self.downloadableItem (vector:get 0))))
            (do
              (set jf_ret_32 true) (set jf_val_32 false)))
          (if jf_ret_32 jf_val_32
            (do
            true)))))))
(java_overload EditValidationView "isValid" 0)
(fn EditValidationView.toValidationInfoDoc [self]
  nil)
(java_overload EditValidationView "toValidationInfoDoc" 0)
(fn EditValidationView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload EditValidationView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn EditValidationView.validationInfo [self]
  (var stringBuffer (StringMaker.new))
  (if (or (rawequal self.id nil) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" self.id))))
    (do
      (stringBuffer:append "Id is not valid.<br />")))
  (if (rawequal (: (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance") "getItem" self.id) nil)
    (do
      (stringBuffer:append "Item does not exist.<br />")))
  (var downloadable (math.tointeger (tonumber (self.itemInterface:getDownloads))))
  (if (not (rawequal downloadable 0))
    (do
      (if (rawequal self.downloadableItem nil)
        (do
          (stringBuffer:append "DownloadableItem does not exist for item.<br />"))))
    (do
      (stringBuffer:append "Item should not have DownloadableItem.<br />")))
  (tostring stringBuffer))
(java_overload EditValidationView "validationInfo" 0)
(fn EditValidationView.getTransformInfoInterface [self]
  ((java_super DownloadableInventoryItemView "getTransformInfoInterface" 0) self))
(java_overload EditValidationView "getTransformInfoInterface" 0)
EditValidationView

