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
(var UserConfiguration {})
(tset package.loaded "org.allbinary.business.user.modules.configuration.UserConfiguration" UserConfiguration)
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
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var TimeCreated (java_lazy "org.allbinary.business.time.created.TimeCreated"))
(var TimeLastModified (java_lazy "org.allbinary.business.time.modified.TimeLastModified"))
(var UserEmailConfiguration (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration"))
(var UserEmailConfigurationInterface (java_lazy "org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface"))
(var UserConfigurationInterface (require "org.allbinary.business.user.modules.configuration.UserConfigurationInterface"))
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
(set UserConfiguration.__index UserConfiguration)
(set UserConfiguration.className "UserConfiguration")
(set UserConfiguration.javaClassName "org.allbinary.business.user.modules.configuration.UserConfiguration")
(set UserConfiguration.java_implements " UserConfigurationInterface ")
(do
  (set UserConfiguration.java_interfaces (fn []
      [UserConfigurationInterface])))
(fn UserConfiguration._init_fields [self]
  (if (= self.userEmailConfigurationInterface nil)
    (do
      (set self.userEmailConfigurationInterface nil)))
  (if (= self.timeCreated nil)
    (do
      (set self.timeCreated nil)))
  (if (= self.timeLastModified nil)
    (do
      (set self.timeLastModified nil))))
(fn UserConfiguration._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (UserConfiguration._new0 self ...)) (= count 1)
    (do
      (UserConfiguration._new1 self ...))
    (do
      (error (.. "No constructor of UserConfiguration takes " (.. count " arguments")))
      (values))))
(fn UserConfiguration.new [...]
  (var self (setmetatable {} UserConfiguration))
  (UserConfiguration._jinit self ...)
  self)
(fn UserConfiguration._new0 [self]
  (UserConfiguration._init_fields self)
  (set self.userEmailConfigurationInterface (UserEmailConfiguration.new))
  (set self.timeCreated (TimeCreated.new 0))
  (set self.timeLastModified (TimeLastModified.new 0))
  self)
(fn UserConfiguration._new1 [self hashMap]
  (UserConfiguration._init_fields self)
  (set self.userEmailConfigurationInterface (UserEmailConfiguration.new hashMap))
  (set self.timeCreated (TimeCreated.new (hashMap:get (. (EntryData.getInstance) "TIMECREATED"))))
  (set self.timeLastModified (TimeLastModified.new (hashMap:get (. (EntryData.getInstance) "LASTMODIFIED"))))
  self)
(fn UserConfiguration.getUserEmailConfigurationInterface [self]
  self.userEmailConfigurationInterface)
(fn UserConfiguration.setUserEmailConfigurationInterface [self userEmailConfigurationInterface]
  (set self.userEmailConfigurationInterface userEmailConfigurationInterface))
(fn UserConfiguration.getTimeCreated [self]
  self.timeCreated)
(fn UserConfiguration.getTimeLastModified [self]
  self.timeLastModified)
(fn UserConfiguration.setTimeCreated [self timeCreated]
  (set self.timeCreated timeCreated))
(fn UserConfiguration.setTimeLastModified [self timeLastModified]
  (set self.timeLastModified timeLastModified))
UserConfiguration

