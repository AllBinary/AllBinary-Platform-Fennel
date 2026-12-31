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
(var MouseActionScriptInputJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel" MouseActionScriptInputJPanel)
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
(set MouseActionScriptInputJPanel.__index MouseActionScriptInputJPanel)
(set MouseActionScriptInputJPanel.className "MouseActionScriptInputJPanel")
(set MouseActionScriptInputJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel")
(setmetatable MouseActionScriptInputJPanel {"__index" JPanel})
(fn MouseActionScriptInputJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pMouseActionScriptInputJPanel (CommonStrings.getInstance))
  (if (= self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel nil)
    (do
      (set self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel nil)))
  (if (= self.button1JCheckBox_pMouseActionScriptInputJPanel nil)
    (do
      (set self.button1JCheckBox_pMouseActionScriptInputJPanel nil)))
  (if (= self.button2JCheckBox_pMouseActionScriptInputJPanel nil)
    (do
      (set self.button2JCheckBox_pMouseActionScriptInputJPanel nil)))
  (if (= self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel nil)
    (do
      (set self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel nil)))
  (if (= self.inputTypeJLabel_pMouseActionScriptInputJPanel nil)
    (do
      (set self.inputTypeJLabel_pMouseActionScriptInputJPanel nil)))
  (if (= self.jLabel1_pMouseActionScriptInputJPanel nil)
    (do
      (set self.jLabel1_pMouseActionScriptInputJPanel nil)))
  (if (= self.jLabel2_pMouseActionScriptInputJPanel nil)
    (do
      (set self.jLabel2_pMouseActionScriptInputJPanel nil)))
  (if (= self.jLabel3_pMouseActionScriptInputJPanel nil)
    (do
      (set self.jLabel3_pMouseActionScriptInputJPanel nil)))
  (if (= self.jLabel4_pMouseActionScriptInputJPanel nil)
    (do
      (set self.jLabel4_pMouseActionScriptInputJPanel nil)))
  (if (= self.jLabel5_pMouseActionScriptInputJPanel nil)
    (do
      (set self.jLabel5_pMouseActionScriptInputJPanel nil)))
  (if (= self.jLabel6_pMouseActionScriptInputJPanel nil)
    (do
      (set self.jLabel6_pMouseActionScriptInputJPanel nil)))
  (if (= self.mouseActionJButton_pMouseActionScriptInputJPanel nil)
    (do
      (set self.mouseActionJButton_pMouseActionScriptInputJPanel nil)))
  (if (= self.mouseActionJDialog_pMouseActionScriptInputJPanel nil)
    (do
      (set self.mouseActionJDialog_pMouseActionScriptInputJPanel nil)))
  (if (= self.mouseDelayJTextField_pMouseActionScriptInputJPanel nil)
    (do
      (set self.mouseDelayJTextField_pMouseActionScriptInputJPanel nil)))
  (if (= self.mouseXJTextField_pMouseActionScriptInputJPanel nil)
    (do
      (set self.mouseXJTextField_pMouseActionScriptInputJPanel nil)))
  (if (= self.mouseYJTextField_pMouseActionScriptInputJPanel nil)
    (do
      (set self.mouseYJTextField_pMouseActionScriptInputJPanel nil)))
  (if (= self.okJButton_pMouseActionScriptInputJPanel nil)
    (do
      (set self.okJButton_pMouseActionScriptInputJPanel nil)))
  (if (= self.titleJLabel_pMouseActionScriptInputJPanel nil)
    (do
      (set self.titleJLabel_pMouseActionScriptInputJPanel nil))))
(fn MouseActionScriptInputJPanel._jinit [self mouseActionScriptInputInterface]
  (java_super_init JPanel self)
  (MouseActionScriptInputJPanel._init_fields self)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") mouseActionScriptInputInterface)) self self.commonStrings_pMouseActionScriptInputJPanel.CONSTRUCTOR)
  (self:initComponents)
  (set self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel mouseActionScriptInputInterface)
  (var defaultComboBoxModel (DefaultComboBoxModel.new))
  (defaultComboBoxModel:addElement TempInputRobotNames.LOW_NAME)
  (defaultComboBoxModel:addElement TempInputRobotNames.SYS_NAME)
  (defaultComboBoxModel:addElement InputRobot.NAME)
  (self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel:setModel defaultComboBoxModel)
  (: self "set")
  self)
(fn MouseActionScriptInputJPanel.new [...]
  (var self (setmetatable {} MouseActionScriptInputJPanel))
  (MouseActionScriptInputJPanel._jinit self ...)
  self)
(tset MouseActionScriptInputJPanel "set" (fn [self]
  (var inputTypeComboBoxModel (self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel:getModel))
  (inputTypeComboBoxModel:setSelectedItem (: (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getInputRobotInterface) "getName"))
  (if (not (rawequal (band (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON1_MASK) 0))
    (do
      (self.button1JCheckBox_pMouseActionScriptInputJPanel:setSelected true))
    (do
      (self.button1JCheckBox_pMouseActionScriptInputJPanel:setSelected false)))
  (if (not (rawequal (band (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON2_MASK) 0))
    (do
      (self.button2JCheckBox_pMouseActionScriptInputJPanel:setSelected true))
    (do
      (self.button2JCheckBox_pMouseActionScriptInputJPanel:setSelected false)))
  (self.mouseDelayJTextField_pMouseActionScriptInputJPanel:setText ((. (require "java.lang.Integer") "toString") (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getTime)))
  (self.mouseXJTextField_pMouseActionScriptInputJPanel:setText ((. (require "java.lang.Integer") "toString") (. (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getPoint) "x")))
  (self.mouseYJTextField_pMouseActionScriptInputJPanel:setText ((. (require "java.lang.Integer") "toString") (. (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getPoint) "y")))
  (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:log)
  (values)))
(java_overload MouseActionScriptInputJPanel "set" 0 nil "")
(fn MouseActionScriptInputJPanel.updateInputType [self]
  (var comboBoxModel (self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel:getModel))
  (var selectedItem (comboBoxModel:getSelectedItem))
  (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" selectedItem)))
    (do
      (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:setInputRobotInterface (: (InputRobotFactory.getInstance) "get" selectedItem)))))
(java_overload MouseActionScriptInputJPanel "updateInputType" 0 nil "")
(fn MouseActionScriptInputJPanel.update [self]
  (self:updateInputType)
  (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:setTime ((. (require "java.lang.Integer") "valueOf") (self.mouseDelayJTextField_pMouseActionScriptInputJPanel:getText)))
  (self.logUtil:putF (.. "Button State: " ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks))) self "update")
  (if (self.button1JCheckBox_pMouseActionScriptInputJPanel:isSelected)
    (do
      (if (rawequal (band (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON1_MASK) 0)
        (do
          (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:setButtonClicks (bor (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON1_MASK))
          (self.logUtil:putF (.. "Button 1 Selected: " ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks))) self "update"))))
    (do
      (if (not (rawequal (band (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON1_MASK) 0))
        (do
          (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:setButtonClicks (bxor (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON1_MASK))
          (self.logUtil:putF (.. "Button 1 Deselected: " ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks))) self "update")))))
  (if (self.button2JCheckBox_pMouseActionScriptInputJPanel:isSelected)
    (do
      (if (rawequal (band (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON2_MASK) 0)
        (do
          (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:setButtonClicks (bor (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON2_MASK))
          (self.logUtil:putF (.. "Button 2 Selected: " ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks))) self "update"))))
    (do
      (if (not (rawequal (band (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON2_MASK) 0))
        (do
          (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:setButtonClicks (bxor (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks) InputEvent.BUTTON2_MASK))
          (self.logUtil:putF (.. "Button 2 Deselected: " ((. (require "allbinary_java") "to_string") (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getButtonClicks))) self "update")))))
  (var mouseXString (self.mouseXJTextField_pMouseActionScriptInputJPanel:getText))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" mouseXString))) (: (StringValidationUtil.getInstance) "isNumber" mouseXString))
    (do
      (do
        (var java_o (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getPoint))
        (set java_o.x ((. (require "java.lang.Integer") "parseInt") mouseXString)))))
  (var mouseYString (self.mouseYJTextField_pMouseActionScriptInputJPanel:getText))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" mouseYString))) (: (StringValidationUtil.getInstance) "isNumber" mouseYString))
    (do
      (do
        (var java_o (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:getPoint))
        (set java_o.y ((. (require "java.lang.Integer") "parseInt") mouseYString)))))
  (self.mouseActionScriptInputInterface_pMouseActionScriptInputJPanel:log)
  (values))
(java_overload MouseActionScriptInputJPanel "update" 0 nil "")
(fn MouseActionScriptInputJPanel.getMouseActionJDialog [self]
  self.mouseActionJDialog_pMouseActionScriptInputJPanel)
(java_overload MouseActionScriptInputJPanel "getMouseActionJDialog" 0 nil "")
(fn MouseActionScriptInputJPanel.setMouseActionJDialog [self mouseActionJDialog]
  (set self.mouseActionJDialog_pMouseActionScriptInputJPanel mouseActionJDialog))
(do
  (java_overload MouseActionScriptInputJPanel "setMouseActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog")))) "ClassOrInterfaceType:JDialog"))
(fn MouseActionScriptInputJPanel.initComponents [self]
  (set self.mouseActionJDialog_pMouseActionScriptInputJPanel (JDialog.new))
  (set self.titleJLabel_pMouseActionScriptInputJPanel (JLabel.new))
  (set self.okJButton_pMouseActionScriptInputJPanel (JButton.new))
  (set self.jLabel2_pMouseActionScriptInputJPanel (JLabel.new))
  (set self.jLabel3_pMouseActionScriptInputJPanel (JLabel.new))
  (set self.button1JCheckBox_pMouseActionScriptInputJPanel (JCheckBox.new))
  (set self.button2JCheckBox_pMouseActionScriptInputJPanel (JCheckBox.new))
  (set self.jLabel4_pMouseActionScriptInputJPanel (JLabel.new))
  (set self.mouseXJTextField_pMouseActionScriptInputJPanel (JTextField.new))
  (set self.jLabel5_pMouseActionScriptInputJPanel (JLabel.new))
  (set self.mouseYJTextField_pMouseActionScriptInputJPanel (JTextField.new))
  (set self.inputTypeJLabel_pMouseActionScriptInputJPanel (JLabel.new))
  (set self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel (JComboBox.new))
  (set self.jLabel6_pMouseActionScriptInputJPanel (JLabel.new))
  (set self.mouseDelayJTextField_pMouseActionScriptInputJPanel (JTextField.new))
  (set self.mouseActionJButton_pMouseActionScriptInputJPanel (JButton.new))
  (set self.jLabel1_pMouseActionScriptInputJPanel (JLabel.new))
  (self.mouseActionJDialog_pMouseActionScriptInputJPanel:setMinimumSize (Dimension.new 275 185))
  (self.titleJLabel_pMouseActionScriptInputJPanel:setText "Mouse Input Options")
  (self.okJButton_pMouseActionScriptInputJPanel:setText "OK")
  (self.okJButton_pMouseActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel2_pMouseActionScriptInputJPanel:setText "Buttons:")
  (self.jLabel3_pMouseActionScriptInputJPanel:setText "Move To:")
  (self.button1JCheckBox_pMouseActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ONE"))
  (self.button1JCheckBox_pMouseActionScriptInputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.button1JCheckBox_pMouseActionScriptInputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.button2JCheckBox_pMouseActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "TWO"))
  (self.button2JCheckBox_pMouseActionScriptInputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.button2JCheckBox_pMouseActionScriptInputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.button2JCheckBox_pMouseActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.button2JCheckBoxActionPerformed self) java_outer_self) "button2JCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel4_pMouseActionScriptInputJPanel:setText "x:")
  (self.mouseXJTextField_pMouseActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.jLabel5_pMouseActionScriptInputJPanel:setText "y:")
  (self.mouseYJTextField_pMouseActionScriptInputJPanel:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.inputTypeJLabel_pMouseActionScriptInputJPanel:setText "Input Type:")
  (self.jLabel6_pMouseActionScriptInputJPanel:setText "Delay:")
  (self.mouseDelayJTextField_pMouseActionScriptInputJPanel:setText "100")
  (var mouseActionJDialogLayout (GroupLayout.new (self.mouseActionJDialog_pMouseActionScriptInputJPanel:getContentPane)))
  (: (self.mouseActionJDialog_pMouseActionScriptInputJPanel:getContentPane) "setLayout" mouseActionJDialogLayout)
  (mouseActionJDialogLayout:setHorizontalGroup (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.inputTypeJLabel_pMouseActionScriptInputJPanel) "addGroup" GroupLayout.Alignment.TRAILING (: (: (mouseActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.jLabel2_pMouseActionScriptInputJPanel) "addGap" 25 25 25)) "addGroup" (: (: (mouseActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel3_pMouseActionScriptInputJPanel) "addComponent" self.jLabel6_pMouseActionScriptInputJPanel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED))) "addGroup" (: (: (: (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.mouseDelayJTextField_pMouseActionScriptInputJPanel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 154 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel_pMouseActionScriptInputJPanel) "addGap" 45 45 45)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (mouseActionJDialogLayout:createSequentialGroup) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel 0 154 (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.button1JCheckBox_pMouseActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.button2JCheckBox_pMouseActionScriptInputJPanel)) "addGroup" (: (: (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addGroup" (: (: (mouseActionJDialogLayout:createSequentialGroup) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.okJButton_pMouseActionScriptInputJPanel)) "addGroup" (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.jLabel4_pMouseActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 5 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.mouseXJTextField_pMouseActionScriptInputJPanel GroupLayout.PREFERRED_SIZE 59 GroupLayout.PREFERRED_SIZE))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel5_pMouseActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.mouseYJTextField_pMouseActionScriptInputJPanel GroupLayout.DEFAULT_SIZE 62 (. (require "java.lang.Short") "MAX_VALUE")))))) "addContainerGap")))
  (mouseActionJDialogLayout:setVerticalGroup (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (mouseActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel_pMouseActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.inputTypeJLabel_pMouseActionScriptInputJPanel) "addComponent" self.inputAutomationTypeJComboBox_pMouseActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel2_pMouseActionScriptInputJPanel GroupLayout.PREFERRED_SIZE 15 GroupLayout.PREFERRED_SIZE) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.button1JCheckBox_pMouseActionScriptInputJPanel) "addComponent" self.button2JCheckBox_pMouseActionScriptInputJPanel))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel6_pMouseActionScriptInputJPanel) "addComponent" self.mouseDelayJTextField_pMouseActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (mouseActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel3_pMouseActionScriptInputJPanel) "addComponent" self.jLabel4_pMouseActionScriptInputJPanel) "addComponent" self.jLabel5_pMouseActionScriptInputJPanel) "addComponent" self.mouseYJTextField_pMouseActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.mouseXJTextField_pMouseActionScriptInputJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.okJButton_pMouseActionScriptInputJPanel) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.mouseActionJButton_pMouseActionScriptInputJPanel:setText "Edit")
  (self.mouseActionJButton_pMouseActionScriptInputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.mouseActionJButtonActionPerformed self) java_outer_self) "mouseActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel1_pMouseActionScriptInputJPanel:setText "Mouse:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1_pMouseActionScriptInputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 36 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.mouseActionJButton_pMouseActionScriptInputJPanel)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pMouseActionScriptInputJPanel) "addComponent" self.mouseActionJButton_pMouseActionScriptInputJPanel)))
  (values))
(java_overload MouseActionScriptInputJPanel "initComponents" 0 nil "")
(fn MouseActionScriptInputJPanel.button2JCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload MouseActionScriptInputJPanel "button2JCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MouseActionScriptInputJPanel.okJButtonActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:update)
      (: (self:getMouseActionJDialog) "setVisible" false)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings_pMouseActionScriptInputJPanel.EXCEPTION self "okButtonActionPerformed" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload MouseActionScriptInputJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MouseActionScriptInputJPanel.mouseActionJButtonActionPerformed [self evt]
  (: (self:getMouseActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload MouseActionScriptInputJPanel "mouseActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
MouseActionScriptInputJPanel

