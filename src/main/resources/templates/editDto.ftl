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
<#assign importSize = false>
<#if "LocalDateTime" == table.primaryKey.javaType>
import java.time.LocalDateTime;
<#assign importedLocalDateTime = true>
</#if>
<#if "LocalDate" == table.primaryKey.javaType>
import java.time.LocalDate;
<#assign importedLocalDate = true>
</#if>
<#if "LocalTime" == table.primaryKey.javaType>
import java.time.LocalTime;
<#assign importedLocalTime = true>
</#if>
<#if "ZonedDateTime" == table.primaryKey.javaType>
import java.time.ZonedDateTime;
<#assign importedZonedDateTime = true>
</#if>
<#if "OffsetDateTime" == table.primaryKey.javaType>
import java.time.OffsetDateTime;
<#assign importedOffsetDateTime = true>
</#if>
<#if "BigDecimal" == table.primaryKey.javaType>
import java.math.BigDecimal;
<#assign importedBigDecimal = true>
</#if>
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
<#if validation.needsSizeImport(column) && !importSize>
<#assign importSize = true>
</#if>
</#if>
</#if>
</#if>
</#list>
import jakarta.validation.constraints.NotNull;
<#if importSize>
import jakarta.validation.constraints.Size;
</#if>

/**
 * ${table.tableComment!''}修改入参
 * 只传要修改的字段，未传的字段不修改。
 * 表名: ${table.tableName}
 *
 * @author ${config.getAuthor()}
 */
@Setter
@Getter
@NoArgsConstructor
@Schema(description = "${table.tableComment!''}修改入参")
public class ${table.entityName}EditDto {

    /**
     * ${table.primaryKey.columnComment!''}
     */
    @NotNull
    @Schema(description = "${table.primaryKey.columnComment!''}", requiredMode = Schema.RequiredMode.REQUIRED)
    private ${table.primaryKey.javaType} ${table.primaryKey.propertyName};
    <#list table.columns as column>
    <#if !column.primaryKey>
    <#if column.propertyName != "createTime" && column.propertyName != "updateTime">
    <#if !column.isDeleteFlag() && !column.isVersion()>
    <#assign sizeAnn = validation.sizeAnnotation(column)>

    /**
     * ${validation.addSchemaDescription(column)}
     */
    <#if sizeAnn?has_content>
    ${sizeAnn}
    </#if>
    @Schema(description = "${validation.addSchemaDescription(column)}"<#if validation.schemaMaxLength(column) gt 0>, maxLength = ${validation.schemaMaxLength(column)?c}</#if>)
    private ${column.javaType} ${column.propertyName};
    </#if>
    </#if>
    </#if>
    </#list>
}
