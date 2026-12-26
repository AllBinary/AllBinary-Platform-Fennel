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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var KeyboardActionScriptInputJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel" KeyboardActionScriptInputJPanel)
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(set KeyboardActionScriptInputJPanel.__index KeyboardActionScriptInputJPanel)
(set KeyboardActionScriptInputJPanel.className "KeyboardActionScriptInputJPanel")
(set KeyboardActionScriptInputJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel")
(setmetatable KeyboardActionScriptInputJPanel {"__index" JPanel})
(fn KeyboardActionScriptInputJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.addKeyJLabel_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.addKeyJLabel_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.delayJTextField_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.delayJTextField_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.holdTimeJLabel_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.holdTimeJLabel_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.inputTypeJLabel_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.inputTypeJLabel_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.jLabel1_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.jLabel1_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.jPanel1_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.jPanel1_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.keyActionJButton_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.keyActionJButton_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.keyActionJDialog_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.keyActionJDialog_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.keyNameJComboBox_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.keyNameJComboBox_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.normalJRadioButton_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.normalJRadioButton_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.okJButton_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.okJButton_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.pressJRadioButton_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.pressJRadioButton_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.releaseJRadioButton_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.releaseJRadioButton_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.testJLabel_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.testJLabel_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.textJTextField_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.textJTextField_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.timeJTextField_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.timeJTextField_pKeyboardActionScriptInputJPanel nil)))
  (if (= self.titleJLabel_pKeyboardActionScriptInputJPanel nil)
    (do
      (set self.titleJLabel_pKeyboardActionScriptInputJPanel nil))))
(fn KeyboardActionScriptInputJPanel._jinit [self keyActionScriptInputInterface]
  (java_super_init JPanel self)
  (KeyboardActionScriptInputJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel keyActionScriptInputInterface)
  (var defaultComboBoxModel (DefaultComboBoxModel.new))
  (defaultComboBoxModel:addElement TempInputRobotNames.DX_NAME)
  (defaultComboBoxModel:addElement InputRobot.NAME)
  (self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel:setModel defaultComboBoxModel)
  (self.keyNameJComboBox_pKeyboardActionScriptInputJPanel:setModel (KeyNameDefaultComboBoxModelFactory.getInstance))
  (self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel:setModel (KeyCharDefaultComboBoxModelFactory.getInstance))
  (if (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:isNormal)
    (do
      (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setSelected true)
      (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)
      (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)) (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:isPress)
    (do
      (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)
      (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setSelected true)
      (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)) (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:isRelease)
    (do
      (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)
      (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)
      (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setSelected true)))
  (: self "set")
  self)
(fn KeyboardActionScriptInputJPanel.new [...]
  (var self (setmetatable {} KeyboardActionScriptInputJPanel))
  (KeyboardActionScriptInputJPanel._jinit self ...)
  self)
(tset KeyboardActionScriptInputJPanel "set" (fn [self]
  (var inputTypeComboBoxModel (self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel:getModel))
  (inputTypeComboBoxModel:setSelectedItem (: (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:getInputRobotInterface) "getName"))
  (self.textJTextField_pKeyboardActionScriptInputJPanel:setText (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:getText))
  (self.delayJTextField_pKeyboardActionScriptInputJPanel:setText ((. (require "java.lang.Integer") "toString") (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:getDelayBetweenKeys)))
  (self.timeJTextField_pKeyboardActionScriptInputJPanel:setText ((. (require "java.lang.Integer") "toString") (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:getTime)))
  (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:log)
  (values)))
(java_overload KeyboardActionScriptInputJPanel "set" 0 nil "")
(fn KeyboardActionScriptInputJPanel.updateInputType [self]
  (var comboBoxModel (self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel:getModel))
  (var selectedItem (comboBoxModel:getSelectedItem))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" selectedItem)))
    (do
      (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setInputRobotInterface (: (InputRobotFactory.getInstance) "get" selectedItem)))))
(java_overload KeyboardActionScriptInputJPanel "updateInputType" 0 nil "")
(fn KeyboardActionScriptInputJPanel.getSelectedKey [self]
  (var comboBoxModel (self.keyNameJComboBox_pKeyboardActionScriptInputJPanel:getModel))
  (var selectedItem (comboBoxModel:getSelectedItem))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" selectedItem)))
    (do
      (: (KeySingletonFactory.getHashtable) "get" selectedItem))
    (do
      nil)))
(java_overload KeyboardActionScriptInputJPanel "getSelectedKey" 0 nil "")
(fn KeyboardActionScriptInputJPanel.updateKeys [self]
  (var text (self.textJTextField_pKeyboardActionScriptInputJPanel:getText))
  (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setText text)
  (values))
(java_overload KeyboardActionScriptInputJPanel "updateKeys" 0 nil "")
(fn KeyboardActionScriptInputJPanel.update [self]
  (self:updateInputType)
  (self:updateKeys)
  (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setTime ((. (require "allbinary_java") "number_value") ((. (require "java.lang.Integer") "valueOf") (self.timeJTextField_pKeyboardActionScriptInputJPanel:getText)) "intValue"))
  (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:log)
  (values))
(java_overload KeyboardActionScriptInputJPanel "update" 0 nil "")
(fn KeyboardActionScriptInputJPanel.getKeyActionJDialog [self]
  self.keyActionJDialog_pKeyboardActionScriptInputJPanel)
(java_overload KeyboardActionScriptInputJPanel "getKeyActionJDialog" 0 nil "")
(fn KeyboardActionScriptInputJPanel.setKeyActionJDialog [self keyActionJDialog]
  (set self.keyActionJDialog_pKeyboardActionScriptInputJPanel keyActionJDialog))
(do
  (java_overload KeyboardActionScriptInputJPanel "setKeyActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog")))) "ClassOrInterfaceType:JDialog"))
(fn KeyboardActionScriptInputJPanel.initComponents [self]
  (set self.keyActionJDialog_pKeyboardActionScriptInputJPanel (JDialog.new))
  (set self.titleJLabel_pKeyboardActionScriptInputJPanel (JLabel.new))
  (set self.addKeyJLabel_pKeyboardActionScriptInputJPanel (JLabel.new))
  (set self.keyNameJComboBox_pKeyboardActionScriptInputJPanel (JComboBox.new))
  (set self.timeJTextField_pKeyboardActionScriptInputJPanel (JTextField.new))
  (set self.holdTimeJLabel_pKeyboardActionScriptInputJPanel (JLabel.new))
  (set self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel (JComboBox.new))
  (set self.inputTypeJLabel_pKeyboardActionScriptInputJPanel (JLabel.new))
  (set self.delayJTextField_pKeyboardActionScriptInputJPanel (JTextField.new))
  (set self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel (JLabel.new))
  (set self.testJLabel_pKeyboardActionScriptInputJPanel (JLabel.new))
  (set self.textJTextField_pKeyboardActionScriptInputJPanel (JTextField.new))
  (set self.pressJRadioButton_pKeyboardActionScriptInputJPanel (JRadioButton.new))
  (set self.releaseJRadioButton_pKeyboardActionScriptInputJPanel (JRadioButton.new))
  (set self.normalJRadioButton_pKeyboardActionScriptInputJPanel (JRadioButton.new))
  (set self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel (JRadioButton.new))
  (set self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel (JRadioButton.new))
  (set self.jPanel1_pKeyboardActionScriptInputJPanel (JPanel.new))
  (set self.okJButton_pKeyboardActionScriptInputJPanel (JButton.new))
  (set self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel (JComboBox.new))
  (set self.keyActionJButton_pKeyboardActionScriptInputJPanel (JButton.new))
  (set self.jLabel1_pKeyboardActionScriptInputJPanel (JLabel.new))
  (self.keyActionJDialog_pKeyboardActionScriptInputJPanel:setMinimumSize (Dimension.new 255 280))
  (self.titleJLabel_pKeyboardActionScriptInputJPanel:setHorizontalAlignment SwingConstants.CENTER)
  (self.titleJLabel_pKeyboardActionScriptInputJPanel:setText "Keyboard Input Options")
  (self.addKeyJLabel_pKeyboardActionScriptInputJPanel:setText "Add Key:")
  (self.keyNameJComboBox_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.keyNameJComboBoxActionPerformed self) java_outer_self) "keyNameJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.timeJTextField_pKeyboardActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.holdTimeJLabel_pKeyboardActionScriptInputJPanel:setText "Hold Time (ms):")
  (self.inputTypeJLabel_pKeyboardActionScriptInputJPanel:setText "Input Type:")
  (self.delayJTextField_pKeyboardActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel:setText "Delay Between Keys (ms):")
  (self.testJLabel_pKeyboardActionScriptInputJPanel:setText "Text:")
  (self.textJTextField_pKeyboardActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setText "Press")
  (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.pressJRadioButtonActionPerformed self) java_outer_self) "pressJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setText "Release")
  (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.releaseJRadioButtonActionPerformed self) java_outer_self) "releaseJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setSelected true)
  (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setText "Normal")
  (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.normalJRadioButtonActionPerformed self) java_outer_self) "normalJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel:setSelected true)
  (self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel:setText "Simultaneous")
  (self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.simultaneousJRadioButtonActionPerformed self) java_outer_self) "simultaneousJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel:setText "Sequence")
  (self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.sequenceJRadioButtonActionPerformed self) java_outer_self) "sequenceJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.okJButton_pKeyboardActionScriptInputJPanel:setText "OK")
  (self.okJButton_pKeyboardActionScriptInputJPanel:setHorizontalTextPosition SwingConstants.CENTER)
  (self.okJButton_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jPanel1_pKeyboardActionScriptInputJPanel:add self.okJButton_pKeyboardActionScriptInputJPanel)
  (self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.keyIntegerJComboBoxActionPerformed self) java_outer_self) "keyIntegerJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var keyActionJDialogLayout (GroupLayout.new (self.keyActionJDialog_pKeyboardActionScriptInputJPanel:getContentPane)))
  (: (self.keyActionJDialog_pKeyboardActionScriptInputJPanel:getContentPane) "setLayout" keyActionJDialogLayout)
  (keyActionJDialogLayout:setHorizontalGroup (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.addKeyJLabel_pKeyboardActionScriptInputJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.inputTypeJLabel_pKeyboardActionScriptInputJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel 0 148 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.textJTextField_pKeyboardActionScriptInputJPanel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 148 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.keyNameJComboBox_pKeyboardActionScriptInputJPanel 0 101 (. (require "java.lang.Short") "MAX_VALUE")) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE)))) "addComponent" self.testJLabel_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE 60 GroupLayout.PREFERRED_SIZE) "addGroup" (: (: (: (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.normalJRadioButton_pKeyboardActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.pressJRadioButton_pKeyboardActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.releaseJRadioButton_pKeyboardActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 48 GroupLayout.PREFERRED_SIZE)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.holdTimeJLabel_pKeyboardActionScriptInputJPanel) "addGap" 22 22 22) "addComponent" self.timeJTextField_pKeyboardActionScriptInputJPanel GroupLayout.DEFAULT_SIZE 113 (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 15 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.delayJTextField_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE 68 GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel))) "addContainerGap")) "addComponent" self.titleJLabel_pKeyboardActionScriptInputJPanel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jPanel1_pKeyboardActionScriptInputJPanel GroupLayout.DEFAULT_SIZE 229 (. (require "java.lang.Short") "MAX_VALUE")))
  (keyActionJDialogLayout:setVerticalGroup (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (keyActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel_pKeyboardActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.inputTypeJLabel_pKeyboardActionScriptInputJPanel) "addComponent" self.inputAutomationTypeJComboBox_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.addKeyJLabel_pKeyboardActionScriptInputJPanel) "addComponent" self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.keyNameJComboBox_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.testJLabel_pKeyboardActionScriptInputJPanel) "addComponent" self.textJTextField_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.pressJRadioButton_pKeyboardActionScriptInputJPanel) "addComponent" self.normalJRadioButton_pKeyboardActionScriptInputJPanel) "addComponent" self.releaseJRadioButton_pKeyboardActionScriptInputJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.holdTimeJLabel_pKeyboardActionScriptInputJPanel) "addComponent" self.timeJTextField_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.delayBetweenJLabel_pKeyboardActionScriptInputJPanel) "addComponent" self.delayJTextField_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (keyActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel) "addComponent" self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1_pKeyboardActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.keyActionJButton_pKeyboardActionScriptInputJPanel:setText "Edit")
  (self.keyActionJButton_pKeyboardActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.keyActionJButtonActionPerformed self) java_outer_self) "keyActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel1_pKeyboardActionScriptInputJPanel:setText "Key:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1_pKeyboardActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 49 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.keyActionJButton_pKeyboardActionScriptInputJPanel)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pKeyboardActionScriptInputJPanel) "addComponent" self.keyActionJButton_pKeyboardActionScriptInputJPanel)))
  (values))
(java_overload KeyboardActionScriptInputJPanel "initComponents" 0 nil "")
(fn KeyboardActionScriptInputJPanel.prependText [self integer]
  (if (not (rawequal integer nil))
    (do
      (var newKey (.. "&#" (.. ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") integer)) ";")))
      (self.textJTextField_pKeyboardActionScriptInputJPanel:setText (.. ((. (require "allbinary_java") "to_string") newKey) ((. (require "allbinary_java") "to_string") (self.textJTextField_pKeyboardActionScriptInputJPanel:getText)))))))
(do
  (java_overload KeyboardActionScriptInputJPanel "prependText" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn KeyboardActionScriptInputJPanel.keyIntegerJComboBoxActionPerformed [self evt]
  (self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel:getSelectedIndex)
  (self.keyNameJComboBox_pKeyboardActionScriptInputJPanel:setSelectedIndex (self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel:getSelectedIndex))
  (values))
(do
  (java_overload KeyboardActionScriptInputJPanel "keyIntegerJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.sequenceJRadioButtonActionPerformed [self evt]
  (if (self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel:isSelected)
    (do
      (self.delayJTextField_pKeyboardActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ONE"))
      (self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "sequenceJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.simultaneousJRadioButtonActionPerformed [self evt]
  (if (self.simultaneousJRadioButton_pKeyboardActionScriptInputJPanel:isSelected)
    (do
      (self.delayJTextField_pKeyboardActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
      (self.sequenceJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "simultaneousJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.keyNameJComboBoxActionPerformed [self evt]
  (var integer (self:getSelectedKey))
  (self:prependText integer)
  (self.keyIntegerJComboBox_pKeyboardActionScriptInputJPanel:setSelectedIndex (self.keyNameJComboBox_pKeyboardActionScriptInputJPanel:getSelectedIndex))
  (values))
(do
  (java_overload KeyboardActionScriptInputJPanel "keyNameJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.okJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:update)
      (: (self:getKeyActionJDialog) "setVisible" false)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "okButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload KeyboardActionScriptInputJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.keyActionJButtonActionPerformed [self evt]
  (: (self:getKeyActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload KeyboardActionScriptInputJPanel "keyActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.normalJRadioButtonActionPerformed [self evt]
  (if (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:isSelected)
    (do
      (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setNormal)
      (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)
      (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "normalJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.releaseJRadioButtonActionPerformed [self evt]
  (if (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:isSelected)
    (do
      (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setRelease true)
      (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setPress false)
      (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)
      (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "releaseJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn KeyboardActionScriptInputJPanel.pressJRadioButtonActionPerformed [self evt]
  (if (self.pressJRadioButton_pKeyboardActionScriptInputJPanel:isSelected)
    (do
      (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setPress true)
      (self.keyActionScriptInputInterface_pKeyboardActionScriptInputJPanel:setRelease false)
      (self.releaseJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false)
      (self.normalJRadioButton_pKeyboardActionScriptInputJPanel:setSelected false))))
(do
  (java_overload KeyboardActionScriptInputJPanel "pressJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
KeyboardActionScriptInputJPanel

