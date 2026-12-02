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
;; package org.allbinary.input.automation.actions.script.condition.processors.input
(var KeyboardActionScriptInputJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel" KeyboardActionScriptInputJPanel)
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
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var ComboBoxModel (java_lazy "javax.swing.ComboBoxModel"))
(var KeySingletonFactory (java_lazy "org.allbinary.input.KeySingletonFactory"))
(var InputRobot (java_lazy "org.allbinary.input.automation.robot.InputRobot"))
(var InputRobotFactory (java_lazy "org.allbinary.input.automation.robot.InputRobotFactory"))
(var TempInputRobotNames (java_lazy "org.allbinary.input.automation.robot.TempInputRobotNames"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var Insets (java_lazy "java.awt.Insets"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var BorderFactory (java_lazy "javax.swing.BorderFactory"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JRadioButton (java_lazy "javax.swing.JRadioButton"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var SwingConstants (java_lazy "javax.swing.SwingConstants"))
(var KeyCharDefaultComboBoxModelFactory (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory"))
(var KeyNameDefaultComboBoxModelFactory (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory"))
(var KeyboardActionScriptInputInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface"))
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
(set KeyboardActionScriptInputJPanel.__index KeyboardActionScriptInputJPanel)
(set KeyboardActionScriptInputJPanel.className "KeyboardActionScriptInputJPanel")
(set KeyboardActionScriptInputJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel")
(setmetatable KeyboardActionScriptInputJPanel {"__index" JPanel})
(fn KeyboardActionScriptInputJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.keyActionScriptInputInterface nil)
    (do
      (set self.keyActionScriptInputInterface nil)))
  (if (= self.addKeyJLabel nil)
    (do
      (set self.addKeyJLabel nil)))
  (if (= self.delayBetweenJLabel nil)
    (do
      (set self.delayBetweenJLabel nil)))
  (if (= self.delayJTextField nil)
    (do
      (set self.delayJTextField nil)))
  (if (= self.holdTimeJLabel nil)
    (do
      (set self.holdTimeJLabel nil)))
  (if (= self.inputAutomationTypeJComboBox nil)
    (do
      (set self.inputAutomationTypeJComboBox nil)))
  (if (= self.inputTypeJLabel nil)
    (do
      (set self.inputTypeJLabel nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jPanel1 nil)
    (do
      (set self.jPanel1 nil)))
  (if (= self.keyActionJButton nil)
    (do
      (set self.keyActionJButton nil)))
  (if (= self.keyActionJDialog nil)
    (do
      (set self.keyActionJDialog nil)))
  (if (= self.keyIntegerJComboBox nil)
    (do
      (set self.keyIntegerJComboBox nil)))
  (if (= self.keyNameJComboBox nil)
    (do
      (set self.keyNameJComboBox nil)))
  (if (= self.normalJRadioButton nil)
    (do
      (set self.normalJRadioButton nil)))
  (if (= self.okJButton nil)
    (do
      (set self.okJButton nil)))
  (if (= self.pressJRadioButton nil)
    (do
      (set self.pressJRadioButton nil)))
  (if (= self.releaseJRadioButton nil)
    (do
      (set self.releaseJRadioButton nil)))
  (if (= self.sequenceJRadioButton nil)
    (do
      (set self.sequenceJRadioButton nil)))
  (if (= self.simultaneousJRadioButton nil)
    (do
      (set self.simultaneousJRadioButton nil)))
  (if (= self.testJLabel nil)
    (do
      (set self.testJLabel nil)))
  (if (= self.textJTextField nil)
    (do
      (set self.textJTextField nil)))
  (if (= self.timeJTextField nil)
    (do
      (set self.timeJTextField nil)))
  (if (= self.titleJLabel nil)
    (do
      (set self.titleJLabel nil))))
(fn KeyboardActionScriptInputJPanel._jinit [self keyActionScriptInputInterface]
  (java_super_init JPanel self)
  (KeyboardActionScriptInputJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.keyActionScriptInputInterface keyActionScriptInputInterface)
  (var defaultComboBoxModel (DefaultComboBoxModel.new))
  (defaultComboBoxModel:addElement TempInputRobotNames.DX_NAME)
  (defaultComboBoxModel:addElement InputRobot.NAME)
  (self.inputAutomationTypeJComboBox:setModel defaultComboBoxModel)
  (self.keyNameJComboBox:setModel (KeyNameDefaultComboBoxModelFactory.getInstance))
  (self.keyIntegerJComboBox:setModel (KeyCharDefaultComboBoxModelFactory.getInstance))
  (if (self.keyActionScriptInputInterface:isNormal)
    (do
      (self.normalJRadioButton:setSelected true)
      (self.pressJRadioButton:setSelected false)
      (self.releaseJRadioButton:setSelected false)) (self.keyActionScriptInputInterface:isPress)
    (do
      (self.normalJRadioButton:setSelected false)
      (self.pressJRadioButton:setSelected true)
      (self.releaseJRadioButton:setSelected false)) (self.keyActionScriptInputInterface:isRelease)
    (do
      (self.normalJRadioButton:setSelected false)
      (self.pressJRadioButton:setSelected false)
      (self.releaseJRadioButton:setSelected true)))
  (: self "set")
  self)
(fn KeyboardActionScriptInputJPanel.new [...]
  (var self (setmetatable {} KeyboardActionScriptInputJPanel))
  (KeyboardActionScriptInputJPanel._jinit self ...)
  self)
(tset KeyboardActionScriptInputJPanel "set" (fn [self]
  (var inputTypeComboBoxModel (self.inputAutomationTypeJComboBox:getModel))
  (inputTypeComboBoxModel:setSelectedItem (: (self.keyActionScriptInputInterface:getInputRobotInterface) "getName"))
  (self.textJTextField:setText (self.keyActionScriptInputInterface:getText))
  (self.delayJTextField:setText (tostring (self.keyActionScriptInputInterface:getDelayBetweenKeys)))
  (self.timeJTextField:setText (tostring (self.keyActionScriptInputInterface:getTime)))
  (self.keyActionScriptInputInterface:log)
  (values)))
(java_overload KeyboardActionScriptInputJPanel "set" 0)
(fn KeyboardActionScriptInputJPanel.updateInputType [self]
  (var comboBoxModel (self.inputAutomationTypeJComboBox:getModel))
  (var selectedItem (comboBoxModel:getSelectedItem))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" selectedItem)))
    (do
      (self.keyActionScriptInputInterface:setInputRobotInterface (: (InputRobotFactory.getInstance) "get" selectedItem)))))
(java_overload KeyboardActionScriptInputJPanel "updateInputType" 0)
(fn KeyboardActionScriptInputJPanel.getSelectedKey [self]
  (var comboBoxModel (self.keyNameJComboBox:getModel))
  (var selectedItem (comboBoxModel:getSelectedItem))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" selectedItem)))
    (do
      (: (KeySingletonFactory.getHashtable) "get" selectedItem))
    (do
      nil)))
(java_overload KeyboardActionScriptInputJPanel "getSelectedKey" 0)
(fn KeyboardActionScriptInputJPanel.updateKeys [self]
  (var text (self.textJTextField:getText))
  (self.keyActionScriptInputInterface:setText text)
  (values))
(java_overload KeyboardActionScriptInputJPanel "updateKeys" 0)
(fn KeyboardActionScriptInputJPanel.update [self]
  (self:updateInputType)
  (self:updateKeys)
  (self.keyActionScriptInputInterface:setTime ((. (require "allbinary_java") "number_value") (tostring (self.timeJTextField:getText)) "intValue"))
  (self.keyActionScriptInputInterface:log)
  (values))
(java_overload KeyboardActionScriptInputJPanel "update" 0)
(fn KeyboardActionScriptInputJPanel.getKeyActionJDialog [self]
  self.keyActionJDialog)
(java_overload KeyboardActionScriptInputJPanel "getKeyActionJDialog" 0)
(fn KeyboardActionScriptInputJPanel.setKeyActionJDialog [self keyActionJDialog]
  (set self.keyActionJDialog keyActionJDialog))
(do
  (java_overload KeyboardActionScriptInputJPanel "setKeyActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog"))))))
(fn KeyboardActionScriptInputJPanel.initComponents [self]
  (set self.keyActionJDialog (JDialog.new))
  (set self.titleJLabel (JLabel.new))
  (set self.addKeyJLabel (JLabel.new))
  (set self.keyNameJComboBox (JComboBox.new))
  (set self.timeJTextField (JTextField.new))
  (set self.holdTimeJLabel (JLabel.new))
  (set self.inputAutomationTypeJComboBox (JComboBox.new))
  (set self.inputTypeJLabel (JLabel.new))
  (set self.delayJTextField (JTextField.new))
  (set self.delayBetweenJLabel (JLabel.new))
  (set self.testJLabel (JLabel.new))
  (set self.textJTextField (JTextField.new))
  (set self.pressJRadioButton (JRadioButton.new))
  (set self.releaseJRadioButton (JRadioButton.new))
  (set self.normalJRadioButton (JRadioButton.new))
  (set self.simultaneousJRadioButton (JRadioButton.new))
  (set self.sequenceJRadioButton (JRadioButton.new))
  (set self.jPanel1 (JPanel.new))
  (set self.okJButton (JButton.new))
  (set self.keyIntegerJComboBox (JComboBox.new))
  (set self.keyActionJButton (JButton.new))
  (set self.jLabel1 (JLabel.new))
  (self.keyActionJDialog:setMinimumSize (Dimension.new 255 280))
  (self.titleJLabel:setHorizontalAlignment SwingConstants.CENTER)
  (self.titleJLabel:setText "Keyboard Input Options")
  (self.addKeyJLabel:setText "Add Key:")
  (self.keyNameJComboBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.keyNameJComboBoxActionPerformed self) java_outer_self) "keyNameJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.timeJTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.holdTimeJLabel:setText "Hold Time (ms):")
  (self.inputTypeJLabel:setText "Input Type:")
  (self.delayJTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.delayBetweenJLabel:setText "Delay Between Keys (ms):")
  (self.testJLabel:setText "Text:")
  (self.textJTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.pressJRadioButton:setText "Press")
  (self.pressJRadioButton:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.pressJRadioButton:setMargin (Insets.new 0 0 0 0))
  (self.pressJRadioButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.pressJRadioButtonActionPerformed self) java_outer_self) "pressJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.releaseJRadioButton:setText "Release")
  (self.releaseJRadioButton:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.releaseJRadioButton:setMargin (Insets.new 0 0 0 0))
  (self.releaseJRadioButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.releaseJRadioButtonActionPerformed self) java_outer_self) "releaseJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.normalJRadioButton:setSelected true)
  (self.normalJRadioButton:setText "Normal")
  (self.normalJRadioButton:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.normalJRadioButton:setMargin (Insets.new 0 0 0 0))
  (self.normalJRadioButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.normalJRadioButtonActionPerformed self) java_outer_self) "normalJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.simultaneousJRadioButton:setSelected true)
  (self.simultaneousJRadioButton:setText "Simultaneous")
  (self.simultaneousJRadioButton:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.simultaneousJRadioButton:setMargin (Insets.new 0 0 0 0))
  (self.simultaneousJRadioButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.simultaneousJRadioButtonActionPerformed self) java_outer_self) "simultaneousJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.sequenceJRadioButton:setText "Sequence")
  (self.sequenceJRadioButton:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.sequenceJRadioButton:setMargin (Insets.new 0 0 0 0))
  (self.sequenceJRadioButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.sequenceJRadioButtonActionPerformed self) java_outer_self) "sequenceJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.okJButton:setText "OK")
  (self.okJButton:setHorizontalTextPosition SwingConstants.CENTER)
  (self.okJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jPanel1:add self.okJButton)
  (self.keyIntegerJComboBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.keyIntegerJComboBoxActionPerformed self) java_outer_self) "keyIntegerJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var keyActionJDialogLayout (GroupLayout.new (self.keyActionJDialog:getContentPane)))
  (: (self.keyActionJDialog:getContentPane) "setLayout" keyActionJDialogLayout)
  (keyActionJDialogLayout:setHorizontalGroup (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.addKeyJLabel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.inputTypeJLabel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.inputAutomationTypeJComboBox 0 148 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.textJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 148 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.keyNameJComboBox 0 101 (. (require "java.lang.Short") "MAX_VALUE")) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.keyIntegerJComboBox GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE)))) "addComponent" self.testJLabel GroupLayout.PREFERRED_SIZE 60 GroupLayout.PREFERRED_SIZE) "addGroup" (: (: (: (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.normalJRadioButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.pressJRadioButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.releaseJRadioButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 48 GroupLayout.PREFERRED_SIZE)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.holdTimeJLabel) "addGap" 22 22 22) "addComponent" self.timeJTextField GroupLayout.DEFAULT_SIZE 113 (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.delayBetweenJLabel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 15 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.delayJTextField GroupLayout.PREFERRED_SIZE 68 GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.simultaneousJRadioButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.sequenceJRadioButton))) "addContainerGap")) "addComponent" self.titleJLabel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jPanel1 GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")))
  (keyActionJDialogLayout:setVerticalGroup (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.inputTypeJLabel) "addComponent" self.inputAutomationTypeJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.addKeyJLabel) "addComponent" self.keyIntegerJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.keyNameJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.testJLabel) "addComponent" self.textJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.pressJRadioButton) "addComponent" self.normalJRadioButton) "addComponent" self.releaseJRadioButton)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.holdTimeJLabel) "addComponent" self.timeJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.delayBetweenJLabel) "addComponent" self.delayJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.simultaneousJRadioButton) "addComponent" self.sequenceJRadioButton)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.keyActionJButton:setText "Edit")
  (self.keyActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.keyActionJButtonActionPerformed self) java_outer_self) "keyActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel1:setText "Key:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 49 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.keyActionJButton)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.keyActionJButton)))
  (values))
(java_overload KeyboardActionScriptInputJPanel "initComponents" 0)
(fn KeyboardActionScriptInputJPanel.prependText [self integer]
  (if (not (rawequal integer nil))
    (do
      (var newKey (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "&#") ((. (require "allbinary_java") "to_string") (tostring integer)))) ((. (require "allbinary_java") "to_string") ";")))
      (self.textJTextField:setText (.. ((. (require "allbinary_java") "to_string") newKey) ((. (require "allbinary_java") "to_string") (self.textJTextField:getText)))))))
(do
  (java_overload KeyboardActionScriptInputJPanel "prependText" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn KeyboardActionScriptInputJPanel.keyIntegerJComboBoxActionPerformed [self evt]
  (self.keyIntegerJComboBox:getSelectedIndex)
  (self.keyNameJComboBox:setSelectedIndex (self.keyIntegerJComboBox:getSelectedIndex))
  (values))
(do
  (java_overload KeyboardActionScriptInputJPanel "keyIntegerJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.sequenceJRadioButtonActionPerformed [self evt]
  (if (self.sequenceJRadioButton:isSelected)
    (do
      (self.delayJTextField:setText (. (CommonPhoneStrings.getInstance) "ONE"))
      (self.simultaneousJRadioButton:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "sequenceJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.simultaneousJRadioButtonActionPerformed [self evt]
  (if (self.simultaneousJRadioButton:isSelected)
    (do
      (self.delayJTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
      (self.sequenceJRadioButton:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "simultaneousJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.keyNameJComboBoxActionPerformed [self evt]
  (var integer (self:getSelectedKey))
  (self:prependText integer)
  (self.keyIntegerJComboBox:setSelectedIndex (self.keyNameJComboBox:getSelectedIndex))
  (values))
(do
  (java_overload KeyboardActionScriptInputJPanel "keyNameJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.okJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:update)
      (: (self:getKeyActionJDialog) "setVisible" false)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "okButtonActionPerformed" e))))
(do
  (java_overload KeyboardActionScriptInputJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.keyActionJButtonActionPerformed [self evt]
  (: (self:getKeyActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload KeyboardActionScriptInputJPanel "keyActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.normalJRadioButtonActionPerformed [self evt]
  (if (self.normalJRadioButton:isSelected)
    (do
      (self.keyActionScriptInputInterface:setNormal)
      (self.pressJRadioButton:setSelected false)
      (self.releaseJRadioButton:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "normalJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.releaseJRadioButtonActionPerformed [self evt]
  (if (self.releaseJRadioButton:isSelected)
    (do
      (self.keyActionScriptInputInterface:setRelease true)
      (self.keyActionScriptInputInterface:setPress false)
      (self.pressJRadioButton:setSelected false)
      (self.normalJRadioButton:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "releaseJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn KeyboardActionScriptInputJPanel.pressJRadioButtonActionPerformed [self evt]
  (if (self.pressJRadioButton:isSelected)
    (do
      (self.keyActionScriptInputInterface:setPress true)
      (self.keyActionScriptInputInterface:setRelease false)
      (self.releaseJRadioButton:setSelected false)
      (self.normalJRadioButton:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "pressJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
KeyboardActionScriptInputJPanel

