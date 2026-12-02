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
(var MouseActionScriptInputJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel" MouseActionScriptInputJPanel)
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
(var InputEvent (java_lazy "java.awt.event.InputEvent"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var ComboBoxModel (java_lazy "javax.swing.ComboBoxModel"))
(var InputRobot (java_lazy "org.allbinary.input.automation.robot.InputRobot"))
(var InputRobotFactory (java_lazy "org.allbinary.input.automation.robot.InputRobotFactory"))
(var TempInputRobotNames (java_lazy "org.allbinary.input.automation.robot.TempInputRobotNames"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var Insets (java_lazy "java.awt.Insets"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var BorderFactory (java_lazy "javax.swing.BorderFactory"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var MouseActionScriptInputInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface"))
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
(set MouseActionScriptInputJPanel.__index MouseActionScriptInputJPanel)
(set MouseActionScriptInputJPanel.className "MouseActionScriptInputJPanel")
(set MouseActionScriptInputJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel")
(setmetatable MouseActionScriptInputJPanel {"__index" JPanel})
(fn MouseActionScriptInputJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.mouseActionScriptInputInterface nil)
    (do
      (set self.mouseActionScriptInputInterface nil)))
  (if (= self.button1JCheckBox nil)
    (do
      (set self.button1JCheckBox nil)))
  (if (= self.button2JCheckBox nil)
    (do
      (set self.button2JCheckBox nil)))
  (if (= self.inputAutomationTypeJComboBox nil)
    (do
      (set self.inputAutomationTypeJComboBox nil)))
  (if (= self.inputTypeJLabel nil)
    (do
      (set self.inputTypeJLabel nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel2 nil)
    (do
      (set self.jLabel2 nil)))
  (if (= self.jLabel3 nil)
    (do
      (set self.jLabel3 nil)))
  (if (= self.jLabel4 nil)
    (do
      (set self.jLabel4 nil)))
  (if (= self.jLabel5 nil)
    (do
      (set self.jLabel5 nil)))
  (if (= self.jLabel6 nil)
    (do
      (set self.jLabel6 nil)))
  (if (= self.mouseActionJButton nil)
    (do
      (set self.mouseActionJButton nil)))
  (if (= self.mouseActionJDialog nil)
    (do
      (set self.mouseActionJDialog nil)))
  (if (= self.mouseDelayJTextField nil)
    (do
      (set self.mouseDelayJTextField nil)))
  (if (= self.mouseXJTextField nil)
    (do
      (set self.mouseXJTextField nil)))
  (if (= self.mouseYJTextField nil)
    (do
      (set self.mouseYJTextField nil)))
  (if (= self.okJButton nil)
    (do
      (set self.okJButton nil)))
  (if (= self.titleJLabel nil)
    (do
      (set self.titleJLabel nil))))
(fn MouseActionScriptInputJPanel._jinit [self mouseActionScriptInputInterface]
  (java_super_init JPanel self)
  (MouseActionScriptInputJPanel._init_fields self)
  (self.logUtil:putF (+ (. (CommonLabels.getInstance) "START") mouseActionScriptInputInterface) self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.mouseActionScriptInputInterface mouseActionScriptInputInterface)
  (var defaultComboBoxModel (DefaultComboBoxModel.new))
  (defaultComboBoxModel:addElement TempInputRobotNames.LOW_NAME)
  (defaultComboBoxModel:addElement TempInputRobotNames.SYS_NAME)
  (defaultComboBoxModel:addElement InputRobot.NAME)
  (self.inputAutomationTypeJComboBox:setModel defaultComboBoxModel)
  (: self "set")
  self)
(fn MouseActionScriptInputJPanel.new [...]
  (var self (setmetatable {} MouseActionScriptInputJPanel))
  (MouseActionScriptInputJPanel._jinit self ...)
  self)
(tset MouseActionScriptInputJPanel "set" (fn [self]
  (var inputTypeComboBoxModel (self.inputAutomationTypeJComboBox:getModel))
  (inputTypeComboBoxModel:setSelectedItem (: (self.mouseActionScriptInputInterface:getInputRobotInterface) "getName"))
  (if (not (rawequal (band (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON1_MASK) 0))
    (do
      (self.button1JCheckBox:setSelected true))
    (do
      (self.button1JCheckBox:setSelected false)))
  (if (not (rawequal (band (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON2_MASK) 0))
    (do
      (self.button2JCheckBox:setSelected true))
    (do
      (self.button2JCheckBox:setSelected false)))
  (self.mouseDelayJTextField:setText (tostring (self.mouseActionScriptInputInterface:getTime)))
  (self.mouseXJTextField:setText (tostring (. (self.mouseActionScriptInputInterface:getPoint) "x")))
  (self.mouseYJTextField:setText (tostring (. (self.mouseActionScriptInputInterface:getPoint) "y")))
  (self.mouseActionScriptInputInterface:log)
  (values)))
(java_overload MouseActionScriptInputJPanel "set" 0)
(fn MouseActionScriptInputJPanel.updateInputType [self]
  (var comboBoxModel (self.inputAutomationTypeJComboBox:getModel))
  (var selectedItem (comboBoxModel:getSelectedItem))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" selectedItem)))
    (do
      (self.mouseActionScriptInputInterface:setInputRobotInterface (: (InputRobotFactory.getInstance) "get" selectedItem)))))
(java_overload MouseActionScriptInputJPanel "updateInputType" 0)
(fn MouseActionScriptInputJPanel.update [self]
  (self:updateInputType)
  (self.mouseActionScriptInputInterface:setTime (tostring (self.mouseDelayJTextField:getText)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Button State: ") ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface:getButtonClicks))) self "update")
  (if (self.button1JCheckBox:isSelected)
    (do
      (if (rawequal (band (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON1_MASK) 0)
        (do
          (self.mouseActionScriptInputInterface:setButtonClicks (bor (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON1_MASK))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Button 1 Selected: ") ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface:getButtonClicks))) self "update"))))
    (do
      (if (not (rawequal (band (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON1_MASK) 0))
        (do
          (self.mouseActionScriptInputInterface:setButtonClicks (bxor (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON1_MASK))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Button 1 Deselected: ") ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface:getButtonClicks))) self "update")))))
  (if (self.button2JCheckBox:isSelected)
    (do
      (if (rawequal (band (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON2_MASK) 0)
        (do
          (self.mouseActionScriptInputInterface:setButtonClicks (bor (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON2_MASK))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Button 2 Selected: ") ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface:getButtonClicks))) self "update"))))
    (do
      (if (not (rawequal (band (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON2_MASK) 0))
        (do
          (self.mouseActionScriptInputInterface:setButtonClicks (bxor (self.mouseActionScriptInputInterface:getButtonClicks) InputEvent.BUTTON2_MASK))
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Button 2 Deselected: ") ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface:getButtonClicks))) self "update")))))
  (var mouseXString (self.mouseXJTextField:getText))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" mouseXString))) (: (StringValidationUtil.getInstance) "isNumber" mouseXString))
    (do
      (tset (self.mouseActionScriptInputInterface:getPoint) "x" (math.tointeger (tonumber mouseXString)))))
  (var mouseYString (self.mouseYJTextField:getText))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" mouseYString))) (: (StringValidationUtil.getInstance) "isNumber" mouseYString))
    (do
      (tset (self.mouseActionScriptInputInterface:getPoint) "y" (math.tointeger (tonumber mouseYString)))))
  (self.mouseActionScriptInputInterface:log)
  (values))
(java_overload MouseActionScriptInputJPanel "update" 0)
(fn MouseActionScriptInputJPanel.getMouseActionJDialog [self]
  self.mouseActionJDialog)
(java_overload MouseActionScriptInputJPanel "getMouseActionJDialog" 0)
(fn MouseActionScriptInputJPanel.setMouseActionJDialog [self mouseActionJDialog]
  (set self.mouseActionJDialog mouseActionJDialog))
(do
  (java_overload MouseActionScriptInputJPanel "setMouseActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog"))))))
(fn MouseActionScriptInputJPanel.initComponents [self]
  (set self.mouseActionJDialog (JDialog.new))
  (set self.titleJLabel (JLabel.new))
  (set self.okJButton (JButton.new))
  (set self.jLabel2 (JLabel.new))
  (set self.jLabel3 (JLabel.new))
  (set self.button1JCheckBox (JCheckBox.new))
  (set self.button2JCheckBox (JCheckBox.new))
  (set self.jLabel4 (JLabel.new))
  (set self.mouseXJTextField (JTextField.new))
  (set self.jLabel5 (JLabel.new))
  (set self.mouseYJTextField (JTextField.new))
  (set self.inputTypeJLabel (JLabel.new))
  (set self.inputAutomationTypeJComboBox (JComboBox.new))
  (set self.jLabel6 (JLabel.new))
  (set self.mouseDelayJTextField (JTextField.new))
  (set self.mouseActionJButton (JButton.new))
  (set self.jLabel1 (JLabel.new))
  (self.mouseActionJDialog:setMinimumSize (Dimension.new 275 185))
  (self.titleJLabel:setText "Mouse Input Options")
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
  (self.jLabel2:setText "Buttons:")
  (self.jLabel3:setText "Move To:")
  (self.button1JCheckBox:setText (. (CommonPhoneStrings.getInstance) "ONE"))
  (self.button1JCheckBox:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.button1JCheckBox:setMargin (Insets.new 0 0 0 0))
  (self.button2JCheckBox:setText (. (CommonPhoneStrings.getInstance) "TWO"))
  (self.button2JCheckBox:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.button2JCheckBox:setMargin (Insets.new 0 0 0 0))
  (self.button2JCheckBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.button2JCheckBoxActionPerformed self) java_outer_self) "button2JCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel4:setText "x:")
  (self.mouseXJTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.jLabel5:setText "y:")
  (self.mouseYJTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.inputTypeJLabel:setText "Input Type:")
  (self.jLabel6:setText "Delay:")
  (self.mouseDelayJTextField:setText "100")
  (var mouseActionJDialogLayout (GroupLayout.new (self.mouseActionJDialog:getContentPane)))
  (: (self.mouseActionJDialog:getContentPane) "setLayout" mouseActionJDialogLayout)
  (mouseActionJDialogLayout:setHorizontalGroup (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.inputTypeJLabel) "addGroup" GroupLayout.Alignment.TRAILING (: (: (mouseActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.jLabel2) "addGap" 25 25 25)) "addGroup" (: (: (mouseActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel3) "addComponent" self.jLabel6)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED))) "addGroup" (: (: (: (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.mouseDelayJTextField GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 154 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel) "addGap" 45 45 45)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (mouseActionJDialogLayout:createSequentialGroup) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.inputAutomationTypeJComboBox 0 154 (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.button1JCheckBox) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.button2JCheckBox)) "addGroup" (: (: (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addGroup" (: (: (mouseActionJDialogLayout:createSequentialGroup) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.okJButton)) "addGroup" (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.jLabel4) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 5 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.mouseXJTextField GroupLayout.PREFERRED_SIZE 59 GroupLayout.PREFERRED_SIZE))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel5) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.mouseYJTextField GroupLayout.DEFAULT_SIZE 62 (. (require "java.lang.Short") "MAX_VALUE")))))) "addContainerGap")))
  (mouseActionJDialogLayout:setVerticalGroup (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.inputTypeJLabel) "addComponent" self.inputAutomationTypeJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel2 GroupLayout.PREFERRED_SIZE 15 GroupLayout.PREFERRED_SIZE) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.button1JCheckBox) "addComponent" self.button2JCheckBox))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel6) "addComponent" self.mouseDelayJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel3) "addComponent" self.jLabel4) "addComponent" self.jLabel5) "addComponent" self.mouseYJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.mouseXJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.okJButton) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.mouseActionJButton:setText "Edit")
  (self.mouseActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.mouseActionJButtonActionPerformed self) java_outer_self) "mouseActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel1:setText "Mouse:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 36 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.mouseActionJButton)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.mouseActionJButton)))
  (values))
(java_overload MouseActionScriptInputJPanel "initComponents" 0)
(fn MouseActionScriptInputJPanel.button2JCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload MouseActionScriptInputJPanel "button2JCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MouseActionScriptInputJPanel.okJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:update)
      (: (self:getMouseActionJDialog) "setVisible" false)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "okButtonActionPerformed" e))))
(do
  (java_overload MouseActionScriptInputJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn MouseActionScriptInputJPanel.mouseActionJButtonActionPerformed [self evt]
  (: (self:getMouseActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload MouseActionScriptInputJPanel "mouseActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
MouseActionScriptInputJPanel

