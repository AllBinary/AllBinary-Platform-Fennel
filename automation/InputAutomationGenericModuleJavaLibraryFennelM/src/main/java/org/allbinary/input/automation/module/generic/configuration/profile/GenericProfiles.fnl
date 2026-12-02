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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set GenericProfiles.__index GenericProfiles)
(set GenericProfiles.className "GenericProfiles")
(set GenericProfiles.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles")
(set GenericProfiles.java_implements " DomNodeInterface DomDocumentMappingInterface ")
(do
  (set GenericProfiles.java_interfaces (fn []
      [DomNodeInterface DomDocumentMappingInterface])))
(fn GenericProfiles._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.hashMap nil)
    (do
      (set self.hashMap nil)))
  (if (= self.profilesDefaultListModelHelper nil)
    (do
      (set self.profilesDefaultListModelHelper nil)))
  (if (= self.fileName nil)
    (do
      (set self.fileName nil))))
(fn GenericProfiles._jinit [self fileName]
  (GenericProfiles._init_fields self)
  (set self.fileName fileName)
  (set self.profilesDefaultListModelHelper (DefaultListModelHelper.new))
  (set self.hashMap (: (StdUtil.getInstance) "createHashMap"))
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
      (var document (DomDocumentHelper.create (string.sub data (+ 0 1) (+ endIndex 1))))
      (var nodeList (document:getElementsByTagName GenericProfilesData.NAME))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Number Of Profiles Specified: ") ((. (require "allbinary_java") "to_string") (nodeList:getLength))) self "Contructor")
      (if (not (rawequal nodeList nil))
        (do
          (self:initProfiles (nodeList:item 0)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") GenericProfileActionData.NAME) ((. (require "allbinary_java") "to_string") " Name Node Node Children"))) 0)))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Loaded: ") ((. (require "allbinary_java") "to_string") (self.hashMap:size)))) ((. (require "allbinary_java") "to_string") " Configuration Profile Actions")) self "Contructor"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "No Generic Profile: ") ((. (require "allbinary_java") "to_string") fileName)) self "Contructor")))
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  self)
(fn GenericProfiles.new [...]
  (var self (setmetatable {} GenericProfiles))
  (GenericProfiles._jinit self ...)
  self)
(fn GenericProfiles.initProfiles [self node]
  (var nodeList (node:getChildNodes))
  (for [index 0 (- (nodeList:getLength) 1)]
    (var profileNameNode (nodeList:item index))
    (if (rawequal (: (profileNameNode:getNodeName) "compareTo" GenericProfileData.NAME) 0)
      (do
        (var genericProfile (GenericProfile.new profileNameNode))
        (self.hashMap:put (genericProfile:getName) genericProfile)
        (: (self:getDefaultListModelHelper) "add" (genericProfile:getName))))))
(fn GenericProfiles.getDefaultListModelHelper [self]
  self.profilesDefaultListModelHelper)
(fn GenericProfiles.get [self name]
  (var genericProfile (self.hashMap:get name))
  (if (rawequal genericProfile nil)
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "No Generic Profile Named: ") ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") " availability was: "))) ((. (require "allbinary_java") "to_string") self.hashMap)) self commonStrings.GET)))
  genericProfile)
(fn GenericProfiles.add [self name]
  (self.hashMap:put name (GenericProfile.new name))
  (: (self:getDefaultListModelHelper) "add" name)
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  (self:save)
  (values))
(fn GenericProfiles.remove [self name]
  (self.hashMap:remove name)
  (: (self:getDefaultListModelHelper) "remove" name)
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  (self:save)
  (values))
(fn GenericProfiles.toXmlNode [self document]
  (var node (document:createElement GenericProfilesData.NAME))
  (var set_jf (self.hashMap:keySet))
  (var nameArray (set_jf:toArray))
  (var size (or nameArray.n (length nameArray)))
  (for [index 0 (- size 1)]
    (var genericProfile (self.hashMap:get (. nameArray (+ index 1))))
    (node:appendChild (genericProfile:toXmlNode document)))
  node)
(fn GenericProfiles.toXmlDoc [self]
  (var document (DomDocumentHelper.create))
  (var node (self:toXmlNode document))
  (document:appendChild node)
  document)
(fn GenericProfiles.save [self]
  (var idFile (FileOutputStream.new self.fileName))
  (var idOutData (DataOutputStream.new idFile))
  (var documentString (XmlDocumentHelper.toString (self:toXmlDoc)))
  (idOutData:writeBytes documentString)
  (values))
(set GenericProfiles.DEFAULT_PROFILES_PATH "./modules/configs/profiles/")
(set GenericProfiles.DEFAULT_PROFILE_ACTIONS_PATH (.. ((. (require "allbinary_java") "to_string") GenericProfiles.DEFAULT_PROFILES_PATH) ((. (require "allbinary_java") "to_string") "actions/")))
(set GenericProfiles.DEFAULT_FILE (.. ((. (require "allbinary_java") "to_string") GenericProfiles.DEFAULT_PROFILES_PATH) ((. (require "allbinary_java") "to_string") "profiles.xml")))
GenericProfiles

