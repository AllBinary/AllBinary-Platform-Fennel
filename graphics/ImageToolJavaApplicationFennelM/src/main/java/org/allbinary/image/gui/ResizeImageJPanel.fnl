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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ResizeImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.ResizeImageJPanel" ResizeImageJPanel)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var Raster (java_lazy "java.awt.image.Raster"))
(var File (java_lazy "java.io.File"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var FileWrapperUtil (java_lazy "org.allbinary.logic.io.file.FileWrapperUtil"))
(var ImagePersistanceUtil (java_lazy "org.allbinary.media.image.ImagePersistanceUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set ResizeImageJPanel.__index ResizeImageJPanel)
(set ResizeImageJPanel.className "ResizeImageJPanel")
(set ResizeImageJPanel.javaClassName "org.allbinary.image.gui.ResizeImageJPanel")
(setmetatable ResizeImageJPanel {"__index" JPanel})
(set ResizeImageJPanel.java_implements " ImageProcessorInputCompositeInterface ")
(do
  (set ResizeImageJPanel.java_interfaces (fn []
      [ImageProcessorInputCompositeInterface])))
(fn ResizeImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.imageProcessorInput nil)
    (do
      (set self.imageProcessorInput nil)))
  (if (= self.aboveJButton nil)
    (do
      (set self.aboveJButton nil)))
  (if (= self.adjustFor16AboveJButton nil)
    (do
      (set self.adjustFor16AboveJButton nil)))
  (if (= self.adjustFor16BelowJButton nil)
    (do
      (set self.adjustFor16BelowJButton nil)))
  (if (= self.floatPercentJTextField nil)
    (do
      (set self.floatPercentJTextField nil)))
  (if (= self.jComboBox1 nil)
    (do
      (set self.jComboBox1 nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel2 nil)
    (do
      (set self.jLabel2 nil)))
  (if (= self.jLabel3 nil)
    (do
      (set self.jLabel3 nil)))
  (if (= self.jTextField1 nil)
    (do
      (set self.jTextField1 nil)))
  (if (= self.jTextField2 nil)
    (do
      (set self.jTextField2 nil)))
  (if (= self.updateJButton nil)
    (do
      (set self.updateJButton nil))))
(fn ResizeImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (ResizeImageJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput imageProcessorInput)
  (var numberStringArray (java_new_array nil 101))
  (tset numberStringArray 1 (tostring (- 1)))
  (for [index 1 (- 100 1)]
    (tset numberStringArray (+ index 1) (tostring index)))
  (self.jComboBox1:setModel (DefaultComboBoxModel.new numberStringArray))
  (var araster (: (. (self.imageProcessorInput:getBufferedImageArray) 1) "getAlphaRaster"))
  (if (rawequal araster nil)
    (do
      (print "there is no Alpha channel!!!!!!!!!"))
    (do
      (print "Alpha channel found !")))
  self)
(fn ResizeImageJPanel.new [...]
  (var self (setmetatable {} ResizeImageJPanel))
  (ResizeImageJPanel._jinit self ...)
  self)
(fn ResizeImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and Thread.new (Thread.new)) (setmetatable {} {"__index" Thread})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageUtil (ImageUtil.getInstance))
      (var percent (tostring (java_outer_self.jComboBox1:getSelectedItem)))
      (var percentAsFloat (tonumber (java_outer_self.floatPercentJTextField:getText)))
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var files (imageProcessorInput:getFiles))
      (var generatedBufferedImageArray nil)
      (if (not (rawequal ((. (require "allbinary_java") "number_value") percentAsFloat "intValue") (- 1)))
        (do
          (set generatedBufferedImageArray (imageUtil:createBufferedImage2 (imageProcessorInput:getBufferedImageArray) percentAsFloat true))) (not (rawequal ((. (require "allbinary_java") "number_value") percent "intValue") (- 1)))
        (do
          (set generatedBufferedImageArray (imageUtil:createBufferedImageForResize (imageProcessorInput:getBufferedImageArray) percent true)))
        (do
          (var width (tostring (java_outer_self.jTextField1:getText)))
          (var height (tostring (java_outer_self.jTextField2:getText)))
          (set generatedBufferedImageArray (imageUtil:createBufferedImage3 (imageProcessorInput:getBufferedImageArray) width height true))))
      (var araster (: (. generatedBufferedImageArray 1) "getAlphaRaster"))
      (if (rawequal araster nil)
        (do
          (print "No Alpha Channel In Result"))
        (do
          (print "Found Alpha Channel In Result")))
      (var imagePersistanceUtil (ImagePersistanceUtil.getInstance))
      (for [index 0 (- (or generatedBufferedImageArray.n (length generatedBufferedImageArray)) 1)]
        (imagePersistanceUtil:saveWithBatik (FileWrapperUtil.wrapFile (. files (+ index 1))) (. generatedBufferedImageArray (+ index 1))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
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
(java_overload ResizeImageJPanel "process" 0)
(fn ResizeImageJPanel.update [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and Thread.new (Thread.new)) (setmetatable {} {"__index" Thread})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var size (or (. (imageProcessorInput:getBufferedImageArray) "n") (length (imageProcessorInput:getBufferedImageArray))))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (var bufferedImage nil)
      (for [index 0 (- size 1)]
        (set bufferedImage (. bufferedImageArray 1))
        (java_outer_self.jTextField1:setText (tostring (bufferedImage:getWidth)))
        (java_outer_self.jTextField2:setText (tostring (bufferedImage:getHeight))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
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
(java_overload ResizeImageJPanel "update" 0)
(fn ResizeImageJPanel.updateFor16Above [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and Thread.new (Thread.new)) (setmetatable {} {"__index" Thread})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var size (or (. (imageProcessorInput:getBufferedImageArray) "n") (length (imageProcessorInput:getBufferedImageArray))))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (var bufferedImage nil)
      (for [index 0 (- size 1)]
        (set bufferedImage (. bufferedImageArray 1))
        (java_outer_self.jTextField1:setText (tostring (* (/ (bufferedImage:getWidth) 16) 16)))
        (java_outer_self.jTextField2:setText (tostring (* (/ (bufferedImage:getHeight) 16) 16))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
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
(java_overload ResizeImageJPanel "updateFor16Above" 0)
(fn ResizeImageJPanel.updateFor16Below [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and Thread.new (Thread.new)) (setmetatable {} {"__index" Thread})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var size (or (. (imageProcessorInput:getBufferedImageArray) "n") (length (imageProcessorInput:getBufferedImageArray))))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (var bufferedImage nil)
      (for [index 0 (- size 1)]
        (set bufferedImage (. bufferedImageArray 1))
        (java_outer_self.jTextField1:setText (tostring (* (+ (/ (bufferedImage:getWidth) 16) 1) 16)))
        (java_outer_self.jTextField2:setText (tostring (* (+ (/ (bufferedImage:getHeight) 16) 1) 16))))
      (: (java_outer_self:getParent) "repaint")
      (values))))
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
(java_overload ResizeImageJPanel "updateFor16Below" 0)
(fn ResizeImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput)
(java_overload ResizeImageJPanel "getImageProcessorInput" 0)
(fn ResizeImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput imageProcessorInput))
(do
  (java_overload ResizeImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput"))))))
(fn ResizeImageJPanel.initComponents [self]
  (set self.jLabel1 (JLabel.new))
  (set self.jComboBox1 (JComboBox.new))
  (set self.aboveJButton (JButton.new))
  (set self.jTextField1 (JTextField.new))
  (set self.jLabel2 (JLabel.new))
  (set self.jLabel3 (JLabel.new))
  (set self.jTextField2 (JTextField.new))
  (set self.updateJButton (JButton.new))
  (set self.floatPercentJTextField (JTextField.new))
  (set self.adjustFor16AboveJButton (JButton.new))
  (set self.adjustFor16BelowJButton (JButton.new))
  (self.jLabel1:setText "Percent:")
  (self.jComboBox1:setModel (DefaultComboBoxModel.new ["Item 1" "Item 2" "Item 3" "Item 4"]))
  (self.aboveJButton:setText "Process")
  (self.aboveJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.aboveJButtonActionPerformed self) java_outer_self) "aboveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.jLabel2:setText "Width:")
  (self.jLabel3:setText "Height:")
  (self.updateJButton:setText "Update")
  (self.updateJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.updateJButtonActionPerformed self) java_outer_self) "updateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.floatPercentJTextField:setText "-1.000000")
  (self.floatPercentJTextField:setMinimumSize (Dimension.new 120 22))
  (self.adjustFor16AboveJButton:setText "Adjust for 16 Above")
  (self.adjustFor16AboveJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.adjustFor16AboveJButtonActionPerformed self) java_outer_self) "adjustFor16AboveJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.adjustFor16BelowJButton:setText "Adjust for 16 Below")
  (self.adjustFor16BelowJButton:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.adjustFor16BelowJButtonActionPerformed self) java_outer_self) "adjustFor16BelowJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel1) "addComponent" self.jLabel2) "addComponent" self.jLabel3)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING false) "addComponent" self.jComboBox1 0 GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jTextField1) "addComponent" self.jTextField2)) "addPreferredGap" LayoutStyle.ComponentPlacement.UNRELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.floatPercentJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.adjustFor16AboveJButton) "addComponent" self.adjustFor16BelowJButton)) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))) "addGroup" (: (: (: (: (layout:createSequentialGroup) "addComponent" self.updateJButton) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.aboveJButton) "addGap" 0 250 (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.jComboBox1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.floatPercentJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jTextField1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel2) "addComponent" self.adjustFor16AboveJButton)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel3) "addComponent" self.jTextField2 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.adjustFor16BelowJButton)) "addGap" 18 18 18) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.aboveJButton) "addComponent" self.updateJButton)) "addContainerGap" 175 (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload ResizeImageJPanel "initComponents" 0)
(fn ResizeImageJPanel.aboveJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload ResizeImageJPanel "aboveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ResizeImageJPanel.updateJButtonActionPerformed [self evt]
  (self:update)
  (values))
(do
  (java_overload ResizeImageJPanel "updateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ResizeImageJPanel.adjustFor16AboveJButtonActionPerformed [self evt]
  (self:updateFor16Above)
  (values))
(do
  (java_overload ResizeImageJPanel "adjustFor16AboveJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn ResizeImageJPanel.adjustFor16BelowJButtonActionPerformed [self evt]
  (self:updateFor16Below)
  (values))
(do
  (java_overload ResizeImageJPanel "adjustFor16BelowJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
ResizeImageJPanel

