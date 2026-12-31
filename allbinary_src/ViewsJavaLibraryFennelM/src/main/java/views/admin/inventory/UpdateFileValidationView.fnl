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
;; package views.admin.inventory
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UpdateFileValidationView {})
(tset package.loaded "views.admin.inventory.UpdateFileValidationView" UpdateFileValidationView)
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
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var BasicItemValidation (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var InventoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var HttpFileUploadUtil (java_lazy "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileData (java_lazy "org.allbinary.logic.io.file.FileData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var InventoryItemView (require "views.admin.inventory.InventoryItemView"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set UpdateFileValidationView.__index UpdateFileValidationView)
(set UpdateFileValidationView.className "UpdateFileValidationView")
(set UpdateFileValidationView.javaClassName "views.admin.inventory.UpdateFileValidationView")
(setmetatable UpdateFileValidationView {"__index" InventoryItemView})
(set UpdateFileValidationView.java_implements " ValidationComponentInterface ")
(do
  (set UpdateFileValidationView.java_interfaces (fn []
      [ValidationComponentInterface])))
(fn UpdateFileValidationView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn UpdateFileValidationView._jinit [self transformInfoInterface]
  (java_super_init InventoryItemView self transformInfoInterface)
  (UpdateFileValidationView._init_fields self)
  self)
(fn UpdateFileValidationView.new [...]
  (var self (setmetatable {} UpdateFileValidationView))
  (UpdateFileValidationView._jinit self ...)
  self)
(fn UpdateFileValidationView.isValid_j0 [self]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_36 false)
      (var jf_pack_36 nil)
      (var command (: (self:getRequestHashMap) "get" GLOBALS2.ADMINCOMMAND))
      (if (or (rawequal command nil) (not (rawequal (or (or (and (< command UpdateFileValidationView.UPDATEPRODUCT) (- 1)) (and (> command UpdateFileValidationView.UPDATEPRODUCT) 1)) 0) 0)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF (.. "Invalid AdminCommand=" ((. (require "allbinary_java") "to_string") command)) self self.commonStrings.IS_VALID)))
          (do
            (values "__jreturn" false)))
        (do
          (if (rawequal (: (BasicItemValidation.new self.itemInterface) "isValid") false)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF "BasicItem is not valid" self self.commonStrings.IS_VALID)))
              (do
                (values "__jreturn" false)))
            (do
              (var storeFrontInterface (StoreFrontFactory.getInstance (: (self:getWeblisketSession) "getStoreName")))
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append (URLGLOBALS.getWebappPath))
              (stringBuffer:append (storeFrontInterface:getCurrentHostNamePath))
              (stringBuffer:append (self.itemInterface:getCategory))
              (var fullCategory ((. (require "allbinary_java") "to_string") stringBuffer))
              (var categoryFile (AbFile.createAbFile fullCategory))
              (if (not (pick-values 1 (categoryFile:isDirectory)))
                (do
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                    (do
                      (self.logUtil:putF (.. "Category Does Not Exist: " ((. (require "allbinary_java") "to_string") fullCategory)) self self.commonStrings.IS_VALID)))
                  (do
                    (values "__jreturn" false)))
                (do
                  (var inventoryEntity (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
                  (if (rawequal (inventoryEntity:getItem (self.itemInterface:getId)) nil)
                    (do
                      (do
                        (values "__jreturn" false)))
                    (do
                      (var anyType (: (self:getRequestHashMap) "get" self.basicItemData.IMAGE))
                      (if (: (HttpFileUploadUtil.getInstance) "isValid" anyType)
                        (do
                          (var fileItem anyType)
                          (var size (fileItem:getSize))
                          (var fileName (fileItem:getName))
                          (HttpFileUploadUtil.log fileItem)
                          (if (rawequal (self:isValid fileName size) false)
                            (do
                              (do
                                (set jf_ret_36 true) (set jf_pack_36 (table.pack "__jreturn" false)))))))
                      (if jf_ret_36 (if jf_pack_36 (table.unpack jf_pack_36 1 jf_pack_36.n))
                        (do
                        (do
                          (values "__jreturn" true)))))))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:put "Exception in validation" self self.commonStrings.IS_VALID e)))
          (set jf_ret_35 true) (set jf_val_35 false)))))
  (if jf_ret_35 jf_val_35
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn UpdateFileValidationView.toValidationInfoDoc [self]
  nil)
(java_overload UpdateFileValidationView "toValidationInfoDoc" 0 nil "")
(fn UpdateFileValidationView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload UpdateFileValidationView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn UpdateFileValidationView.validationInfo_j0 [self]
  (var stringBuffer (StringMaker.new))
  (var command (: (self:getRequestHashMap) "get" GLOBALS2.ADMINCOMMAND))
  (if (or (rawequal command nil) (not (rawequal (or (or (and (< command UpdateFileValidationView.UPDATEPRODUCT) (- 1)) (and (> command UpdateFileValidationView.UPDATEPRODUCT) 1)) 0) 0)))
    (do
      (. (CommonSeps.getInstance) "SPACE"))
    (do
      (stringBuffer:append (: (BasicItemValidation.new self.itemInterface) "validationInfo"))
      (var storeFrontInterface (StoreFrontFactory.getInstance (: (self:getWeblisketSession) "getStoreName")))
      (var fullCategory (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getWebappPath)) (.. ((. (require "allbinary_java") "to_string") (storeFrontInterface:getCurrentHostNamePath)) ((. (require "allbinary_java") "to_string") (self.itemInterface:getCategory)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF (.. "Category: " ((. (require "allbinary_java") "to_string") fullCategory)) self "validationInfo()")))
      (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal (: (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance") "getItem" (self.itemInterface:getId)) nil)
        (do
          (stringBuffer:append "Item does not exist.<br>"))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "MoneyException")
            (do
              (set try_ok true)
              (var e try_error)
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF "Existing Item With MoneyException" self "validationInfo()")))))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (var anyType (: (self:getRequestHashMap) "get" self.basicItemData.IMAGE))
      (if (: (HttpFileUploadUtil.getInstance) "isValid" anyType)
        (do
          (var fileItem anyType)
          (var size (fileItem:getSize))
          (var fileName (fileItem:getName))
          (var fileItemFieldName (fileItem:getFieldName))
          (self:validationInfo stringBuffer fileName fileItemFieldName size)))
      ((. (require "allbinary_java") "to_string") stringBuffer))))
(fn UpdateFileValidationView.isValid_j2 [self fileName size]
  (var jf_ret_43 false)
  (var jf_val_43 nil)
  (var fileData (FileData.getInstance))
  (if (> size fileData.MINIMAGEFILESIZE)
    (do
      (if (< size fileData.MAXIMAGEFILESIZE)
        (do
          (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" fileName fileData.MINLEN fileData.MAXLEN)))
            (do
              (set jf_ret_43 true) (set jf_val_43 false))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "File Size To Large: ")
              (stringBuffer:appendlong size)
              (stringBuffer:append ">")
              (stringBuffer:appendint fileData.MAXIMAGEFILESIZE)
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
          (set jf_ret_43 true) (set jf_val_43 false)))
      (when (not jf_ret_43)
        (self:processImageFiles))))
  (if jf_ret_43 jf_val_43
    (do
    true)))
(fn UpdateFileValidationView.isValid [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:isValid_j0 ...))
    (do
      (if (= count 2)
        (do
          (self:isValid_j2 ...))
        (do
          (var parent (. (getmetatable UpdateFileValidationView) "__index"))
          (if parent.isValid
            (do
              (parent.isValid self ...))
            (do
              (error (.. "No method isValid takes " (.. count " arguments")))
              (values))))))))
(set UpdateFileValidationView.isValid__jdispatcher UpdateFileValidationView.isValid)
(fn UpdateFileValidationView.validationInfo_j4 [self stringBuffer fileName fileItemFieldName size]
  (var fileData (FileData.getInstance))
  (if (> size fileData.MINIMAGEFILESIZE)
    (do
      (if (rawequal (or (or (and (< fileItemFieldName self.basicItemData.IMAGE) (- 1)) (and (> fileItemFieldName self.basicItemData.IMAGE) 1)) 0) 0)
        (do
          (if (< size fileData.MAXIMAGEFILESIZE)
            (do
              (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" fileName fileData.MINLEN fileData.MAXLEN)))
                (do
                  (stringBuffer:append "FileName must be >")
                  (stringBuffer:appendint fileData.MINLEN)
                  (stringBuffer:append "and <")
                  (stringBuffer:appendint fileData.MAXLEN)
                  (stringBuffer:append "<br />"))))
            (do
              (stringBuffer:append "Image File Is Not The Right Size. ")
              (stringBuffer:appendint fileData.MINIMAGEFILESIZE)
              (stringBuffer:append "< > ")
              (stringBuffer:appendint fileData.MAXIMAGEFILESIZE)
              (stringBuffer:append "<br />"))))))))
(fn UpdateFileValidationView.validationInfo [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:validationInfo_j0 ...))
    (do
      (if (= count 4)
        (do
          (self:validationInfo_j4 ...))
        (do
          (var parent (. (getmetatable UpdateFileValidationView) "__index"))
          (if parent.validationInfo
            (do
              (parent.validationInfo self ...))
            (do
              (error (.. "No method validationInfo takes " (.. count " arguments")))
              (values))))))))
(set UpdateFileValidationView.validationInfo__jdispatcher UpdateFileValidationView.validationInfo)
(fn UpdateFileValidationView.getTransformInfoInterface [self]
  ((java_super InventoryItemView "getTransformInfoInterface" 0) self))
(java_overload UpdateFileValidationView "getTransformInfoInterface" 0 nil "")
(set UpdateFileValidationView.UPDATEPRODUCT (. (CommonStrings.getInstance) "UPDATE"))
UpdateFileValidationView

