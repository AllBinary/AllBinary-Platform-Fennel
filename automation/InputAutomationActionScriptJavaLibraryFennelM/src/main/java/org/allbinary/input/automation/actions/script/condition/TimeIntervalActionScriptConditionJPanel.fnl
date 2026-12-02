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
;; package org.allbinary.input.automation.actions.script.condition
(var TimeIntervalActionScriptConditionJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel" TimeIntervalActionScriptConditionJPanel)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var TimeIntervalActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionInterface"))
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
(set TimeIntervalActionScriptConditionJPanel.__index TimeIntervalActionScriptConditionJPanel)
(set TimeIntervalActionScriptConditionJPanel.className "TimeIntervalActionScriptConditionJPanel")
(set TimeIntervalActionScriptConditionJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel")
(setmetatable TimeIntervalActionScriptConditionJPanel {"__index" JPanel})
(fn TimeIntervalActionScriptConditionJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.timeIntervalActionScriptConditionInterface nil)
    (do
      (set self.timeIntervalActionScriptConditionInterface nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel2 nil)
    (do
      (set self.jLabel2 nil)))
  (if (= self.okJButton nil)
    (do
      (set self.okJButton nil)))
  (if (= self.timeIntervalActionJButton nil)
    (do
      (set self.timeIntervalActionJButton nil)))
  (if (= self.timeIntervalActionJDialog nil)
    (do
      (set self.timeIntervalActionJDialog nil)))
  (if (= self.timeIntervalJTextField nil)
    (do
      (set self.timeIntervalJTextField nil)))
  (if (= self.titleJLabel nil)
    (do
      (set self.titleJLabel nil))))
(fn TimeIntervalActionScriptConditionJPanel._jinit [self timeIntervalActionScriptConditionInterface]
  (java_super_init JPanel self)
  (TimeIntervalActionScriptConditionJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.timeIntervalActionScriptConditionInterface timeIntervalActionScriptConditionInterface)
  (: self "set")
  self)
(fn TimeIntervalActionScriptConditionJPanel.new [...]
  (var self (setmetatable {} TimeIntervalActionScriptConditionJPanel))
  (TimeIntervalActionScriptConditionJPanel._jinit self ...)
  self)
(tset TimeIntervalActionScriptConditionJPanel "set" (fn [self]
  (: (self:getTimeIntervalJTextField) "setText" (tostring (. (self.timeIntervalActionScriptConditionInterface:getTimeDelayHelper) "delay")))
  (self.timeIntervalActionScriptConditionInterface:log)
  (values)))
(java_overload TimeIntervalActionScriptConditionJPanel "set" 0)
(fn TimeIntervalActionScriptConditionJPanel.update [self]
  (tset (self.timeIntervalActionScriptConditionInterface:getTimeDelayHelper) "delay" (tostring (: (self:getTimeIntervalJTextField) "getText")))
  (self.timeIntervalActionScriptConditionInterface:log)
  (values))
(java_overload TimeIntervalActionScriptConditionJPanel "update" 0)
(fn TimeIntervalActionScriptConditionJPanel.getTimeIntervalJTextField [self]
  self.timeIntervalJTextField)
(java_overload TimeIntervalActionScriptConditionJPanel "getTimeIntervalJTextField" 0)
(fn TimeIntervalActionScriptConditionJPanel.setTimeIntervalJTextField [self timeIntervalJTextField]
  (set self.timeIntervalJTextField timeIntervalJTextField))
(do
  (java_overload TimeIntervalActionScriptConditionJPanel "setTimeIntervalJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn TimeIntervalActionScriptConditionJPanel.getTimeIntervalActionJDialog [self]
  self.timeIntervalActionJDialog)
(java_overload TimeIntervalActionScriptConditionJPanel "getTimeIntervalActionJDialog" 0)
(fn TimeIntervalActionScriptConditionJPanel.setTimeIntervalActionJDialog [self timeIntervalActionJDialog]
  (set self.timeIntervalActionJDialog timeIntervalActionJDialog))
(do
  (java_overload TimeIntervalActionScriptConditionJPanel "setTimeIntervalActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog"))))))
(fn TimeIntervalActionScriptConditionJPanel.initComponents [self]
  (set self.timeIntervalActionJDialog (JDialog.new))
  (set self.titleJLabel (JLabel.new))
  (set self.okJButton (JButton.new))
  (set self.jLabel2 (JLabel.new))
  (set self.timeIntervalJTextField (JTextField.new))
  (set self.timeIntervalActionJButton (JButton.new))
  (set self.jLabel1 (JLabel.new))
  (self.timeIntervalActionJDialog:setMinimumSize (Dimension.new 250 150))
  (self.titleJLabel:setText "Time Interval Condition Options")
  (self.okJButton:setText "OK")
  (self.okJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel2:setText "Time (ms):")
  (var timeIntervalActionJDialogLayout (GroupLayout.new (self.timeIntervalActionJDialog:getContentPane)))
  (: (self.timeIntervalActionJDialog:getContentPane) "setLayout" timeIntervalActionJDialogLayout)
  (timeIntervalActionJDialogLayout:setHorizontalGroup (: (timeIntervalActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (timeIntervalActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (timeIntervalActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addGroup" GroupLayout.Alignment.LEADING (: (: (timeIntervalActionJDialogLayout:createSequentialGroup) "addGap" 82 82 82) "addComponent" self.okJButton)) "addGroup" GroupLayout.Alignment.LEADING (: (: (timeIntervalActionJDialogLayout:createSequentialGroup) "addGap" 32 32 32) "addGroup" (: (: (timeIntervalActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (timeIntervalActionJDialogLayout:createSequentialGroup) "addComponent" self.jLabel2) "addGap" 16 16 16) "addComponent" self.timeIntervalJTextField GroupLayout.DEFAULT_SIZE 85 (. (require "java.lang.Short") "MAX_VALUE"))) "addComponent" self.titleJLabel)))) "addContainerGap" 36 (. (require "java.lang.Short") "MAX_VALUE"))))
  (timeIntervalActionJDialogLayout:setVerticalGroup (: (timeIntervalActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (timeIntervalActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.titleJLabel) "addGap" 20 20 20) "addGroup" (: (: (timeIntervalActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel2) "addComponent" self.timeIntervalJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addGap" 15 15 15) "addComponent" self.okJButton) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.timeIntervalActionJButton:setText "Edit")
  (self.timeIntervalActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.timeIntervalActionJButtonActionPerformed self) java_outer_self) "timeIntervalActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel1:setText "Time Interval:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.timeIntervalActionJButton)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.timeIntervalActionJButton)))
  (values))
(java_overload TimeIntervalActionScriptConditionJPanel "initComponents" 0)
(fn TimeIntervalActionScriptConditionJPanel.okJButtonActionPerformed [self evt]
  (self:update)
  (: (self:getTimeIntervalActionJDialog) "setVisible" false)
  (values))
(do
  (java_overload TimeIntervalActionScriptConditionJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn TimeIntervalActionScriptConditionJPanel.timeIntervalActionJButtonActionPerformed [self evt]
  (: (self:getTimeIntervalActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload TimeIntervalActionScriptConditionJPanel "timeIntervalActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
TimeIntervalActionScriptConditionJPanel

