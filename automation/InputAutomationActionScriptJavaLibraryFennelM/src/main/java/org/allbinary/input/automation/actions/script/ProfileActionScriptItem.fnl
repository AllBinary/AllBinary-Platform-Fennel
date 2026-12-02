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
;; package org.allbinary.input.automation.actions.script
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ProfileActionScriptItem {})
(tset package.loaded "org.allbinary.input.automation.actions.script.ProfileActionScriptItem" ProfileActionScriptItem)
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
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var JPopupMenu (java_lazy "javax.swing.JPopupMenu"))
(var JMenuItem (java_lazy "javax.swing.JMenuItem"))
(var DefaultMutableTreeNode (java_lazy "javax.swing.tree.DefaultMutableTreeNode"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ProfileActionScriptItemInterface (require "org.allbinary.input.automation.actions.script.ProfileActionScriptItemInterface"))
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
(set ProfileActionScriptItem.__index ProfileActionScriptItem)
(set ProfileActionScriptItem.className "ProfileActionScriptItem")
(set ProfileActionScriptItem.javaClassName "org.allbinary.input.automation.actions.script.ProfileActionScriptItem")
(setmetatable ProfileActionScriptItem {"__index" DefaultMutableTreeNode})
(set ProfileActionScriptItem.java_implements " ProfileActionScriptItemInterface ActionListener ")
(do
  (set ProfileActionScriptItem.java_interfaces (fn []
      [ProfileActionScriptItemInterface ActionListener])))
(fn ProfileActionScriptItem._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.jPopupMenu nil)
    (do
      (set self.jPopupMenu nil))))
(fn ProfileActionScriptItem._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (ProfileActionScriptItem._new2 self ...)) (= count 1)
    (do
      (ProfileActionScriptItem._new1 self ...))
    (do
      (error (.. "No constructor of ProfileActionScriptItem takes " (.. count " arguments")))
      (values))))
(fn ProfileActionScriptItem.new [...]
  (var self (setmetatable {} ProfileActionScriptItem))
  (ProfileActionScriptItem._jinit self ...)
  self)
(fn ProfileActionScriptItem._new2 [self label node]
  (java_super_init DefaultMutableTreeNode self label)
  (ProfileActionScriptItem._init_fields self)
  (self:init)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Label: ") ((. (require "allbinary_java") "to_string") label)) self self.commonStrings.CONSTRUCTOR)
  self)
(fn ProfileActionScriptItem._new1 [self label]
  (java_super_init DefaultMutableTreeNode self label)
  (ProfileActionScriptItem._init_fields self)
  (self:init)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Label: ") ((. (require "allbinary_java") "to_string") label)) self self.commonStrings.CONSTRUCTOR)
  self)
(fn ProfileActionScriptItem.init [self]
  (self:setJPopupMenu (JPopupMenu.new))
  (var jMenuItemEdit (JMenuItem.new ProfileActionScriptItem.EDIT))
  (var jMenuItemDelete (JMenuItem.new ProfileActionScriptItem.DELETE))
  (jMenuItemEdit:addActionListener self)
  (jMenuItemDelete:addActionListener self)
  (: (self:getJPopupMenu) "add" jMenuItemEdit)
  (: (self:getJPopupMenu) "add" jMenuItemDelete)
  (values))
(java_overload ProfileActionScriptItem "init" 0)
(fn ProfileActionScriptItem.process [self frame]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(do
  (java_overload ProfileActionScriptItem "process" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn ProfileActionScriptItem.getJPopupMenu [self]
  self.jPopupMenu)
(java_overload ProfileActionScriptItem "getJPopupMenu" 0)
(fn ProfileActionScriptItem.showDialog [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(java_overload ProfileActionScriptItem "showDialog" 0)
(fn ProfileActionScriptItem.actionPerformed [self actionEvent]
  (if (rawequal (: (actionEvent:getActionCommand) "compareTo" ProfileActionScriptItem.EDIT) 0)
    (do
      (self:showDialog))))
(do
  (java_overload ProfileActionScriptItem "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ProfileActionScriptItem.setJPopupMenu [self jPopupMenu]
  (set self.jPopupMenu jPopupMenu))
(do
  (java_overload ProfileActionScriptItem "setJPopupMenu" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPopupMenu"))))))
(set ProfileActionScriptItem.EDIT "Edit")
(set ProfileActionScriptItem.DELETE "Delete")
(set ProfileActionScriptItem.NEW_CONDITION "New Condition")
(set ProfileActionScriptItem.NEW_INPUT "New Input")
(set ProfileActionScriptItem.NEW_OUTPUT "New Output")
(set ProfileActionScriptItem.NEW_COLOR_AT "Color At")
(set ProfileActionScriptItem.NEW_TIME_INTERVAL "Time Interval")
(set ProfileActionScriptItem.NEW_ALWAYS "Always On/Off")
(set ProfileActionScriptItem.NEW_KEY_INPUT "Key")
(set ProfileActionScriptItem.NEW_MOUSE_INPUT "Mouse")
(set ProfileActionScriptItem.NEW_JOYSTICK_INPUT "Joystick")
(set ProfileActionScriptItem.NEW_IMAGE_OUTPUT "Image")
ProfileActionScriptItem

