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
;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
(var ActionScriptItemJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel" ActionScriptItemJPanel)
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
(var Dimension (java_lazy "java.awt.Dimension"))
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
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
(set ActionScriptItemJPanel.__index ActionScriptItemJPanel)
(set ActionScriptItemJPanel.className "ActionScriptItemJPanel")
(set ActionScriptItemJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel")
(setmetatable ActionScriptItemJPanel {"__index" JPanel})
(fn ActionScriptItemJPanel._init_fields [self]
  (if (= self.childActionScriptConditionJPanel nil)
    (do
      (set self.childActionScriptConditionJPanel nil)))
  (if (= self.newActionScriptConditionJPanel nil)
    (do
      (set self.newActionScriptConditionJPanel nil)))
  (if (= self.newActionScriptInputJPanel nil)
    (do
      (set self.newActionScriptInputJPanel nil)))
  (if (= self.removeJPanel nil)
    (do
      (set self.removeJPanel nil)))
  (if (= self.scriptItemJPanel nil)
    (do
      (set self.scriptItemJPanel nil))))
(fn ActionScriptItemJPanel._jinit [self]
  (java_super_init JPanel self)
  (ActionScriptItemJPanel._init_fields self)
  (self:initComponents)
  self)
(fn ActionScriptItemJPanel.new [...]
  (var self (setmetatable {} ActionScriptItemJPanel))
  (ActionScriptItemJPanel._jinit self ...)
  self)
(fn ActionScriptItemJPanel.getNewActionScriptInputJPanel [self]
  self.newActionScriptInputJPanel)
(java_overload ActionScriptItemJPanel "getNewActionScriptInputJPanel" 0)
(fn ActionScriptItemJPanel.setNewActionScriptInputJPanel [self newActionScriptInputJPanel]
  (set self.newActionScriptInputJPanel newActionScriptInputJPanel))
(do
  (java_overload ActionScriptItemJPanel "setNewActionScriptInputJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn ActionScriptItemJPanel.getRemoveJPanel [self]
  self.removeJPanel)
(java_overload ActionScriptItemJPanel "getRemoveJPanel" 0)
(fn ActionScriptItemJPanel.setRemoveJPanel [self removeJPanel]
  (set self.removeJPanel removeJPanel))
(do
  (java_overload ActionScriptItemJPanel "setRemoveJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn ActionScriptItemJPanel.getScriptItemJPanel [self]
  self.scriptItemJPanel)
(java_overload ActionScriptItemJPanel "getScriptItemJPanel" 0)
(fn ActionScriptItemJPanel.setScriptItemJPanel [self scriptItemJPanel]
  (set self.scriptItemJPanel scriptItemJPanel))
(do
  (java_overload ActionScriptItemJPanel "setScriptItemJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn ActionScriptItemJPanel.getNewActionScriptConditionJPanel [self]
  self.newActionScriptConditionJPanel)
(java_overload ActionScriptItemJPanel "getNewActionScriptConditionJPanel" 0)
(fn ActionScriptItemJPanel.setNewActionScriptConditionJPanel [self newActionScriptConditionJPanel]
  (set self.newActionScriptConditionJPanel newActionScriptConditionJPanel))
(do
  (java_overload ActionScriptItemJPanel "setNewActionScriptConditionJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn ActionScriptItemJPanel.getChildActionScriptConditionJPanel [self]
  self.childActionScriptConditionJPanel)
(java_overload ActionScriptItemJPanel "getChildActionScriptConditionJPanel" 0)
(fn ActionScriptItemJPanel.setChildActionScriptConditionJPanel [self childActionScriptConditionJPanel]
  (set self.childActionScriptConditionJPanel childActionScriptConditionJPanel))
(do
  (java_overload ActionScriptItemJPanel "setChildActionScriptConditionJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JPanel"))))))
(fn ActionScriptItemJPanel.initComponents [self]
  (set self.newActionScriptInputJPanel (JPanel.new))
  (set self.childActionScriptConditionJPanel (JPanel.new))
  (set self.newActionScriptConditionJPanel (JPanel.new))
  (set self.scriptItemJPanel (JPanel.new))
  (set self.removeJPanel (JPanel.new))
  (self.newActionScriptInputJPanel:setLayout (GridLayout.new 1 0))
  (var childActionScriptConditionJPanelLayout (GroupLayout.new self.childActionScriptConditionJPanel))
  (self.childActionScriptConditionJPanel:setLayout childActionScriptConditionJPanelLayout)
  (childActionScriptConditionJPanelLayout:setHorizontalGroup (: (childActionScriptConditionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 229 (. (require "java.lang.Short") "MAX_VALUE")))
  (childActionScriptConditionJPanelLayout:setVerticalGroup (: (childActionScriptConditionJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 8 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.newActionScriptConditionJPanel:setLayout (GridLayout.new 1 0))
  (self.scriptItemJPanel:setLayout (GridLayout.new 1 1))
  (self.removeJPanel:setLayout (GridLayout.new 1 1))
  (self.removeJPanel:setMinimumSize (Dimension.new 30 20))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.scriptItemJPanel GroupLayout.PREFERRED_SIZE 167 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.removeJPanel GroupLayout.DEFAULT_SIZE 56 (. (require "java.lang.Short") "MAX_VALUE"))) "addComponent" self.newActionScriptInputJPanel GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.newActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.childActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.scriptItemJPanel GroupLayout.DEFAULT_SIZE 31 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.removeJPanel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 31 (. (require "java.lang.Short") "MAX_VALUE"))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.childActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE 28 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newActionScriptInputJPanel GroupLayout.PREFERRED_SIZE 30 GroupLayout.PREFERRED_SIZE)))
  (values))
(java_overload ActionScriptItemJPanel "initComponents" 0)
ActionScriptItemJPanel

