<#assign printText = opt.removeParentheses(value)>
${JavaModName}.LOGGER.info(${printText?has_content?then(printText, '""')});
