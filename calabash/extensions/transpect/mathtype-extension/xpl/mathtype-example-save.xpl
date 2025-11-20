<?xml version="1.0" encoding="UTF-8"?>

<p:declare-step version="1.0"
    xmlns:p="http://www.w3.org/ns/xproc"
    xmlns:c="http://www.w3.org/ns/xproc-step"
    name="mtef-to-mathml">

    <!-- Input: .bin file -->
    <p:input port="file"/>
    
    <!-- Output: mathml -->
    <p:output port="result"/>

    <!-- Load pipeline gốc -->
    <p:load href="{p:system-property('file')}" name="load-bin"/>

    <!-- Convert BIN → XML -->
    <p:xslt name="mtef-to-xml">
        <p:input port="source">
            <p:pipe step="load-bin" port="result"/>
        </p:input>
        <p:input port="stylesheet">
            <p:document href="../xsl/mtef2xml.xsl"/>
        </p:input>
    </p:xslt>

    <!-- Convert XML → MathML -->
    <p:xslt name="xml-to-mathml">
        <p:input port="source">
            <p:pipe step="mtef-to-xml" port="result"/>
        </p:input>
        <p:input port="stylesheet">
            <p:document href="../xsl/xml2mathml.xsl"/>
        </p:input>
    </p:xslt>

    <!-- Serialize UTF-8 -->
    <p:serialization port="result"
        method="xml"
        indent="true"
        omit-xml-declaration="false"
        encoding="UTF-8"/>

    <!-- WRITE FILE -->
    <p:store href="{p:system-property('out')}">
        <p:input port="source">
            <p:pipe step="xml-to-mathml" port="result"/>
        </p:input>
    </p:store>

</p:declare-step>
