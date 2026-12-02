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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageAnalysisResultsJPanel {})
(tset package.loaded "org.allbinary.image.gui.ImageAnalysisResultsJPanel" ImageAnalysisResultsJPanel)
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
(var ImageAnalysisResults (java_lazy "org.allbinary.media.image.analysis.ImageAnalysisResults"))
(var ImageColorRangeResults (java_lazy "org.allbinary.media.image.analysis.ImageColorRangeResults"))
(var ImageColorResults (java_lazy "org.allbinary.media.image.analysis.ImageColorResults"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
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
(set ImageAnalysisResultsJPanel.__index ImageAnalysisResultsJPanel)
(set ImageAnalysisResultsJPanel.className "ImageAnalysisResultsJPanel")
(set ImageAnalysisResultsJPanel.javaClassName "org.allbinary.image.gui.ImageAnalysisResultsJPanel")
(setmetatable ImageAnalysisResultsJPanel {"__index" JPanel})
(fn ImageAnalysisResultsJPanel._init_fields [self]
  (if (= self.avgBlueJTextField nil)
    (do
      (set self.avgBlueJTextField nil)))
  (if (= self.avgGreenJTextField nil)
    (do
      (set self.avgGreenJTextField nil)))
  (if (= self.avgRedJTextField nil)
    (do
      (set self.avgRedJTextField nil)))
  (if (= self.jComboBox1 nil)
    (do
      (set self.jComboBox1 nil)))
  (if (= self.jLabel1 nil)
    (do
      (set self.jLabel1 nil)))
  (if (= self.jLabel10 nil)
    (do
      (set self.jLabel10 nil)))
  (if (= self.jLabel11 nil)
    (do
      (set self.jLabel11 nil)))
  (if (= self.jLabel12 nil)
    (do
      (set self.jLabel12 nil)))
  (if (= self.jLabel13 nil)
    (do
      (set self.jLabel13 nil)))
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
  (if (= self.jLabel7 nil)
    (do
      (set self.jLabel7 nil)))
  (if (= self.jLabel8 nil)
    (do
      (set self.jLabel8 nil)))
  (if (= self.jLabel9 nil)
    (do
      (set self.jLabel9 nil)))
  (if (= self.matchingPixelsJTextField nil)
    (do
      (set self.matchingPixelsJTextField nil)))
  (if (= self.maxBlueJTextField nil)
    (do
      (set self.maxBlueJTextField nil)))
  (if (= self.maxGreenJTextField nil)
    (do
      (set self.maxGreenJTextField nil)))
  (if (= self.maxRedJTextField nil)
    (do
      (set self.maxRedJTextField nil)))
  (if (= self.minBlueJTextField nil)
    (do
      (set self.minBlueJTextField nil)))
  (if (= self.minGreenJTextField nil)
    (do
      (set self.minGreenJTextField nil)))
  (if (= self.minRedJTextField nil)
    (do
      (set self.minRedJTextField nil)))
  (if (= self.percentMatchingJTextField nil)
    (do
      (set self.percentMatchingJTextField nil)))
  (if (= self.totalPixelsJTextField nil)
    (do
      (set self.totalPixelsJTextField nil))))
(fn ImageAnalysisResultsJPanel._jinit [self imageAnalysisResultsArray]
  (java_super_init JPanel self)
  (ImageAnalysisResultsJPanel._init_fields self)
  (self:initComponents)
  (var imageAnalysisResults (. imageAnalysisResultsArray 1))
  (self:updateImageColorRangeResults imageAnalysisResults)
  self)
(fn ImageAnalysisResultsJPanel.new [...]
  (var self (setmetatable {} ImageAnalysisResultsJPanel))
  (ImageAnalysisResultsJPanel._jinit self ...)
  self)
(fn ImageAnalysisResultsJPanel.initComponents [self]
  (set self.jLabel1 (JLabel.new))
  (set self.jLabel2 (JLabel.new))
  (set self.jLabel3 (JLabel.new))
  (set self.percentMatchingJTextField (JTextField.new))
  (set self.totalPixelsJTextField (JTextField.new))
  (set self.matchingPixelsJTextField (JTextField.new))
  (set self.jComboBox1 (JComboBox.new))
  (set self.jLabel4 (JLabel.new))
  (set self.jLabel5 (JLabel.new))
  (set self.jLabel6 (JLabel.new))
  (set self.jLabel7 (JLabel.new))
  (set self.avgRedJTextField (JTextField.new))
  (set self.avgGreenJTextField (JTextField.new))
  (set self.avgBlueJTextField (JTextField.new))
  (set self.minGreenJTextField (JTextField.new))
  (set self.jLabel8 (JLabel.new))
  (set self.jLabel9 (JLabel.new))
  (set self.jLabel10 (JLabel.new))
  (set self.minRedJTextField (JTextField.new))
  (set self.minBlueJTextField (JTextField.new))
  (set self.jLabel11 (JLabel.new))
  (set self.jLabel12 (JLabel.new))
  (set self.jLabel13 (JLabel.new))
  (set self.maxRedJTextField (JTextField.new))
  (set self.maxGreenJTextField (JTextField.new))
  (set self.maxBlueJTextField (JTextField.new))
  (self.jLabel1:setText "Matching Pixels:")
  (self.jLabel2:setText "Total Pixels:")
  (self.jLabel3:setText "Percent Matching:")
  (self.percentMatchingJTextField:setEditable false)
  (self.totalPixelsJTextField:setEditable false)
  (self.matchingPixelsJTextField:setEditable false)
  (self.jComboBox1:setModel (DefaultComboBoxModel.new [(. (CommonPhoneStrings.getInstance) "ONE")]))
  (self.jComboBox1:setEnabled false)
  (self.jLabel4:setText "Image:")
  (self.jLabel5:setText "Average Red:")
  (self.jLabel6:setText "Average Green:")
  (self.jLabel7:setText "Average Blue:")
  (self.avgRedJTextField:setEditable false)
  (self.avgGreenJTextField:setEditable false)
  (self.avgBlueJTextField:setEditable false)
  (self.minGreenJTextField:setEditable false)
  (self.jLabel8:setText "Min Red:")
  (self.jLabel9:setText "Min Green:")
  (self.jLabel10:setText "Min Blue:")
  (self.minRedJTextField:setEditable false)
  (self.minBlueJTextField:setEditable false)
  (self.jLabel11:setText "Max Red:")
  (self.jLabel12:setText "Max Green:")
  (self.jLabel13:setText "Max Blue:")
  (self.maxRedJTextField:setEditable false)
  (self.maxGreenJTextField:setEditable false)
  (self.maxBlueJTextField:setEditable false)
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel3) "addComponent" self.jLabel2) "addComponent" self.jLabel1) "addComponent" self.jLabel5) "addComponent" self.jLabel6) "addComponent" self.jLabel7) "addComponent" self.jLabel4)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jComboBox1 GroupLayout.PREFERRED_SIZE 81 GroupLayout.PREFERRED_SIZE) "addComponent" self.avgBlueJTextField GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.avgGreenJTextField GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.avgRedJTextField GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.totalPixelsJTextField GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.percentMatchingJTextField GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.matchingPixelsJTextField GroupLayout.DEFAULT_SIZE 81 (. (require "java.lang.Short") "MAX_VALUE"))) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jLabel12) "addComponent" self.jLabel13) "addComponent" self.jLabel8) "addComponent" self.jLabel9) "addComponent" self.jLabel10) "addComponent" self.jLabel11)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.minRedJTextField GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.maxGreenJTextField GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.minGreenJTextField GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.minBlueJTextField GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.maxRedJTextField GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE) "addComponent" self.maxBlueJTextField GroupLayout.PREFERRED_SIZE 82 GroupLayout.PREFERRED_SIZE)) "addContainerGap" 18 (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (: (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel4) "addComponent" self.jComboBox1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1) "addComponent" self.matchingPixelsJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel8) "addComponent" self.minRedJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel2) "addComponent" self.totalPixelsJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel9) "addComponent" self.minGreenJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel3) "addComponent" self.percentMatchingJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel10) "addComponent" self.minBlueJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel5) "addComponent" self.avgRedJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel11) "addComponent" self.maxRedJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel6) "addComponent" self.avgGreenJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.maxGreenJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel12)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel7) "addComponent" self.avgBlueJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel13) "addComponent" self.maxBlueJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))))
  (values))
(java_overload ImageAnalysisResultsJPanel "initComponents" 0)
(fn ImageAnalysisResultsJPanel.updateImageColorRangeResults [self imageAnalysisResults]
  (var imageColorRangeResults (imageAnalysisResults:getImageColorRangeResults))
  (self.matchingPixelsJTextField:setText (tostring (imageColorRangeResults:getMatchingPixelsChecked)))
  (self.totalPixelsJTextField:setText (tostring (imageColorRangeResults:getTotalPixelsChecked)))
  (self.percentMatchingJTextField:setText (tostring (imageColorRangeResults:getPercent)))
  (var imageColorResults (imageAnalysisResults:getImageColorResults))
  (self.avgRedJTextField:setText (tostring (: (imageColorResults:getColorAverage) "getAvgRed")))
  (self.avgGreenJTextField:setText (tostring (: (imageColorResults:getColorAverage) "getAvgGreen")))
  (self.avgBlueJTextField:setText (tostring (: (imageColorResults:getColorAverage) "getAvgBlue")))
  (self.minRedJTextField:setText (tostring (: (imageColorResults:getColorRange) "getMinRed")))
  (self.minGreenJTextField:setText (tostring (: (imageColorResults:getColorRange) "getMinGreen")))
  (self.minBlueJTextField:setText (tostring (: (imageColorResults:getColorRange) "getMinBlue")))
  (self.maxRedJTextField:setText (tostring (: (imageColorResults:getColorRange) "getMaxRed")))
  (self.maxGreenJTextField:setText (tostring (: (imageColorResults:getColorRange) "getMaxGreen")))
  (self.maxBlueJTextField:setText (tostring (: (imageColorResults:getColorRange) "getMaxBlue")))
  (values))
(do
  (java_overload ImageAnalysisResultsJPanel "updateImageColorRangeResults" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageAnalysisResults"))))))
ImageAnalysisResultsJPanel

