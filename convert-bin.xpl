<?xml version="1.0" encoding="UTF-8"?>
<p:declare-step 
    xmlns:p="http://www.w3.org/ns/xproc"
    xmlns:c="http://www.w3.org/ns/xproc-step"
    xmlns:tr="http://transpect.io"
    xmlns:mt="http://transpect.io/calabash-extensions/mathtype-extension/"
    version="1.0">

  <p:option name="file" required="true"/>

  <p:import href="calabash/extensions/transpect/mathtype-extension/xpl/mathtype2mml-declaration.xpl"/>

  <!-- decode .bin → MathML -->
  <tr:mathtype2mml name="convert">
    <p:with-option name="href" select="$file"/>
  </tr:mathtype2mml>

  <!-- Save output to file -->
  <p:store name="save-result">
    <p:with-option name="href"
                   select="concat(replace($file, '\.bin$', ''), '.mathml.xml')" />
    <p:input port="source">
      <p:pipe step="convert" port="result"/>
    </p:input>
  </p:store>

</p:declare-step>
