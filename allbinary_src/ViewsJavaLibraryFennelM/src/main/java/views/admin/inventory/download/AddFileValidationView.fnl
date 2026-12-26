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
(var AddFileValidationView {})
(tset package.loaded "views.admin.inventory.download.AddFileValidationView" AddFileValidationView)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var BasicItemValidation (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation"))
(var DownloadItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData"))
(var DownloadableItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem"))
(var DownloadableItemValidation (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemValidation"))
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var DownloadableInventoryItemView (require "views.admin.inventory.download.DownloadableInventoryItemView"))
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
(set AddFileValidationView.__index AddFileValidationView)
(set AddFileValidationView.className "AddFileValidationView")
(set AddFileValidationView.javaClassName "views.admin.inventory.download.AddFileValidationView")
(setmetatable AddFileValidationView {"__index" DownloadableInventoryItemView})
(set AddFileValidationView.java_implements " ValidationComponentInterface ")
(do
  (set AddFileValidationView.java_interfaces (fn []
      [ValidationComponentInterface])))
(fn AddFileValidationView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance)))
(fn AddFileValidationView._jinit [self transformInfoInterface]
  (java_super_init DownloadableInventoryItemView self transformInfoInterface)
  (AddFileValidationView._init_fields self)
  self)
(fn AddFileValidationView.new [...]
  (var self (setmetatable {} AddFileValidationView))
  (AddFileValidationView._jinit self ...)
  self)
(fn AddFileValidationView.isValid_j0 [self]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_36 false)
      (var jf_pack_36 nil)
      (var command (: (self:getRequestHashMap) "get" GLOBALS2.ADMINCOMMAND))
      (if (or (: (StringValidationUtil.getInstance) "isEmpty" command) (and (not (rawequal (or (or (and (< command AddFileValidationView.ADDPRODUCT) (- 1)) (and (> command AddFileValidationView.ADDPRODUCT) 1)) 0) 0)) (not (rawequal (or (or (and (< command AddFileValidationView.ADDANOTHERDOWNLOADABLE) (- 1)) (and (> command AddFileValidationView.ADDANOTHERDOWNLOADABLE) 1)) 0) 0))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF (.. "Invalid AdminCommand=" ((. (require "allbinary_java") "to_string") command)) self self.commonStrings.IS_VALID)))
          (do
            (values "__jreturn" false)))
        (do
          (var (try_ok try_error try_value) (pcall (fn []
      (var inventoryEntity (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance"))
      (set self.itemInterface (inventoryEntity:getItem self.id)))))
          (if (not try_ok)
            (do
              (set try_error ((. (require "allbinary_java") "throwable") try_error))
              (if ((. (require "allbinary_java") "catches") try_error "MoneyException")
                (do
                  (set try_ok true)
                  (var e try_error)
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                    (do
                      (self.logUtil:put "Existing Item With MoneyException" self self.commonStrings.IS_VALID e)))))))
          (if (not try_ok)
            (do
              (error try_error 0)))
          (if (rawequal self.itemInterface nil)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF "Item Does Not Exist" self self.commonStrings.IS_VALID)))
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
                  (var fullCategory ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (URLGLOBALS.getWebappPath)) "append" (storeFrontInterface:getCurrentHostNamePath)) "append" (self.itemInterface:getCategory))))
                  (var categoryFile (AbFile.createAbFile fullCategory))
                  (if (not (pick-values 1 (categoryFile:isDirectory)))
                    (do
                      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                        (do
                          (self.logUtil:putF (.. "Category Does Not Exist: " ((. (require "allbinary_java") "to_string") fullCategory)) self self.commonStrings.IS_VALID)))
                      (do
                        (values "__jreturn" false)))
                    (do
                      (var downloadableFileObject (: (self:getRequestHashMap) "get" DownloadItemData.FILE))
                      (if (: (HttpFileUploadUtil.getInstance) "isValid" downloadableFileObject)
                        (do
                          (var fileItem downloadableFileObject)
                          (var fileName (fileItem:getName))
                          (var size (fileItem:getSize))
                          (HttpFileUploadUtil.log fileItem)
                          (if (rawequal (self:isValid fileName size) false)
                            (do
                              (do
                                (set jf_ret_36 true) (set jf_pack_36 (table.pack "__jreturn" false))))
                            (do
                              (self:processFile fileItem)
                              (: (self:getRequestHashMap) "put" DownloadItemData.SIZE ((. (require "java.lang.Long") "toString") size)))))
                        (do
                          (: (self:getRequestHashMap) "remove" DownloadItemData.FILE)))
                      (if jf_ret_36 (if jf_pack_36 (table.unpack jf_pack_36 1 jf_pack_36.n))
                        (do
                        (var licenseFileObject (: (self:getRequestHashMap) "get" DownloadItemData.LICENSE_FILE))
                        (if (: (HttpFileUploadUtil.getInstance) "isValid" licenseFileObject)
                          (do
                            (var fileItem licenseFileObject)
                            (var fileName (fileItem:getName))
                            (var size (fileItem:getSize))
                            (HttpFileUploadUtil.log fileItem)
                            (if (rawequal (self:isValid fileName size) false)
                              nil
                              (do
                                (self:processFile fileItem))))
                          (do
                            (: (self:getRequestHashMap) "remove" DownloadItemData.LICENSE_FILE)))
                        (var extraFilesObject (: (self:getRequestHashMap) "get" DownloadItemData.EXTRA_FILES))
                        (if (: (HttpFileUploadUtil.getInstance) "isValid" extraFilesObject)
                          (do
                            (var fileItem extraFilesObject)
                            (var fileName (fileItem:getName))
                            (var size (fileItem:getSize))
                            (HttpFileUploadUtil.log fileItem)
                            (if (rawequal (self:isValid fileName size) false)
                              nil
                              (do
                                (self:processFile fileItem)
                                (self:unzip fileItem))))
                          (do
                            (: (self:getRequestHashMap) "remove" DownloadItemData.EXTRA_FILES)))
                        (var hashMap (self:getRequestHashMap))
                        (hashMap:put self.basicItemData.ID (self.itemInterface:getId))
                        (var licenseObject (hashMap:get DownloadItemData.LICENSE_FILE))
                        (if (not (rawequal licenseObject nil))
                          (do
                            (hashMap:put DownloadItemData.LICENSE_FILE (: licenseObject "getName")))
                          (do
                            (hashMap:put DownloadItemData.LICENSE_FILE (. (StringUtil.getInstance) "EMPTY_STRING"))))
                        (var fileObject (hashMap:get DownloadItemData.FILE))
                        (if (not (rawequal fileObject nil))
                          (do
                            (hashMap:put DownloadItemData.FILE (: fileObject "getName")))
                          (do
                            (hashMap:put DownloadItemData.FILE (. (StringUtil.getInstance) "EMPTY_STRING"))))
                        (set self.downloadableItem (DownloadableItem.new hashMap))
                        (var downloadableItemValidation (DownloadableItemValidation.new self.downloadableItem))
                        (if (rawequal (downloadableItemValidation:isValid) false)
                          (do
                            (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                              (do
                                (self.logUtil:putF "DownloadableItem is not valid" self self.commonStrings.IS_VALID)))
                            (do
                              (values "__jreturn" false)))
                          (do
                            (do
                              (values "__jreturn" true)))))))))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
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
(fn AddFileValidationView.toValidationInfoDoc [self]
  nil)
(java_overload AddFileValidationView "toValidationInfoDoc" 0 nil "")
(fn AddFileValidationView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload AddFileValidationView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document")))) "ClassOrInterfaceType:Document"))
(fn AddFileValidationView.validationInfo_j0 [self]
  (var jf_ret_42 false)
  (var jf_val_42 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (var command (: (self:getRequestHashMap) "get" GLOBALS2.ADMINCOMMAND))
      (if (or (: (StringValidationUtil.getInstance) "isEmpty" command) (and (not (rawequal (or (or (and (< command AddFileValidationView.ADDPRODUCT) (- 1)) (and (> command AddFileValidationView.ADDPRODUCT) 1)) 0) 0)) (not (rawequal (or (or (and (< command AddFileValidationView.ADDANOTHERDOWNLOADABLE) (- 1)) (and (> command AddFileValidationView.ADDANOTHERDOWNLOADABLE) 1)) 0) 0))))
        (do
          (do
            (values "__jreturn" (. (StringUtil.getInstance) "EMPTY_STRING"))))
        (do
          (if (rawequal self.itemInterface nil)
            (do
              (var ITEM_NOT_FOUND "Item Does Not Exist")
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF ITEM_NOT_FOUND self "validationInfo()")))
              (do
                (values "__jreturn" ITEM_NOT_FOUND)))
            (do
              (var basicItemValidation (BasicItemValidation.new self.itemInterface))
              (if (rawequal (basicItemValidation:isValid) false)
                (do
                  (stringBuffer:append (basicItemValidation:validationInfo))
                  (stringBuffer:append "<br/>")))
              (var storeFrontInterface (StoreFrontFactory.getInstance (: (self:getWeblisketSession) "getStoreName")))
              (var fullCategory ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" (URLGLOBALS.getWebappPath)) "append" (storeFrontInterface:getCurrentHostNamePath)) "append" (self.itemInterface:getCategory))))
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF (.. "Category: " ((. (require "allbinary_java") "to_string") fullCategory)) self "validationInfo()")))
              (var categoryFile (AbFile.createAbFile fullCategory))
              (if (not (pick-values 1 (categoryFile:isDirectory)))
                (do
                  (stringBuffer:append "Category ")
                  (stringBuffer:append (self.itemInterface:getCategory))
                  (stringBuffer:append " does not exist.")
                  (stringBuffer:append "<br />")))
              (var downloadableFileObject (: (self:getRequestHashMap) "get" DownloadItemData.FILE))
              (if (: (HttpFileUploadUtil.getInstance) "isValid" downloadableFileObject)
                (do
                  (var fileItem downloadableFileObject)
                  (var fileName (fileItem:getName))
                  (var size (fileItem:getSize))
                  (self:validationInfo stringBuffer fileName size))
                (do
                  (stringBuffer:append "Download File Missing")
                  (stringBuffer:append "<br/>")))
              (var licenseFileObject (: (self:getRequestHashMap) "get" DownloadItemData.LICENSE_FILE))
              (if (: (HttpFileUploadUtil.getInstance) "isValid" licenseFileObject)
                (do
                  (var fileItem licenseFileObject)
                  (var fileName (fileItem:getName))
                  (var size (fileItem:getSize))
                  (self:validationInfo stringBuffer fileName size)))
              (var extraFilesObject (: (self:getRequestHashMap) "get" DownloadItemData.EXTRA_FILES))
              (if (: (HttpFileUploadUtil.getInstance) "isValid" extraFilesObject)
                (do
                  (var fileItem extraFilesObject)
                  (var fileName (fileItem:getName))
                  (var size (fileItem:getSize))
                  (self:validationInfo stringBuffer fileName size)))
              (if (not (rawequal self.downloadableItem nil))
                (do
                  (var downloadableItemValidation (DownloadableItemValidation.new self.downloadableItem))
                  (if (rawequal (downloadableItemValidation:isValid) false)
                    (do
                      (var log (downloadableItemValidation:validationInfo))
                      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                        (do
                          (self.logUtil:putF log self self.commonStrings.IS_VALID)))
                      (stringBuffer:append log)
                      (stringBuffer:append "<br/>")))))
              (do
                (values "__jreturn" ((. (require "allbinary_java") "to_string") stringBuffer))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
          (set jf_ret_42 true) (set jf_val_42 "Error Getting Validation Info")))))
  (if jf_ret_42 jf_val_42
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn AddFileValidationView.isValid_j2 [self fileName size]
  (var fileData (FileData.getInstance))
  (if (> size fileData.MINDOWNLOADABLEFILESIZE)
    (do
      (if (< size fileData.MAXDOWNLOADABLEFILESIZE)
        (do
          (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" fileName fileData.MINLEN fileData.MAXLEN)))
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (var stringBuffer (StringMaker.new))
                  (stringBuffer:append "File name is not valid: ")
                  (stringBuffer:append fileName)
                  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
              false)
            (do
              true)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "File Size To Large: ")
              (stringBuffer:appendlong size)
              (stringBuffer:append ">")
              (stringBuffer:appendint fileData.MAXDOWNLOADABLEFILESIZE)
              (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
          false)))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "File Size To Small: ")
          (stringBuffer:appendlong size)
          (stringBuffer:append ">")
          (stringBuffer:appendint fileData.MINDOWNLOADABLEFILESIZE)
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self self.commonStrings.IS_VALID)))
      false)))
(fn AddFileValidationView.isValid [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:isValid_j0 ...))
    (do
      (if (= count 2)
        (do
          (self:isValid_j2 ...))
        (do
          (var parent (. (getmetatable AddFileValidationView) "__index"))
          (if parent.isValid
            (do
              (parent.isValid self ...))
            (do
              (error (.. "No method isValid takes " (.. count " arguments")))
              (values))))))))
(set AddFileValidationView.isValid__jdispatcher AddFileValidationView.isValid)
(fn AddFileValidationView.validationInfo_j3 [self stringBuffer fileName size]
  (var fileData (FileData.getInstance))
  (if (> size fileData.MINDOWNLOADABLEFILESIZE)
    (do
      (if (< size fileData.MAXDOWNLOADABLEFILESIZE)
        (do
          (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" fileName fileData.MINLEN fileData.MAXLEN)))
            (do
              (stringBuffer:append "File Name must be more than ")
              (stringBuffer:appendint fileData.MINLEN)
              (stringBuffer:append " and less than ")
              (stringBuffer:appendint fileData.MAXLEN)
              (stringBuffer:append " characters in length: ")
              (stringBuffer:append fileName)
              (stringBuffer:append "<br/>"))))
        (do
          (stringBuffer:append "File Is Not The Right Size. ")
          (stringBuffer:appendint fileData.MINDOWNLOADABLEFILESIZE)
          (stringBuffer:append "< >")
          (stringBuffer:appendint fileData.MAXDOWNLOADABLEFILESIZE)
          (stringBuffer:append "<br/>"))))))
(fn AddFileValidationView.validationInfo [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:validationInfo_j0 ...))
    (do
      (if (= count 3)
        (do
          (self:validationInfo_j3 ...))
        (do
          (var parent (. (getmetatable AddFileValidationView) "__index"))
          (if parent.validationInfo
            (do
              (parent.validationInfo self ...))
            (do
              (error (.. "No method validationInfo takes " (.. count " arguments")))
              (values))))))))
(set AddFileValidationView.validationInfo__jdispatcher AddFileValidationView.validationInfo)
(fn AddFileValidationView.getTransformInfoInterface [self]
  ((java_super DownloadableInventoryItemView "getTransformInfoInterface" 0) self))
(java_overload AddFileValidationView "getTransformInfoInterface" 0 nil "")
(set AddFileValidationView.ADDPRODUCT "Finish")
(set AddFileValidationView.ADDANOTHERDOWNLOADABLE "Add Another")
AddFileValidationView

