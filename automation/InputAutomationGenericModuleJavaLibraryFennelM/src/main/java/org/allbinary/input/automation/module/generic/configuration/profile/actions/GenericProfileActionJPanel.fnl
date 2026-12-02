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
(var GenericProfileActionJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel" GenericProfileActionJPanel)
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
(var JTreeInterfaceFactory (java_lazy "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory"))
(var AlwaysActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition"))
(var ColorAtActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition"))
(var ProfileActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface"))
(var TimeIntervalActionScriptCondition (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition"))
(var GenericProfileActionScriptJPanel (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var GenericProfileAction (java_lazy "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction"))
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
(set GenericProfileActionJPanel.__index GenericProfileActionJPanel)
(set GenericProfileActionJPanel.className "GenericProfileActionJPanel")
(set GenericProfileActionJPanel.javaClassName "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel")
(setmetatable GenericProfileActionJPanel {"__index" JPanel})
(fn GenericProfileActionJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.genericProfileAction nil)
    (do
      (set self.genericProfileAction nil)))
  (if (= self.genericProfileActionScriptJPanel nil)
    (do
      (set self.genericProfileActionScriptJPanel nil)))
  (if (= self.blankProfileActionScriptJPanel nil)
    (do
      (set self.blankProfileActionScriptJPanel nil)))
  (if (= self.genericProfileActionScriptJScrollPane nil)
    (do
      (set self.genericProfileActionScriptJScrollPane nil)))
  (if (= self.ifJLabel nil)
    (do
      (set self.ifJLabel nil)))
  (if (= self.newAlwaysJButton nil)
    (do
      (set self.newAlwaysJButton nil)))
  (if (= self.newColorAtJButton nil)
    (do
      (set self.newColorAtJButton nil)))
  (if (= self.newTimeIntervalJButton nil)
    (do
      (set self.newTimeIntervalJButton nil))))
(fn GenericProfileActionJPanel._jinit [self]
  (java_super_init JPanel self)
  (GenericProfileActionJPanel._init_fields self)
  (self:initComponents)
  self)
(fn GenericProfileActionJPanel.new [...]
  (var self (setmetatable {} GenericProfileActionJPanel))
  (GenericProfileActionJPanel._jinit self ...)
  self)
(fn GenericProfileActionJPanel.updateProfileActionUI [self]
  (self.blankProfileActionScriptJPanel:removeAll)
  (var genericProfileActionScriptJPanel (GenericProfileActionScriptJPanel.new))
  (: (JTreeInterfaceFactory.getInstance) "set" genericProfileActionScriptJPanel)
  (self:setGenericProfileActionScriptJPanel genericProfileActionScriptJPanel)
  (: (self:getGenericProfileActionScriptJPanel) "setGenericProfileActionScript" (: (self:getGenericProfileAction) "getGenericProfileActionScript"))
  (: (self:getGenericProfileActionScriptJPanel) "updateJTree")
  (var layout (self.blankProfileActionScriptJPanel:getLayout))
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 395 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionScriptJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
  (layout:setVerticalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 256 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" (self:getGenericProfileActionScriptJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))
  (self.logUtil:putF "Updated UI" self "updateUI")
  (values))
(java_overload GenericProfileActionJPanel "updateProfileActionUI" 0)
(fn GenericProfileActionJPanel.getGenericProfileAction [self]
  self.genericProfileAction)
(java_overload GenericProfileActionJPanel "getGenericProfileAction" 0)
(fn GenericProfileActionJPanel.setGenericProfileAction [self genericProfileAction]
  (set self.genericProfileAction genericProfileAction))
(do
  (java_overload GenericProfileActionJPanel "setGenericProfileAction" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileAction"))))))
(fn GenericProfileActionJPanel.getGenericProfileActionScriptJPanel [self]
  self.genericProfileActionScriptJPanel)
(java_overload GenericProfileActionJPanel "getGenericProfileActionScriptJPanel" 0)
(fn GenericProfileActionJPanel.setGenericProfileActionScriptJPanel [self genericProfileActionScriptJPanel]
  (set self.genericProfileActionScriptJPanel genericProfileActionScriptJPanel))
(do
  (java_overload GenericProfileActionJPanel "setGenericProfileActionScriptJPanel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GenericProfileActionScriptJPanel"))))))
(fn GenericProfileActionJPanel.initComponents [self]
  (set self.genericProfileActionScriptJScrollPane (JScrollPane.new))
  (set self.blankProfileActionScriptJPanel (JPanel.new))
  (set self.ifJLabel (JLabel.new))
  (set self.newColorAtJButton (JButton.new))
  (set self.newTimeIntervalJButton (JButton.new))
  (set self.newAlwaysJButton (JButton.new))
  (self:setMinimumSize (Dimension.new 440 275))
  (self:setPreferredSize (Dimension.new 440 275))
  (self.genericProfileActionScriptJScrollPane:setPreferredSize (Dimension.new 474 270))
  (self.blankProfileActionScriptJPanel:setMinimumSize (Dimension.new 400 200))
  (var blankProfileActionScriptJPanelLayout (GroupLayout.new self.blankProfileActionScriptJPanel))
  (self.blankProfileActionScriptJPanel:setLayout blankProfileActionScriptJPanelLayout)
  (blankProfileActionScriptJPanelLayout:setHorizontalGroup (: (blankProfileActionScriptJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 9996 (. (require "java.lang.Short") "MAX_VALUE")))
  (blankProfileActionScriptJPanelLayout:setVerticalGroup (: (blankProfileActionScriptJPanelLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 9967 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.genericProfileActionScriptJScrollPane:setViewportView self.blankProfileActionScriptJPanel)
  (self.ifJLabel:setText "Conditions:")
  (self.newColorAtJButton:setText "Color Range At")
  (self.newColorAtJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newColorAtJButtonActionPerformed self) java_outer_self) "newColorAtJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.newTimeIntervalJButton:setText "Time Interval")
  (self.newTimeIntervalJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newTimeIntervalJButtonActionPerformed self) java_outer_self) "newTimeIntervalJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.newAlwaysJButton:setText "Always On/Off")
  (self.newAlwaysJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.newAlwaysJButtonActionPerformed self) java_outer_self) "newAlwaysJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.ifJLabel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newColorAtJButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newTimeIntervalJButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.newAlwaysJButton) "addContainerGap" 61 (. (require "java.lang.Short") "MAX_VALUE"))) "addComponent" self.genericProfileActionScriptJScrollPane GroupLayout.DEFAULT_SIZE 440 (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.ifJLabel GroupLayout.PREFERRED_SIZE 14 GroupLayout.PREFERRED_SIZE) "addComponent" self.newColorAtJButton) "addComponent" self.newTimeIntervalJButton) "addComponent" self.newAlwaysJButton)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.genericProfileActionScriptJScrollPane GroupLayout.DEFAULT_SIZE 246 (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload GenericProfileActionJPanel "initComponents" 0)
(fn GenericProfileActionJPanel.newTimeIntervalJButtonActionPerformed [self evt]
  (self.logUtil:putF "New Time Interval Action Condition" self "newTimeIntervalJButtonActionPerformed")
  (: (: (self:getGenericProfileAction) "getGenericProfileActionScript") "addCondition" (TimeIntervalActionScriptCondition.new))
  (self:updateProfileActionUI)
  (values))
(do
  (java_overload GenericProfileActionJPanel "newTimeIntervalJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericProfileActionJPanel.newAlwaysJButtonActionPerformed [self evt]
  (self.logUtil:putF "New EveryTime Action Condition" self "newEveryTimeJButtonActionPerformed")
  (: (: (self:getGenericProfileAction) "getGenericProfileActionScript") "addCondition" (AlwaysActionScriptCondition.new))
  (self:updateProfileActionUI)
  (values))
(do
  (java_overload GenericProfileActionJPanel "newAlwaysJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn GenericProfileActionJPanel.newColorAtJButtonActionPerformed [self evt]
  (self.logUtil:putF "New Color At Action Condition" self "newColorAtJButtonActionPerformed")
  (: (: (self:getGenericProfileAction) "getGenericProfileActionScript") "addCondition" (ColorAtActionScriptCondition.new))
  (self:updateProfileActionUI)
  (values))
(do
  (java_overload GenericProfileActionJPanel "newColorAtJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
GenericProfileActionJPanel

