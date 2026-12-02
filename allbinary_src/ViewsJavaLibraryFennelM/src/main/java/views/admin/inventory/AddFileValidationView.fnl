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
(var AddFileValidationView {})
(tset package.loaded "views.admin.inventory.AddFileValidationView" AddFileValidationView)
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
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var BasicItemValidation (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemValidation"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var InventoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var HttpFileUploadUtil (java_lazy "org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil"))
(var UploadMediaSingleton (java_lazy "org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ValidationComponentInterface (java_lazy "org.allbinary.logic.control.validate.ValidationComponentInterface"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FileData (java_lazy "org.allbinary.logic.io.file.FileData"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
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
(set AddFileValidationView.__index AddFileValidationView)
(set AddFileValidationView.className "AddFileValidationView")
(set AddFileValidationView.javaClassName "views.admin.inventory.AddFileValidationView")
(setmetatable AddFileValidationView {"__index" InventoryItemView})
(set AddFileValidationView.java_implements " ValidationComponentInterface ")
(do
  (set AddFileValidationView.java_interfaces (fn []
      [ValidationComponentInterface])))
(fn AddFileValidationView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance)))
(fn AddFileValidationView._jinit [self transformInfoInterface]
  (java_super_init InventoryItemView self transformInfoInterface)
  (AddFileValidationView._init_fields self)
  self)
(fn AddFileValidationView.new [...]
  (var self (setmetatable {} AddFileValidationView))
  (AddFileValidationView._jinit self ...)
  self)
(fn AddFileValidationView.isValid_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var jf_ret_27 false)
      (var jf_pack_27 nil)
      (var command (: (self:getRequestHashMap) "get" GLOBALS2.ADMINCOMMAND))
      (if (or (: (StringValidationUtil.getInstance) "isEmpty" command) (and (not (rawequal (or (or (and (< command AddFileValidationView.ADDPRODUCT) (- 1)) (and (> command AddFileValidationView.ADDPRODUCT) 1)) 0) 0)) (not (rawequal (or (or (and (< command AddFileValidationView.NEXTSTEP) (- 1)) (and (> command AddFileValidationView.NEXTSTEP) 1)) 0) 0))))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "Invalid AdminCommand: ")
              (stringBuffer:append command)
              (stringBuffer:append " must be: ")
              (stringBuffer:append AddFileValidationView.ADDPRODUCT)
              (stringBuffer:append " or ")
              (stringBuffer:append AddFileValidationView.NEXTSTEP)
              (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.IS_VALID)))
          (do
            (values "__jreturn" false)))
        (do
          (var basicItemValidation (BasicItemValidation.new self.itemInterface))
          (if (rawequal (basicItemValidation:isValid) false)
            (do
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF (basicItemValidation:validationInfo) self self.commonStrings.IS_VALID)))
              (do
                (values "__jreturn" false)))
            (do
              (var storeFrontInterface (StoreFrontFactory.getInstance (: (self:getWeblisketSession) "getStoreName")))
              (self.itemInterface:setCategory (+ (storeFrontInterface:getCategoryPath) (self.itemInterface:getCategory)))
              (var fullCategory (tostring (: (: (: (StringMaker.new) "append" (URLGLOBALS.getWebappPath)) "append" (storeFrontInterface:getCurrentHostNamePath)) "append" (self.itemInterface:getCategory))))
              (var categoryFile (AbFile.createAbFile fullCategory))
              (if (not (pick-values 1 (categoryFile:isDirectory)))
                (do
                  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                    (do
                      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Category Does Not Exist: ") ((. (require "allbinary_java") "to_string") fullCategory)) self self.commonStrings.IS_VALID)))
                  (do
                    (values "__jreturn" false)))
                (do
                  (if (not (rawequal (: (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance") "getItem" (self.itemInterface:getId)) nil))
                    (do
                      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                        (do
                          (self.logUtil:putF "Item Already Exists" self self.commonStrings.IS_VALID)))
                      (do
                        (values "__jreturn" false)))
                    (do
                      (var imageFileItemObject (: (self:getRequestHashMap) "get" self.basicItemData.IMAGE))
                      (if (: (HttpFileUploadUtil.getInstance) "isValid" imageFileItemObject)
                        (do
                          (var fileItem imageFileItemObject)
                          (var fileName (fileItem:getName))
                          (var size (fileItem:getSize))
                          (HttpFileUploadUtil.log fileItem)
                          (if (rawequal (self:isValid fileName size) false)
                            (do
                              (do
                                (set jf_ret_27 true) (set jf_pack_27 (table.pack "__jreturn" false)))))))
                      (if jf_ret_27 (if jf_pack_27 (table.unpack jf_pack_27 1 jf_pack_27.n))
                        (do
                        (do
                          (values "__jreturn" true)))))))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Exception in validation" self self.commonStrings.IS_VALID e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AddFileValidationView.toValidationInfoDoc [self]
  nil)
(java_overload AddFileValidationView "toValidationInfoDoc" 0)
(fn AddFileValidationView.toValidationInfoNode [self document]
  nil)
(do
  (java_overload AddFileValidationView "toValidationInfoNode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Document"))))))
(fn AddFileValidationView.validationInfo_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var stringBuffer (StringMaker.new))
      (var command (: (self:getRequestHashMap) "get" GLOBALS2.ADMINCOMMAND))
      (if (or (: (StringValidationUtil.getInstance) "isEmpty" command) (and (not (rawequal (or (or (and (< command AddFileValidationView.ADDPRODUCT) (- 1)) (and (> command AddFileValidationView.ADDPRODUCT) 1)) 0) 0)) (not (rawequal (or (or (and (< command AddFileValidationView.NEXTSTEP) (- 1)) (and (> command AddFileValidationView.NEXTSTEP) 1)) 0) 0))))
        (do
          (do
            (values "__jreturn" (. (StringUtil.getInstance) "EMPTY_STRING"))))
        (do
          (var basicItemValidation (BasicItemValidation.new self.itemInterface))
          (if (rawequal (basicItemValidation:isValid) false)
            (do
              (stringBuffer:append (basicItemValidation:validationInfo))
              (stringBuffer:append "<br/>")))
          (var storeFrontInterface (StoreFrontFactory.getInstance (: (self:getWeblisketSession) "getStoreName")))
          (var fullCategory (tostring (: (: (: (StringMaker.new) "append" (URLGLOBALS.getWebappPath)) "append" (storeFrontInterface:getCurrentHostNamePath)) "append" (self.itemInterface:getCategory))))
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Category: ") ((. (require "allbinary_java") "to_string") fullCategory)) self "validationInfo()")))
          (var categoryFile (AbFile.createAbFile fullCategory))
          (if (not (pick-values 1 (categoryFile:isDirectory)))
            (do
              (stringBuffer:append "Category ")
              (stringBuffer:append (self.itemInterface:getCategory))
              (stringBuffer:append " does not exist.<br />")))
          (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal (: (: (InventoryEntityFactory.getInstance) "getInventoryEntityInstance") "getItem" (self.itemInterface:getId)) nil))
        (do
          (stringBuffer:append "Id is already in use. Refresh the page for a valid id.<br/>"))))))
          (if (not try_ok)
            (do
              (var e try_error)
              (if (not= (type e) "table")
                (do
                  (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
              (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
                (do
                  (self.logUtil:putF "Existing Item With MoneyException" self "validationInfo()")))))
          (var anyType (: (self:getRequestHashMap) "get" self.basicItemData.IMAGE))
          (if (: (HttpFileUploadUtil.getInstance) "isValid" anyType)
            (do
              (var fileItem anyType)
              (var fileName (fileItem:getName))
              (var fileItemFieldName (fileItem:getFieldName))
              (var size (fileItem:getSize))
              (self:validationInfo stringBuffer fileName fileItemFieldName size)))
          (do
            (values "__jreturn" (tostring stringBuffer))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
        (do
          (self.logUtil:put "Failed to generate validation error info" self "validationInfo()" e)))
      "Error Getting Validation Info")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn AddFileValidationView.isValid_j2 [self fileName size]
  (var jf_ret_35 false)
  (var jf_val_35 nil)
  (var fileData (FileData.getInstance))
  (if (> size fileData.MINIMAGEFILESIZE)
    (do
      (if (< size fileData.MAXIMAGEFILESIZE)
        (do
          (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isValidRequired" fileName fileData.MINLEN fileData.MAXLEN)))
            (do
              (set jf_ret_35 true) (set jf_val_35 false))
            (do
              (var pathData (AbPathData.getInstance))
              (var extension (pathData:getExtension fileName))
              (var uploadMedia (UploadMediaSingleton.getInstance))
              (if (and (not (pick-values 1 (uploadMedia:isWriterSupported extension))) (not (pick-values 1 (uploadMedia:isReaderSupported extension))))
                (do
                  (set jf_ret_35 true) (set jf_val_35 false)))))
          (if jf_ret_35 jf_val_35
            (do
            (self:processImageFiles)
            true)))
        (do
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
            (do
              (var stringBuffer (StringMaker.new))
              (stringBuffer:append "File Size To Large: ")
              (stringBuffer:appendlong size)
              (stringBuffer:append ">")
              (stringBuffer:appendint (java_int fileData.MAXIMAGEFILESIZE))
              (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.IS_VALID)))
          false)))
    (do
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (var stringBuffer (StringMaker.new))
          (stringBuffer:append "File Size To Small: ")
          (stringBuffer:appendlong size)
          (stringBuffer:append ">")
          (stringBuffer:appendint (java_int fileData.MINIMAGEFILESIZE))
          (self.logUtil:putF (tostring stringBuffer) self self.commonStrings.IS_VALID)))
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
(fn AddFileValidationView.validationInfo_j4 [self stringBuffer fileName fileItemFieldName size]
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
                  (stringBuffer:appendint (java_int fileData.MINLEN))
                  (stringBuffer:append " and <")
                  (stringBuffer:appendint (java_int fileData.MAXLEN))
                  (stringBuffer:append "<br/>"))
                (do
                  (var pathData (AbPathData.getInstance))
                  (var extension (pathData:getExtension fileName))
                  (var uploadMedia (UploadMediaSingleton.getInstance))
                  (if (and (not (pick-values 1 (uploadMedia:isWriterSupported extension))) (not (pick-values 1 (uploadMedia:isReaderSupported extension))))
                    (do
                      (stringBuffer:append "Image type: ")
                      (stringBuffer:append extension)
                      (stringBuffer:append " not supported.<br />"))))))
            (do
              (stringBuffer:append "Image File Is To Large. ")
              (stringBuffer:appendint (java_int fileData.MINIMAGEFILESIZE))
              (stringBuffer:append " < > ")
              (stringBuffer:appendint (java_int fileData.MAXIMAGEFILESIZE))
              (stringBuffer:append "<br/>"))))))
    (do
      (stringBuffer:append "Image File Is To Small. ")
      (stringBuffer:appendint (java_int fileData.MINIMAGEFILESIZE))
      (stringBuffer:append " < > ")
      (stringBuffer:appendint (java_int fileData.MAXIMAGEFILESIZE))
      (stringBuffer:append "<br/>"))))
(fn AddFileValidationView.validationInfo [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:validationInfo_j0 ...))
    (do
      (if (= count 4)
        (do
          (self:validationInfo_j4 ...))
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
  ((java_super InventoryItemView "getTransformInfoInterface" 0) self))
(java_overload AddFileValidationView "getTransformInfoInterface" 0)
(set AddFileValidationView.ADDPRODUCT "Add Product")
(set AddFileValidationView.NEXTSTEP (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "NEXT")) ((. (require "allbinary_java") "to_string") " Step")))
AddFileValidationView

