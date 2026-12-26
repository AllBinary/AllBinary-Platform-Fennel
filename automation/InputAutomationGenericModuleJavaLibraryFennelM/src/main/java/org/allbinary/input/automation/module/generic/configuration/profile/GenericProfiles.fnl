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
;; package org.allbinary.input.automation.module.generic.configuration.profile
(var GenericProfiles {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles" GenericProfiles)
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
(var DataOutputStream (java_lazy "java.io.DataOutputStream"))
(var File (java_lazy "java.io.File"))
(var FileInputStream (java_lazy "java.io.FileInputStream"))
(var FileOutputStream (java_lazy "java.io.FileOutputStream"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var XmlDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.XmlDocumentHelper"))
(var DomDocumentMappingInterface (java_lazy "org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface"))
(var DefaultListModelHelper (java_lazy "org.allbinary.input.automation.module.DefaultListModelHelper"))
(var GenericProfileActionData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var GenericProfile (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile"))
(var GenericProfileData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData"))
(var GenericProfilesData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfilesData"))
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set GenericProfiles.__index GenericProfiles)
(set GenericProfiles.className "GenericProfiles")
(set GenericProfiles.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles")
(set GenericProfiles.java_implements " DomNodeInterface DomDocumentMappingInterface ")
(do
  (set GenericProfiles.java_interfaces (fn []
      [DomNodeInterface DomDocumentMappingInterface])))
(fn GenericProfiles._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.hashMap_pGenericProfiles nil)
    (do
      (set self.hashMap_pGenericProfiles nil)))
  (if (= self.profilesDefaultListModelHelper_pGenericProfiles nil)
    (do
      (set self.profilesDefaultListModelHelper_pGenericProfiles nil)))
  (if (= self.fileName_pGenericProfiles nil)
    (do
      (set self.fileName_pGenericProfiles nil))))
(fn GenericProfiles._jinit [self fileName]
  (GenericProfiles._init_fields self)
  (set self.fileName_pGenericProfiles fileName)
  (set self.profilesDefaultListModelHelper_pGenericProfiles (DefaultListModelHelper.new))
  (set self.hashMap_pGenericProfiles (: (StdUtil.getInstance) "createHashMap"))
  (if (: (File.new fileName) "isFile")
    (do
      (var bytes (java_typed_array "B" (java_new_array 0 100000)))
      (var idFile (FileInputStream.new fileName))
      (var length_jf (idFile:read bytes))
      (var data ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) bytes))
      (var endIndex (data:lastIndexOf ">"))
      (var document (DomDocumentHelper.create (string.sub data (+ 0 1) (- (band (+ (+ endIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (var nodeList (document:getElementsByTagName GenericProfilesData.NAME))
      (self.logUtil:putF (.. "Number Of Profiles Specified: " ((. (require "allbinary_java") "to_string") (nodeList:getLength))) self "Contructor")
      (if (not (rawequal nodeList nil))
        (do
          (self:initProfiles (nodeList:item 0)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") GenericProfileActionData.NAME) " Name Node Node Children")) 0)))
      (self.logUtil:putF (.. "Loaded: " (.. ((. (require "allbinary_java") "to_string") (self.hashMap_pGenericProfiles:size)) " Configuration Profile Actions")) self "Contructor"))
    (do
      (self.logUtil:putF (.. "No Generic Profile: " ((. (require "allbinary_java") "to_string") fileName)) self "Contructor")))
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  self)
(fn GenericProfiles.new [...]
  (var self (setmetatable {} GenericProfiles))
  (GenericProfiles._jinit self ...)
  self)
(fn GenericProfiles.initProfiles [self node]
  (var nodeList (node:getChildNodes))
  (do
    (var index 0)
    (while (< index (nodeList:getLength))
      (var profileNameNode (nodeList:item index))
      (if (rawequal (or (or (and (< (profileNameNode:getNodeName) GenericProfileData.NAME) (- 1)) (and (> (profileNameNode:getNodeName) GenericProfileData.NAME) 1)) 0) 0)
        (do
          (var genericProfile (GenericProfile.new profileNameNode))
          (self.hashMap_pGenericProfiles:put (genericProfile:getName) genericProfile)
          (: (self:getDefaultListModelHelper) "add" (genericProfile:getName))))
      (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
(fn GenericProfiles.getDefaultListModelHelper [self]
  self.profilesDefaultListModelHelper_pGenericProfiles)
(fn GenericProfiles.get [self name]
  (var genericProfile (self.hashMap_pGenericProfiles:get name))
  (if (rawequal genericProfile nil)
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF (.. "No Generic Profile Named: " (.. ((. (require "allbinary_java") "to_string") name) (.. " availability was: " ((. (require "allbinary_java") "to_string") self.hashMap_pGenericProfiles)))) self commonStrings.GET)))
  genericProfile)
(fn GenericProfiles.add [self name]
  (self.hashMap_pGenericProfiles:put name (GenericProfile.new name))
  (: (self:getDefaultListModelHelper) "add" name)
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  (self:save)
  (values))
(fn GenericProfiles.remove [self name]
  (self.hashMap_pGenericProfiles:remove name)
  (: (self:getDefaultListModelHelper) "remove" name)
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  (self:save)
  (values))
(fn GenericProfiles.toXmlNode [self document]
  (var node (document:createElement GenericProfilesData.NAME))
  (var set_jf (self.hashMap_pGenericProfiles:keySet))
  (var nameArray (set_jf:toArray))
  (var size (or nameArray.n (length nameArray)))
  (for [index 0 (- size 1)]
    (var genericProfile (self.hashMap_pGenericProfiles:get (. nameArray (+ index 1))))
    (node:appendChild (genericProfile:toXmlNode document)))
  node)
(fn GenericProfiles.toXmlDoc [self]
  (var document (DomDocumentHelper.create))
  (var node (self:toXmlNode document))
  (document:appendChild node)
  document)
(fn GenericProfiles.save [self]
  (var idFile (FileOutputStream.new self.fileName_pGenericProfiles))
  (var idOutData (DataOutputStream.new idFile))
  (var documentString (XmlDocumentHelper.toString (self:toXmlDoc)))
  (idOutData:writeBytes documentString)
  (values))
(set GenericProfiles.DEFAULT_PROFILES_PATH "./modules/configs/profiles/")
(set GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH (.. ((. (require "allbinary_java") "to_string") GenericProfiles.DEFAULT_PROFILES_PATH) "actions/"))
(set GenericProfiles.DEFAULT_FILE (.. ((. (require "allbinary_java") "to_string") GenericProfiles.DEFAULT_PROFILES_PATH) "profiles.xml"))
GenericProfiles

