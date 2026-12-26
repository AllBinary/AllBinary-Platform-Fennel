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
(var DownloadableInventoryItemView {})
(tset package.loaded "views.admin.inventory.download.DownloadableInventoryItemView" DownloadableInventoryItemView)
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
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var HashMap (java_lazy "java.util.HashMap"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var BasicItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemView"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var DownloadableItem (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem"))
(var DownloadableItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var MultipartRequestParams (java_lazy "org.allbinary.logic.communication.http.request.MultipartRequestParams"))
(var RequestMapInterface (java_lazy "org.allbinary.logic.communication.http.request.RequestMapInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbFile (java_lazy "org.allbinary.logic.io.file.AbFile"))
(var FilePathData (java_lazy "org.allbinary.logic.io.file.FilePathData"))
(var FileUtil (java_lazy "org.allbinary.logic.io.file.FileUtil"))
(var ZipFileUtil (java_lazy "org.allbinary.logic.io.file.zip.ZipFileUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var FileItem (java_lazy "org.apache.commons.fileupload.FileItem"))
(var HttpStoreComponentView (require "views.business.context.modules.storefront.HttpStoreComponentView"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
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
(set DownloadableInventoryItemView.__index DownloadableInventoryItemView)
(set DownloadableInventoryItemView.className "DownloadableInventoryItemView")
(set DownloadableInventoryItemView.javaClassName "views.admin.inventory.download.DownloadableInventoryItemView")
(setmetatable DownloadableInventoryItemView {"__index" HttpStoreComponentView})
(set DownloadableInventoryItemView.java_implements " RequestMapInterface ")
(do
  (set DownloadableInventoryItemView.java_interfaces (fn []
      [RequestMapInterface])))
(fn DownloadableInventoryItemView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.request nil)
    (do
      (set self.request nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.itemInterface nil)
    (do
      (set self.itemInterface nil)))
  (if (= self.downloadableItem nil)
    (do
      (set self.downloadableItem nil)))
  (if (= self.requestHashMap nil)
    (do
      (set self.requestHashMap nil))))
(fn DownloadableInventoryItemView._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (DownloadableInventoryItemView._new1 self ...)) (= count 2)
    (do
      (DownloadableInventoryItemView._new2 self ...))
    (do
      (error (.. "No constructor of DownloadableInventoryItemView takes " (.. count " arguments")))
      (values))))
(fn DownloadableInventoryItemView.new [...]
  (var self (setmetatable {} DownloadableInventoryItemView))
  (DownloadableInventoryItemView._jinit self ...)
  self)
(fn DownloadableInventoryItemView._new1 [self transformInfoInterface]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (DownloadableInventoryItemView._init_fields self)
  (set self.request (: (self:getPageContext) "getRequest"))
  (self:getFormData)
  self)
(fn DownloadableInventoryItemView._new2 [self transformInfoInterface empty]
  (java_super_init HttpStoreComponentView self transformInfoInterface)
  (DownloadableInventoryItemView._init_fields self)
  (set self.request (: (self:getPageContext) "getRequest"))
  self)
(fn DownloadableInventoryItemView.getTypeId [self]
  DownloadableInventoryItemView.TYPE_ID)
(java_overload DownloadableInventoryItemView "getTypeId" 0 nil "")
(fn DownloadableInventoryItemView.getFormData [self]
  (self:setRequestHashMap (: (MultipartRequestParams.new self.request) "toHashMap"))
  (set self.id (: (self:getRequestHashMap) "get" self.basicItemData.ID)))
(java_overload DownloadableInventoryItemView "getFormData" 0 nil "")
(fn DownloadableInventoryItemView.addDomNodeInterfaces [self]
  (var vector (BasicArrayListD.new))
  (if (not (rawequal self.downloadableItem nil))
    (do
      (vector:add (DownloadableItemView.new self.downloadableItem))))
  (self:addDomNodeInterface (BasicItemView.new self.itemInterface vector))
  (values))
(java_overload DownloadableInventoryItemView "addDomNodeInterfaces" 0 nil "")
(fn DownloadableInventoryItemView.view [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:addDomNodeInterfaces)
      (do
        (values "__jreturn" ((java_super HttpStoreComponentView "view" 0) self))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEWERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "view()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(java_overload DownloadableInventoryItemView "view" 0 nil "")
(fn DownloadableInventoryItemView.processFile [self fileItem]
  (var fileName (fileItem:getName))
  (var fullPath (self:getItemFilePath))
  (var itemResourceFile (AbFile.createAbFile fullPath))
  (itemResourceFile:mkdir)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append fullPath)
  (stringBuffer:append fileName)
  (self.logUtil:putF (.. "FileName: " ((. (require "allbinary_java") "to_string") fileName)) self "processFile()")
  (var file (AbFile.createAbFile ((. (require "allbinary_java") "to_string") stringBuffer)))
  (self.logUtil:putF (file:getPath) self "processFiles()")
  (file:createNewFile)
  (var byteArray (fileItem:get))
  (: (FileUtil.getInstance) "write" (ByteArrayInputStream.new byteArray) file)
  (values))
(do
  (java_overload DownloadableInventoryItemView "processFile" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FileItem")))) "ClassOrInterfaceType:FileItem"))
(fn DownloadableInventoryItemView.unzip [self fileItem]
  (var fileName (fileItem:getName))
  (var fullPath (self:getItemFilePath))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append fullPath)
  (stringBuffer:append fileName)
  (self.logUtil:putF (.. "FileName: " ((. (require "allbinary_java") "to_string") fileName)) self "unzip()")
  (var file (AbFile.createAbFile ((. (require "allbinary_java") "to_string") stringBuffer)))
  (self.logUtil:putF (file:getPath) self "unzip()")
  (: (ZipFileUtil.getInstance) "unzip" fullPath file fileName)
  (values))
(do
  (java_overload DownloadableInventoryItemView "unzip" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FileItem")))) "ClassOrInterfaceType:FileItem"))
(fn DownloadableInventoryItemView.getItemFilePath [self]
  (var storeFrontInterface (StoreFrontFactory.getInstance (: (self:getWeblisketSession) "getStoreName")))
  (var filePathData (FilePathData.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (URLGLOBALS.getWebappPath))
  (stringBuffer:append (storeFrontInterface:getCurrentHostNamePath))
  (stringBuffer:append (self.itemInterface:getCategory))
  (stringBuffer:appendchar filePathData.SEPARATORCHAR)
  (stringBuffer:append (self.itemInterface:getId))
  (stringBuffer:appendchar filePathData.SEPARATORCHAR)
  (stringBuffer:append (self.downloadableItem:getId))
  (stringBuffer:appendchar filePathData.SEPARATORCHAR)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload DownloadableInventoryItemView "getItemFilePath" 0 nil "")
(fn DownloadableInventoryItemView.setRequestHashMap [self requestHashMap]
  (set self.requestHashMap requestHashMap))
(do
  (java_overload DownloadableInventoryItemView "setRequestHashMap" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HashMap")))) "ClassOrInterfaceType:HashMap"))
(fn DownloadableInventoryItemView.getRequestHashMap [self]
  self.requestHashMap)
(java_overload DownloadableInventoryItemView "getRequestHashMap" 0 nil "")
(fn DownloadableInventoryItemView.getDownloadableItem [self]
  self.downloadableItem)
(java_overload DownloadableInventoryItemView "getDownloadableItem" 0 nil "")
(set DownloadableInventoryItemView.TYPE_ID 11)
DownloadableInventoryItemView

