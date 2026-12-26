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
;; package org.allbinary.business.user.modules.configuration
(var UserConfigurationView {})
(tset package.loaded "org.allbinary.business.user.modules.configuration.UserConfigurationView" UserConfigurationView)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var TimeCreatedView (java_lazy "org.allbinary.business.time.created.TimeCreatedView"))
(var TimeLastModifiedView (java_lazy "org.allbinary.business.time.modified.TimeLastModifiedView"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var UserEmailConfigurationData (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData"))
(var UserEmailConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface"))
(var UserEmailConfigurationView (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var UserConfiguration (java_lazy "org.allbinary.business.user.modules.configuration.UserConfiguration"))
(var UserConfigurationData (java_lazy "org.allbinary.business.user.modules.configuration.UserConfigurationData"))
(var UserConfigurationInterface (java_lazy "org.allbinary.business.user.modules.configuration.UserConfigurationInterface"))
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
(set UserConfigurationView.__index UserConfigurationView)
(set UserConfigurationView.className "UserConfigurationView")
(set UserConfigurationView.javaClassName "org.allbinary.business.user.modules.configuration.UserConfigurationView")
(set UserConfigurationView.java_implements " DomNodeInterface ")
(do
  (set UserConfigurationView.java_interfaces (fn []
      [DomNodeInterface])))
(fn UserConfigurationView._init_fields [self]
  (if (= self.userConfigurationInterface_pUserConfigurationView nil)
    (do
      (set self.userConfigurationInterface_pUserConfigurationView nil))))
(fn UserConfigurationView._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (UserConfigurationView._new1 self ...))
    (do
      (error (.. "No constructor of UserConfigurationView takes " (.. count " arguments")))
      (values))))
(fn UserConfigurationView.new [...]
  (var self (setmetatable {} UserConfigurationView))
  (UserConfigurationView._jinit self ...)
  self)
(fn UserConfigurationView._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
    (do
      (UserConfigurationView._new1_1 self ...))
    (do
      (UserConfigurationView._new1_2 self ...))))
(fn UserConfigurationView._new1_1 [self node]
  (UserConfigurationView._init_fields self)
  (set self.userConfigurationInterface_pUserConfigurationView (UserConfiguration.new))
  (var childNodeList (node:getChildNodes))
  (var emailConfigurationNode (DomSearchHelper.getNode UserEmailConfigurationData.NAME childNodeList))
  (var userEmailConfigurationView (UserEmailConfigurationView.new emailConfigurationNode))
  (var userEmailConfigurationInterface (userEmailConfigurationView:getEmailConfigurationInterface))
  (self.userConfigurationInterface_pUserConfigurationView:setUserEmailConfigurationInterface userEmailConfigurationInterface)
  (var timeCreatedNode (DomSearchHelper.getNode (. (EntryData.getInstance) "TIMECREATED") childNodeList))
  (var timeCreatedView (TimeCreatedView.new timeCreatedNode))
  (self.userConfigurationInterface_pUserConfigurationView:setTimeCreated (timeCreatedView:getTimeCreated))
  (var timeLastModifiedNode (DomSearchHelper.getNode (. (EntryData.getInstance) "LASTMODIFIED") childNodeList))
  (var timeLastModifiedView (TimeLastModifiedView.new timeLastModifiedNode))
  (self.userConfigurationInterface_pUserConfigurationView:setTimeLastModified (timeLastModifiedView:getTimeLastModified))
  self)
(fn UserConfigurationView._new1_2 [self userConfigurationInterface]
  (UserConfigurationView._init_fields self)
  (set self.userConfigurationInterface_pUserConfigurationView userConfigurationInterface)
  self)
(fn UserConfigurationView.getUserConfigurationInterface [self]
  self.userConfigurationInterface_pUserConfigurationView)
(fn UserConfigurationView.toXmlNode [self document]
  (var node (document:createElement UserConfigurationData.NAME))
  (var userEmailConfigurationView (UserEmailConfigurationView.new (self.userConfigurationInterface_pUserConfigurationView:getUserEmailConfigurationInterface)))
  (node:appendChild (userEmailConfigurationView:toXmlNode document))
  (var timeCreatedView (TimeCreatedView.new (self.userConfigurationInterface_pUserConfigurationView:getTimeCreated)))
  (node:appendChild (timeCreatedView:toXmlNode document))
  (var timeLastModifiedView (TimeLastModifiedView.new (self.userConfigurationInterface_pUserConfigurationView:getTimeLastModified)))
  (node:appendChild (timeLastModifiedView:toXmlNode document))
  node)
UserConfigurationView

