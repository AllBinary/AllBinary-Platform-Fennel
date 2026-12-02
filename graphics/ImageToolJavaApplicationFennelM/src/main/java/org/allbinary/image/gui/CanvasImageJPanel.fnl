;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.image.gui
(var CanvasImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.CanvasImageJPanel" CanvasImageJPanel)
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
(var Graphics (java_lazy "java.awt.Graphics"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var RenderedImage (java_lazy "java.awt.image.RenderedImage"))
(var File (java_lazy "java.io.File"))
(var IOException (java_lazy "java.io.IOException"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CanvasExpandUtil (java_lazy "org.allbinary.media.image.CanvasExpandUtil"))
(var CanvasTrimUtil (java_lazy "org.allbinary.media.image.CanvasTrimUtil"))
(var ImageProcessedVisitor (java_lazy "org.allbinary.media.image.ImageProcessedVisitor"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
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
(set CanvasImageJPanel.__index CanvasImageJPanel)
(set CanvasImageJPanel.className "CanvasImageJPanel")
(set CanvasImageJPanel.javaClassName "org.allbinary.image.gui.CanvasImageJPanel")
(setmetatable CanvasImageJPanel {"__index" JPanel})
(set CanvasImageJPanel.java_implements " ImageProcessedVisitor ")
(do
  (set CanvasImageJPanel.java_interfaces (fn []
      [ImageProcessedVisitor])))
(fn CanvasImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.imageStrings (ImageStrings.getInstance))
  (if (= self.imageProcessorInput nil)
    (do
      (set self.imageProcessorInput nil)))
  (if (= self.result nil)
    (do
      (set self.result nil)))
  (if (= self.generateJButton nil)
    (do
      (set self.generateJButton nil)))
  (if (= self.heightReductionTextField nil)
    (do
      (set self.heightReductionTextField nil)))
  (if (= self.heightReductionTextField1 nil)
    (do
      (set self.heightReductionTextField1 nil)))
  (if (= self.jLabel4 nil)
    (do
      (set self.jLabel4 nil)))
  (if (= self.jLabel5 nil)
    (do
      (set self.jLabel5 nil)))
  (if (= self.jLabel6 nil)
    (do
      (set self.jLabel6 nil)))
  (if (= self.jLabel7 nil)
    (do
      (set self.jLabel7 nil)))
  (if (= self.jLabel8 nil)
    (do
      (set self.jLabel8 nil)))
  (if (= self.jPanel1 nil)
    (do
      (set self.jPanel1 nil)))
  (if (= self.jPanel2 nil)
    (do
      (set self.jPanel2 nil)))
  (if (= self.widthReductionTextField nil)
    (do
      (set self.widthReductionTextField nil)))
  (if (= self.widthReductionTextField1 nil)
    (do
      (set self.widthReductionTextField1 nil)))
  (if (= self.writeOverOriginalJCheckBox nil)
    (do
      (set self.writeOverOriginalJCheckBox nil))))
(fn CanvasImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (CanvasImageJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput imageProcessorInput)
  self)
(fn CanvasImageJPanel.new [...]
  (var self (setmetatable {} CanvasImageJPanel))
  (CanvasImageJPanel._jinit self ...)
  self)
(fn CanvasImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and Thread.new (Thread.new)) (setmetatable {} {"__index" Thread})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var canvasTrimUtil (CanvasTrimUtil.getInstance))
      (var canvasExpandUtil (CanvasExpandUtil.getInstance))
      (var leftReduction (tostring (java_outer_self.widthReductionTextField1:getText)))
      (var topReduction (tostring (java_outer_self.heightReductionTextField1:getText)))
      (var widthReduction (tostring (java_outer_self.widthReductionTextField:getText)))
      (var heightReduction (tostring (java_outer_self.heightReductionTextField:getText)))
      (if (or (or (or (<= leftReduction 0) (<= topReduction 0)) (<= widthReduction 0)) (<= heightReduction 0))
        (do
          (canvasTrimUtil:process (java_outer_self:getImageProcessorInput) (- leftReduction) (- topReduction) (- widthReduction) (- heightReduction) java_outer_self))
        (do
          (canvasExpandUtil:process (java_outer_self:getImageProcessorInput) leftReduction topReduction java_outer_self))))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (logUtil:put java_outer_self.commonStrings.EXCEPTION self java_outer_self.commonStrings.RUN e))))
      (java_overload o "run" 0)
      o)) "start")
  (values))
(java_overload CanvasImageJPanel "process" 0)
(fn CanvasImageJPanel.initComponents [self]
  (set self.writeOverOriginalJCheckBox (JCheckBox.new))
  (set self.jPanel1 ((fn []
      (var java_outer_self self)
      (var o (or (and JPanel.new (JPanel.new)) (setmetatable {} {"__index" JPanel})))
      (fn o.paint [self graphics]
        (if (not (rawequal java_outer_self.result nil))
          (do
            (graphics:drawImage java_outer_self.result 0 0 (java_outer_self.result:getWidth nil) (java_outer_self.result:getHeight nil) nil))))
      (java_overload o "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))))
      o)))
  (set self.generateJButton (JButton.new))
  (set self.jLabel4 (JLabel.new))
  (set self.jPanel2 (JPanel.new))
  (set self.jLabel5 (JLabel.new))
  (set self.widthReductionTextField (JTextField.new))
  (set self.jLabel6 (JLabel.new))
  (set self.heightReductionTextField (JTextField.new))
  (set self.widthReductionTextField1 (JTextField.new))
  (set self.jLabel7 (JLabel.new))
  (set self.jLabel8 (JLabel.new))
  (set self.heightReductionTextField1 (JTextField.new))
  (self.writeOverOriginalJCheckBox:setSelected true)
  (self.writeOverOriginalJCheckBox:setText "Write Over Original")
  (self.writeOverOriginalJCheckBox:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.writeOverOriginalJCheckBoxActionPerformed self) java_outer_self) "writeOverOriginalJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var jPanel1Layout (GroupLayout.new self.jPanel1))
  (self.jPanel1:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 0 (. (require "java.lang.Short") "MAX_VALUE")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGap" 0 196 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.generateJButton:setText "Generate")
  (self.generateJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateJButtonActionPerformed self) java_outer_self) "generateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel4:setText "Results:")
  (self.jLabel5:setText "Right:")
  (self.widthReductionTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.widthReductionTextField:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.widthReductionTextFieldActionPerformed self) java_outer_self) "widthReductionTextFieldActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel6:setText "Bottom")
  (self.heightReductionTextField:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.widthReductionTextField1:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (self.widthReductionTextField1:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.widthReductionTextField1ActionPerformed self) java_outer_self) "widthReductionTextField1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel7:setText "Top")
  (self.jLabel8:setText "Left:")
  (self.heightReductionTextField1:setText (. (CommonPhoneStrings.getInstance) "ZERO"))
  (var jPanel2Layout (GroupLayout.new self.jPanel2))
  (self.jPanel2:setLayout jPanel2Layout)
  (jPanel2Layout:setHorizontalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (: (jPanel2Layout:createSequentialGroup) "addContainerGap") "addComponent" self.jLabel8) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.widthReductionTextField1 GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel5) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.widthReductionTextField GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel7) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.heightReductionTextField1 GroupLayout.PREFERRED_SIZE 46 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel6) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.heightReductionTextField GroupLayout.PREFERRED_SIZE 46 GroupLayout.PREFERRED_SIZE) "addContainerGap" 140 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel2Layout:setVerticalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" GroupLayout.Alignment.TRAILING (: (: (jPanel2Layout:createSequentialGroup) "addGap" 0 16 (. (require "java.lang.Short") "MAX_VALUE")) "addGroup" (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel6) "addComponent" self.heightReductionTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel8) "addComponent" self.widthReductionTextField1 GroupLayout.PREFERRED_SIZE 22 GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel7) "addComponent" self.heightReductionTextField1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addGroup" (: (: (jPanel2Layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel5) "addComponent" self.widthReductionTextField GroupLayout.PREFERRED_SIZE 22 GroupLayout.PREFERRED_SIZE)))))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addComponent" self.jPanel2 GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addGap" 78 78 78)) "addGroup" (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addContainerGap") "addComponent" self.jPanel1 GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel4) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.writeOverOriginalJCheckBox) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.generateJButton))) "addGap" 0 0 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addComponent" self.jPanel2 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.generateJButton) "addComponent" self.writeOverOriginalJCheckBox)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jLabel4) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.jPanel1 GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload CanvasImageJPanel "initComponents" 0)
(fn CanvasImageJPanel.writeOverOriginalJCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload CanvasImageJPanel "writeOverOriginalJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn CanvasImageJPanel.generateJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload CanvasImageJPanel "generateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn CanvasImageJPanel.widthReductionTextFieldActionPerformed [self evt] nil)
(do
  (java_overload CanvasImageJPanel "widthReductionTextFieldActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn CanvasImageJPanel.widthReductionTextField1ActionPerformed [self evt] nil)
(do
  (java_overload CanvasImageJPanel "widthReductionTextField1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn CanvasImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput)
(java_overload CanvasImageJPanel "getImageProcessorInput" 0)
(fn CanvasImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput imageProcessorInput))
(do
  (java_overload CanvasImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput"))))))
(fn CanvasImageJPanel.visit [self generatedBufferedImage name index]
  (self.logUtil:putF self.commonStrings.VISIT self self.commonStrings.VISIT)
  (set self.result generatedBufferedImage)
  (: (self:getParent) "repaint")
  (var file (. (self.imageProcessorInput:getFiles) (+ index 1)))
  (if (not (pick-values 1 (self.writeOverOriginalJCheckBox:isSelected)))
    (do
      (var filePath (file:getAbsolutePath))
      (var extensionIndex (- (or (string.find filePath self.imageStrings.PNG_EXTENSION 1 true) 0) 1))
      (set filePath (tostring (: (: (: (: (StringMaker.new) "append" (string.sub filePath (+ 0 1) extensionIndex)) "append" self.commonSeps.UNDERSCORE) "append" name) "append" self.imageStrings.PNG_EXTENSION)))
      (set file (File.new filePath))))
  (var isWritten (ImageIO.write self.result self.imageStrings.PNG file))
  (self.logUtil:putF (tostring (: (: (: (: (StringMaker.new) "append" "File: ") "append" (: (StringUtil.getInstance) "toString" file)) "append" " Wrote: ") "appendboolean" isWritten)) self self.commonStrings.RUN)
  (values))
(do
  (java_overload CanvasImageJPanel "visit" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BufferedImage"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number")))))
CanvasImageJPanel

