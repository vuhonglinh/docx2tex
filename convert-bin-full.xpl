<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step 
    xmlns:p="http://www.w3.org/ns/xproc"
    xmlns:c="http://www.w3.org/ns/xproc-step"
    xmlns:tr="http://transpect.io"
    version="1.0"
    name="convert-bin">

  <p:option name="file" required="true"/>

  <p:output port="result" primary="true"/>

  <!-- import converter -->
  <p:import href="calabash/extensions/transpect/mathtype-extension/xpl/mathtype2mml-declaration.xpl"/>

  <!-- COMBINE ALL FONTMAPS INTO ONE SINGLE DOCUMENT -->
  <p:identity name="fontmaps">
    <p:input port="source">
      <p:inline>
        <symbols-set>
          {doc('http://transpect.io/fontmaps/MT_Extra.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Symbol.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Webdings.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Wingdings.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Wingdings_2.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Wingdings_3.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Euclid_Extra.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Euclid_Fraktur.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Euclid_Math_One.xml')/symbols}
          {doc('http://transpect.io/fontmaps/Euclid_Math_Two.xml')/symbols}
        </symbols-set>
      </p:inline>
    </p:input>
  </p:identity>

  <!-- RUN CONVERTER -->
  <tr:mathtype2mml name="convert">
    <p:input port="additional-font-maps">
      <p:pipe step="fontmaps" port="result"/>
    </p:input>
    <p:with-option name="href" select="$file"/>
  </tr:mathtype2mml>

  <p:identity>
    <p:input port="source">
      <p:pipe step="convert" port="result"/>
    </p:input>
  </p:identity>

</p:declare-step>
