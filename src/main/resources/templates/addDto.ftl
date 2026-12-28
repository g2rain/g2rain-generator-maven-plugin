package ${config.getDtoPackage()};

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

<#assign importedLocalDateTime = false>
<#assign importedLocalDate = false>
<#assign importedLocalTime = false>
<#assign importedZonedDateTime = false>
<#assign importedOffsetDateTime = false>
<#assign importedBigDecimal = false>
<#assign importNotNull = false>
<#assign importNotBlank = false>
<#assign importSize = false>
<#list table.columns as column>
<#if !column.primaryKey>
<#if column.propertyName != "createTime" && column.propertyName != "updateTime">
<#if !column.isDeleteFlag() && !column.isVersion()>
<#if "LocalDateTime" == column.javaType && !importedLocalDateTime>
import java.time.LocalDateTime;
<#assign importedLocalDateTime = true>
</#if>
<#if "LocalDate" == column.javaType && !importedLocalDate>
import java.time.LocalDate;
<#assign importedLocalDate = true>
</#if>
<#if "LocalTime" == column.javaType && !importedLocalTime>
import java.time.LocalTime;
<#assign importedLocalTime = true>
</#if>
<#if "ZonedDateTime" == column.javaType && !importedZonedDateTime>
import java.time.ZonedDateTime;
<#assign importedZonedDateTime = true>
</#if>
<#if "OffsetDateTime" == column.javaType && !importedOffsetDateTime>
import java.time.OffsetDateTime;
<#assign importedOffsetDateTime = true>
</#if>
<#if "BigDecimal" == column.javaType && !importedBigDecimal>
import java.math.BigDecimal;
<#assign importedBigDecimal = true>
</#if>
<#if validation.shouldValidateRequired(column) && "String" == column.javaType && !importNotBlank>
<#assign importNotBlank = true>
</#if>
<#if validation.shouldValidateRequired(column) && "String" != column.javaType && !importNotNull>
<#assign importNotNull = true>
</#if>
<#if validation.needsSizeImport(column) && !importSize>
<#assign importSize = true>
</#if>
</#if>
</#if>
</#if>
</#list>
<#if importNotNull>
import jakarta.validation.constraints.NotNull;
</#if>
<#if importNotBlank>
import jakarta.validation.constraints.NotBlank;
</#if>
<#if importSize>
import jakarta.validation.constraints.Size;
</#if>

/**
 * ${table.tableComment!''}新增入参
 * 表名: ${table.tableName}
 *
 * @author ${config.getAuthor()}
 */
@Setter
@Getter
@NoArgsConstructor
@Schema(description = "${table.tableComment!''}新增入参")
public class ${table.entityName}AddDto {
    <#list table.columns as column>
    <#if !column.primaryKey>
    <#if column.propertyName != "createTime" && column.propertyName != "updateTime">
    <#if !column.isDeleteFlag() && !column.isVersion()>
    <#assign requiredAnn = validation.addRequiredAnnotation(column)>
    <#assign sizeAnn = validation.sizeAnnotation(column)>

    /**
     * ${column.columnComment!''}
     */
    <#if requiredAnn?has_content>
    ${requiredAnn}
    </#if>
    <#if sizeAnn?has_content>
    ${sizeAnn}
    </#if>
    @Schema(description = "${validation.addSchemaDescription(column)}"<#if validation.schemaMaxLength(column) gt 0>, maxLength = ${validation.schemaMaxLength(column)?c}</#if>${validation.addSchemaRequiredMode(column)})
    private ${column.javaType} ${column.propertyName};
    </#if>
    </#if>
    </#if>
    </#list>
}
