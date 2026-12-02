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
(var ColorAtActionScriptConditionJPanel {})
(tset package.loaded "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel" ColorAtActionScriptConditionJPanel)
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
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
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
(var ColorAtActionScriptConditionInterface (java_lazy "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface"))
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
(set ColorAtActionScriptConditionJPanel.__index ColorAtActionScriptConditionJPanel)
(set ColorAtActionScriptConditionJPanel.className "ColorAtActionScriptConditionJPanel")
(set ColorAtActionScriptConditionJPanel.javaClassName "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel")
(setmetatable ColorAtActionScriptConditionJPanel {"__index" JPanel})
(fn ColorAtActionScriptConditionJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.colorAtActionScriptConditionInterface nil)
    (do
      (set self.colorAtActionScriptConditionInterface nil)))
  (if (= self.blueJLabel nil)
    (do
      (set self.blueJLabel nil)))
  (if (= self.colorAtActionJButton nil)
    (do
      (set self.colorAtActionJButton nil)))
  (if (= self.colorAtActionJDialog nil)
    (do
      (set self.colorAtActionJDialog nil)))
  (if (= self.colorAtXJTextField nil)
    (do
      (set self.colorAtXJTextField nil)))
  (if (= self.colorAtYJTextField nil)
    (do
      (set self.colorAtYJTextField nil)))
  (if (= self.colorRangeJLabel nil)
    (do
      (set self.colorRangeJLabel nil)))
  (if (= self.greenJLabel nil)
    (do
      (set self.greenJLabel nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.locationJLabel nil)
    (do
      (set self.locationJLabel nil)))
  (if (= self.maxBlueJTextField nil)
    (do
      (set self.maxBlueJTextField nil)))
  (if (= self.maxGreenJTextField nil)
    (do
      (set self.maxGreenJTextField nil)))
  (if (= self.maxJLabel nil)
    (do
      (set self.maxJLabel nil)))
  (if (= self.maxRedJTextField nil)
    (do
      (set self.maxRedJTextField nil)))
  (if (= self.minBlueJTextField nil)
    (do
      (set self.minBlueJTextField nil)))
  (if (= self.minGreenJTextField nil)
    (do
      (set self.minGreenJTextField nil)))
  (if (= self.minJLabel nil)
    (do
      (set self.minJLabel nil)))
  (if (= self.minRedJTextField nil)
    (do
      (set self.minRedJTextField nil)))
  (if (= self.okJButton nil)
    (do
      (set self.okJButton nil)))
  (if (= self.redJLabel nil)
    (do
      (set self.redJLabel nil)))
  (if (= self.titleJLabel nil)
    (do
      (set self.titleJLabel nil)))
  (if (= self.xJLabel nil)
    (do
      (set self.xJLabel nil)))
  (if (= self.yJLabel nil)
    (do
      (set self.yJLabel nil))))
(fn ColorAtActionScriptConditionJPanel._jinit [self colorAtActionScriptConditionInterface]
  (java_super_init JPanel self)
  (ColorAtActionScriptConditionJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.colorAtActionScriptConditionInterface colorAtActionScriptConditionInterface)
  (: self "set")
  self)
(fn ColorAtActionScriptConditionJPanel.new [...]
  (var self (setmetatable {} ColorAtActionScriptConditionJPanel))
  (ColorAtActionScriptConditionJPanel._jinit self ...)
  self)
(tset ColorAtActionScriptConditionJPanel "set" (fn [self]
  (var colorRangeInterface (self.colorAtActionScriptConditionInterface:getColorRangeInterface))
  (: (self:getMinRedJTextField) "setText" (tostring (colorRangeInterface:getMinRed)))
  (: (self:getMaxRedJTextField) "setText" (tostring (colorRangeInterface:getMaxRed)))
  (: (self:getMinGreenJTextField) "setText" (tostring (colorRangeInterface:getMinGreen)))
  (: (self:getMaxGreenJTextField) "setText" (tostring (colorRangeInterface:getMaxGreen)))
  (: (self:getMinBlueJTextField) "setText" (tostring (colorRangeInterface:getMinBlue)))
  (: (self:getMaxBlueJTextField) "setText" (tostring (colorRangeInterface:getMaxBlue)))
  (: (self:getColorAtXJTextField) "setText" (tostring (. (self.colorAtActionScriptConditionInterface:getPoint) "x")))
  (: (self:getColorAtYJTextField) "setText" (tostring (. (self.colorAtActionScriptConditionInterface:getPoint) "y")))
  (self.colorAtActionScriptConditionInterface:log)
  (values)))
(java_overload ColorAtActionScriptConditionJPanel "set" 0)
(fn ColorAtActionScriptConditionJPanel.update [self]
  (var colorRangeInterface (self.colorAtActionScriptConditionInterface:getColorRangeInterface))
  (colorRangeInterface:setMinRed ((. (require "allbinary_java") "number_value") (tostring (: (self:getMinRedJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMaxRed ((. (require "allbinary_java") "number_value") (tostring (: (self:getMaxRedJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMinGreen ((. (require "allbinary_java") "number_value") (tostring (: (self:getMinGreenJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMaxGreen ((. (require "allbinary_java") "number_value") (tostring (: (self:getMaxGreenJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMinBlue ((. (require "allbinary_java") "number_value") (tostring (: (self:getMinBlueJTextField) "getText")) "intValue"))
  (colorRangeInterface:setMaxBlue ((. (require "allbinary_java") "number_value") (tostring (: (self:getMaxBlueJTextField) "getText")) "intValue"))
  (var xString (: (self:getColorAtXJTextField) "getText"))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" xString))) (: (StringValidationUtil.getInstance) "isNumber" xString))
    (do
      (tset (self.colorAtActionScriptConditionInterface:getPoint) "x" (math.tointeger (tonumber xString)))))
  (var yString (: (self:getColorAtYJTextField) "getText"))
  (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" yString))) (: (StringValidationUtil.getInstance) "isNumber" yString))
    (do
      (tset (self.colorAtActionScriptConditionInterface:getPoint) "y" (math.tointeger (tonumber xString)))))
  (self.colorAtActionScriptConditionInterface:log)
  (values))
(java_overload ColorAtActionScriptConditionJPanel "update" 0)
(fn ColorAtActionScriptConditionJPanel.getColorAtXJTextField [self]
  self.colorAtXJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getColorAtXJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setColorAtXJTextField [self colorAtXJTextField]
  (set self.colorAtXJTextField colorAtXJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setColorAtXJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getColorAtYJTextField [self]
  self.colorAtYJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getColorAtYJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setColorAtYJTextField [self colorAtYJTextField]
  (set self.colorAtYJTextField colorAtYJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setColorAtYJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getMaxBlueJTextField [self]
  self.maxBlueJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getMaxBlueJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setMaxBlueJTextField [self maxBlueJTextField]
  (set self.maxBlueJTextField maxBlueJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMaxBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getMaxGreenJTextField [self]
  self.maxGreenJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getMaxGreenJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setMaxGreenJTextField [self maxGreenJTextField]
  (set self.maxGreenJTextField maxGreenJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMaxGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getMaxRedJTextField [self]
  self.maxRedJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getMaxRedJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setMaxRedJTextField [self maxRedJTextField]
  (set self.maxRedJTextField maxRedJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMaxRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getMinBlueJTextField [self]
  self.minBlueJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getMinBlueJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setMinBlueJTextField [self minBlueJTextField]
  (set self.minBlueJTextField minBlueJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMinBlueJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getMinGreenJTextField [self]
  self.minGreenJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getMinGreenJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setMinGreenJTextField [self minGreenJTextField]
  (set self.minGreenJTextField minGreenJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMinGreenJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getMinRedJTextField [self]
  self.minRedJTextField)
(java_overload ColorAtActionScriptConditionJPanel "getMinRedJTextField" 0)
(fn ColorAtActionScriptConditionJPanel.setMinRedJTextField [self minRedJTextField]
  (set self.minRedJTextField minRedJTextField))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setMinRedJTextField" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JTextField"))))))
(fn ColorAtActionScriptConditionJPanel.getYJLabel [self]
  self.yJLabel)
(java_overload ColorAtActionScriptConditionJPanel "getYJLabel" 0)
(fn ColorAtActionScriptConditionJPanel.setYJLabel [self yJLabel]
  (set self.yJLabel yJLabel))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setYJLabel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JLabel"))))))
(fn ColorAtActionScriptConditionJPanel.getColorAtActionJDialog [self]
  self.colorAtActionJDialog)
(java_overload ColorAtActionScriptConditionJPanel "getColorAtActionJDialog" 0)
(fn ColorAtActionScriptConditionJPanel.setColorAtActionJDialog [self colorAtActionJDialog]
  (set self.colorAtActionJDialog colorAtActionJDialog))
(do
  (java_overload ColorAtActionScriptConditionJPanel "setColorAtActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog"))))))
(fn ColorAtActionScriptConditionJPanel.initComponents [self]
  (set self.colorAtActionJDialog (JDialog.new))
  (set self.titleJLabel (JLabel.new))
  (set self.locationJLabel (JLabel.new))
  (set self.colorAtXJTextField (JTextField.new))
  (set self.xJLabel (JLabel.new))
  (set self.yJLabel (JLabel.new))
  (set self.colorAtYJTextField (JTextField.new))
  (set self.colorRangeJLabel (JLabel.new))
  (set self.redJLabel (JLabel.new))
  (set self.minJLabel (JLabel.new))
  (set self.maxJLabel (JLabel.new))
  (set self.greenJLabel (JLabel.new))
  (set self.blueJLabel (JLabel.new))
  (set self.minRedJTextField (JTextField.new))
  (set self.maxRedJTextField (JTextField.new))
  (set self.maxGreenJTextField (JTextField.new))
  (set self.minBlueJTextField (JTextField.new))
  (set self.maxBlueJTextField (JTextField.new))
  (set self.okJButton (JButton.new))
  (set self.minGreenJTextField (JTextField.new))
  (set self.colorAtActionJButton (JButton.new))
  (set self.jLabel1 (JLabel.new))
  (self.colorAtActionJDialog:setMinimumSize (Dimension.new 350 250))
  (self.titleJLabel:setText "              Color At Action Options            ")
  (self.locationJLabel:setText "Location:")
  (self.xJLabel:setText "X:")
  (self.yJLabel:setText "Y:")
  (self.colorRangeJLabel:setText "Color Range")
  (self.redJLabel:setText "Red:")
  (self.minJLabel:setText "Minimum")
  (self.maxJLabel:setText "Maximum")
  (self.greenJLabel:setText "Green:")
  (self.blueJLabel:setText "Blue:")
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
  (var colorAtActionJDialogLayout (GroupLayout.new (self.colorAtActionJDialog:getContentPane)))
  (: (self.colorAtActionJDialog:getContentPane) "setLayout" colorAtActionJDialogLayout)
  (colorAtActionJDialogLayout:setHorizontalGroup (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.okJButton) "addGroup" (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addGroup" (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.blueJLabel) "addComponent" self.greenJLabel) "addComponent" self.redJLabel) "addComponent" self.colorRangeJLabel)) "addGap" 29 29 29)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addComponent" self.locationJLabel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.xJLabel) "addGap" 18 18 18))) "addGroup" (: (: (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.minBlueJTextField GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.minGreenJTextField GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.minJLabel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.minRedJTextField GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.colorAtXJTextField GroupLayout.DEFAULT_SIZE 40 (. (require "java.lang.Short") "MAX_VALUE"))) "addGap" 16 16 16))) "addGap" 6 6 6) "addComponent" self.yJLabel) "addGap" 24 24 24) "addGroup" (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.maxJLabel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" GroupLayout.Alignment.LEADING (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGap" 1 1 1) "addGroup" (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.maxBlueJTextField GroupLayout.Alignment.TRAILING) "addComponent" self.maxRedJTextField GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 43 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.maxGreenJTextField GroupLayout.Alignment.TRAILING GroupLayout.PREFERRED_SIZE 43 GroupLayout.PREFERRED_SIZE))) "addComponent" self.colorAtYJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 44 (. (require "java.lang.Short") "MAX_VALUE"))) "addGap" 22 22 22)) "addGroup" GroupLayout.Alignment.TRAILING (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel) "addGap" 33 33 33)))))
  (colorAtActionJDialogLayout:setVerticalGroup (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.titleJLabel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGap" 15 15 15) "addGroup" (: (: (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.xJLabel) "addComponent" self.locationJLabel) "addComponent" self.colorAtXJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.yJLabel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.minJLabel) "addComponent" self.colorRangeJLabel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.minRedJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.redJLabel)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.greenJLabel) "addComponent" self.minGreenJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (colorAtActionJDialogLayout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.blueJLabel) "addComponent" self.minBlueJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 17 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.okJButton)) "addGroup" (: (: (: (: (: (: (: (: (: (: (colorAtActionJDialogLayout:createSequentialGroup) "addGap" 14 14 14) "addComponent" self.colorAtYJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxJLabel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxRedJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxGreenJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.maxBlueJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) "addContainerGap")))
  (self:setPreferredSize (Dimension.new 100 0))
  (self.colorAtActionJButton:setText "Edit")
  (self.colorAtActionJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.colorAtActionJButtonActionPerformed self) java_outer_self) "colorAtActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel1:setText "Color At:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 15 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.colorAtActionJButton)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.colorAtActionJButton)))
  (values))
(java_overload ColorAtActionScriptConditionJPanel "initComponents" 0)
(fn ColorAtActionScriptConditionJPanel.okJButtonActionPerformed [self evt]
  (self:update)
  (: (self:getColorAtActionJDialog) "setVisible" false)
  (values))
(do
  (java_overload ColorAtActionScriptConditionJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ColorAtActionScriptConditionJPanel.colorAtActionJButtonActionPerformed [self evt]
  (: (self:getColorAtActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload ColorAtActionScriptConditionJPanel "colorAtActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
ColorAtActionScriptConditionJPanel

