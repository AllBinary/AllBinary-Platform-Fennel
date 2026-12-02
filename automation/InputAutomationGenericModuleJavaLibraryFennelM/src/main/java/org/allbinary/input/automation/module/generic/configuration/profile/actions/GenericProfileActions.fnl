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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GenericProfileActions {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions" GenericProfileActions)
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
(var GenericProfiles (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonDataFileStrings (java_lazy "org.allbinary.logic.io.file.CommonDataFileStrings"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var GenericProfileAction (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction"))
(var GenericProfileActionData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData"))
(var GenericProfileActionsData (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsData"))
(var GenericProfileActionsJPanel (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set GenericProfileActions.__index GenericProfileActions)
(set GenericProfileActions.className "GenericProfileActions")
(set GenericProfileActions.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions")
(set GenericProfileActions.java_implements " DomNodeInterface DomDocumentMappingInterface ")
(do
  (set GenericProfileActions.java_interfaces (fn []
      [DomNodeInterface DomDocumentMappingInterface])))
(fn GenericProfileActions._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonFileStrings (CommonDataFileStrings.getInstance))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.genericProfileActionsJPanel nil)
    (do
      (set self.genericProfileActionsJPanel nil)))
  (if (= self.actionsDefaultListModelHelper nil)
    (do
      (set self.actionsDefaultListModelHelper nil)))
  (if (= self.hashMap nil)
    (do
      (set self.hashMap nil))))
(fn GenericProfileActions._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (GenericProfileActions._new2 self ...)) (= count 3)
    (do
      (GenericProfileActions._new3 self ...))
    (do
      (error (.. "No constructor of GenericProfileActions takes " (.. count " arguments")))
      (values))))
(fn GenericProfileActions.new [...]
  (var self (setmetatable {} GenericProfileActions))
  (GenericProfileActions._jinit self ...)
  self)
(fn GenericProfileActions._new3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActionsJPanel"))) (or (= java_a2 nil) (java_is java_a2 "AbPath"))) (or (= java_a3 nil) (= (type java_a3) "string")))
    (do
      (GenericProfileActions._new3_1 self ...))
    (do
      (GenericProfileActions._new3_2 self ...))))
(fn GenericProfileActions._new2 [self genericProfileActionsJPanel name]
  (GenericProfileActions._init_fields self)
  (self:setName name)
  (self:init genericProfileActionsJPanel)
  (self:load)
  self)
(fn GenericProfileActions._new3_1 [self genericProfileActionsJPanel abPath name]
  (GenericProfileActions._init_fields self)
  (self:setName name)
  (self:init genericProfileActionsJPanel)
  (self:load)
  self)
(fn GenericProfileActions._new3_2 [self genericProfileActionsJPanel fileInputStream name]
  (GenericProfileActions._init_fields self)
  (self:setName name)
  (self:init genericProfileActionsJPanel)
  (self:fileInit fileInputStream)
  self)
(fn GenericProfileActions.init [self genericProfileActionsJPanel]
  (self:setGenericProfileActionsJPanel genericProfileActionsJPanel)
  (set self.actionsDefaultListModelHelper (DefaultListModelHelper.new))
  (self:setHashMap (HashMap.new))
  (values))
(fn GenericProfileActions.save [self]
  (var idFile (FileOutputStream.new (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) ((. (require "allbinary_java") "to_string") (self:getName)))) ((. (require "allbinary_java") "to_string") self.commonFileStrings._XML))))
  (var idOutData (DataOutputStream.new idFile))
  (idOutData:writeBytes (XmlDocumentHelper.toString (self:toXmlDoc)))
  (values))
(fn GenericProfileActions.getFile [self name]
  (var fileName (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) ((. (require "allbinary_java") "to_string") name))) ((. (require "allbinary_java") "to_string") self.commonFileStrings._XML)))
  (File.new fileName))
(fn GenericProfileActions.load [self]
  (var file (self:getFile (self:getName)))
  (if (file:isFile)
    (do
      (var idFile (FileInputStream.new file))
      (self:fileInit idFile))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "No Profile: ") ((. (require "allbinary_java") "to_string") (file:getAbsolutePath))) self "Contructor"))))
(fn GenericProfileActions.fileInit [self fileInputStream]
  (var bytes (java_typed_array "B" (java_new_array 0 100000)))
  (var length_jf (fileInputStream:read bytes))
  (var data ((fn [value]
      (var parts {})
      (for [index 1 (or value.n (length value))]
        (tset parts index (string.char (band (. value index) 0xFF))))
      (table.concat parts)) bytes))
  (var endIndex (data:lastIndexOf ">"))
  (var document (DomDocumentHelper.create (string.sub data (+ 0 1) (+ endIndex 1))))
  (var nameNodeList (document:getElementsByTagName GenericProfileActionsData.NAME))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Number Of Profiles Specified: ") ((. (require "allbinary_java") "to_string") (nameNodeList:getLength))) self "Contructor")
  (for [index 0 (- (nameNodeList:getLength) 1)]
    (var node (nameNodeList:item index))
    (var nodeList (node:getChildNodes))
    (if (not (rawequal nodeList nil))
      (do
        (self:initActions nodeList))
      (do
        (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") GenericProfileActionData.NAME) ((. (require "allbinary_java") "to_string") " Name Node Node Children"))) 0))))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Loaded: ") ((. (require "allbinary_java") "to_string") (: (self:getHashMap) "size")))) ((. (require "allbinary_java") "to_string") " Configuration Profile Action(s)")) self "Contructor")
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  (values))
(fn GenericProfileActions.initActions [self nodeList]
  (for [index 0 (- (nodeList:getLength) 1)]
    (var actionNode (nodeList:item index))
    (if (not (rawequal actionNode nil))
      (do
        (var genericConfigurationProfileAction (GenericProfileAction.new (: (self:getGenericProfileActionsJPanel) "getGenericProfileActionJPanel") actionNode))
        (: (self:getHashMap) "put" (genericConfigurationProfileAction:getName) genericConfigurationProfileAction)
        (: (self:getDefaultListModelHelper) "add" (genericConfigurationProfileAction:getName)))
      (do
        (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") GenericProfileActionData.NAME) ((. (require "allbinary_java") "to_string") " Node Null"))) 0)))))
(fn GenericProfileActions.getDefaultListModelHelper [self]
  self.actionsDefaultListModelHelper)
(fn GenericProfileActions.getAction [self string_]
  (: (self:getHashMap) "get" string_))
(fn GenericProfileActions.add [self name]
  (var genericProfileAction (GenericProfileAction.new name))
  (: (self:getHashMap) "put" (genericProfileAction:getName) genericProfileAction)
  (: (self:getDefaultListModelHelper) "add" (genericProfileAction:getName))
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  (self:save)
  (values))
(fn GenericProfileActions.remove [self name]
  (: (self:getHashMap) "remove" name)
  (: (self:getDefaultListModelHelper) "remove" name)
  (: (self:getDefaultListModelHelper) "initDefaultModelList")
  (self:save)
  (values))
(fn GenericProfileActions.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "HashMap: ") ((. (require "allbinary_java") "to_string") (tostring hashMap))) self "toHashMap()")
  hashMap)
(fn GenericProfileActions.toXmlNode [self document]
  (var node (document:createElement GenericProfileActionsData.NAME))
  (var set_jf (: (self:getHashMap) "keySet"))
  (var actionNameArray (set_jf:toArray))
  (var size (or actionNameArray.n (length actionNameArray)))
  (for [index 0 (- size 1)]
    (var nextActionName (. actionNameArray (+ index 1)))
    (var nextGenericProfileAction (self:getAction nextActionName))
    (node:appendChild (nextGenericProfileAction:toXmlNode document)))
  node)
(fn GenericProfileActions.toXmlDoc [self]
  (var document (DomDocumentHelper.create))
  (var node (self:toXmlNode document))
  (document:appendChild node)
  document)
(fn GenericProfileActions.getGenericProfileActionsJPanel [self]
  self.genericProfileActionsJPanel)
(fn GenericProfileActions.setGenericProfileActionsJPanel [self genericProfileActionsJPanel]
  (set self.genericProfileActionsJPanel genericProfileActionsJPanel))
(fn GenericProfileActions.getHashMap [self]
  self.hashMap)
(fn GenericProfileActions.setHashMap [self hashMap]
  (set self.hashMap hashMap))
(fn GenericProfileActions.getName [self]
  self.name_f)
(fn GenericProfileActions.setName [self name]
  (set self.name_f name))
(set GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH (.. ((. (require "allbinary_java") "to_string") GenericProfiles.DEFAULT_PROFILES_PATH) ((. (require "allbinary_java") "to_string") "actions/")))
GenericProfileActions

