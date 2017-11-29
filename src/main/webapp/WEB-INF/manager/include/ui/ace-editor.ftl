
<#macro aceEditor
    name
    fileName=""
    content=""
    label=""
    help=""
    helpDirection=""
    colSm="">
<style>
    #editor {
        width: 100%;
        height: 600px;
        border: 1px solid #ccc;
        border-radius: 4px;
        font: 14px/normal 'Monaco', 'Menlo', 'Ubuntu Mono', 'Consolas', 'source-code-pro', monospace;
    }
</style>
<div class="form-group ms-form-group">
    <#include "control.ftl"/><#rt/>
    <div  class="ms-form-control ms-from-group-input col-sm-9">
        <div id="editor">${content!?html}</div>
    </div>
</div>
<script type="text/javascript">
    var editor = ace.edit("editor");
    editor.setTheme("ace/theme/chrome");

    var fileName = "${fileName?default('')}";

    var fileExt = fileName.substring(fileName.lastIndexOf(".") + 1);

    if(fileExt === "js") {
        var JavaScriptMode = ace.require("ace/mode/javascript").Mode;
        editor.session.setMode(new JavaScriptMode());
    } else if(fileExt === "css") {
        var CssMode = ace.require("ace/mode/css").Mode;
        editor.session.setMode(new CssMode());
    } else if(fileExt === "html" || fileExt === "htm") {
        var HtmlMode = ace.require("ace/mode/html").Mode;
        editor.session.setMode(new HtmlMode());
    }
</script>
</#macro>