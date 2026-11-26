package com.g2rain.generator.utils;

import com.g2rain.generator.model.ColumnInfo;

/**
 * 根据列元数据推导 Bean Validation 注解文本，供 FreeMarker 模板渲染 DTO。
 */
public final class ValidationRuleHelper {

    public static final ValidationRuleHelper INSTANCE = new ValidationRuleHelper();

    private ValidationRuleHelper() {
    }

    public boolean skipColumn(ColumnInfo column) {
        return column.isPrimaryKey()
            || column.isBaseColumn()
            || column.isDeleteFlag()
            || column.isVersion();
    }

    public boolean shouldValidateRequired(ColumnInfo column) {
        return !column.isNullable() && !skipColumn(column);
    }

    public String requiredAnnotation(ColumnInfo column) {
        if (!shouldValidateRequired(column)) {
            return "";
        }
        if ("String".equals(column.getJavaType())) {
            return "@NotBlank(groups = CreateGroup.class)";
        }
        return "@NotNull(groups = CreateGroup.class)";
    }

    /**
     * 生成新增入参的必填约束，不指定校验分组。
     *
     * @param column 列元数据
     * @return 新增必填约束；非必填或跳过列时为空
     */
    public String addRequiredAnnotation(ColumnInfo column) {
        if (!shouldValidateRequired(column)) {
            return "";
        }
        if ("String".equals(column.getJavaType())) {
            return "@NotBlank";
        }
        return "@NotNull";
    }

    /**
     * 生成新增入参的 OpenAPI 必填标记。
     *
     * @param column 列元数据
     * @return OpenAPI requiredMode 参数；非必填或跳过列时为空
     */
    public String addSchemaRequiredMode(ColumnInfo column) {
        if (!shouldValidateRequired(column)) {
            return "";
        }
        return ", requiredMode = Schema.RequiredMode.REQUIRED";
    }

    /**
     * 返回新增入参的字段描述，不添加 save DTO 的新增必填后缀。
     *
     * @param column 列元数据
     * @return 字段注释
     */
    public String addSchemaDescription(ColumnInfo column) {
        return column.getColumnComment() == null ? "" : column.getColumnComment();
    }

    public String sizeAnnotation(ColumnInfo column) {
        if (!"String".equals(column.getJavaType()) || column.getLength() <= 0) {
            return "";
        }
        return "@Size(max = " + column.getLength() + ")";
    }

    public boolean needsValidationImports(ColumnInfo column) {
        return shouldValidateRequired(column)
            || (("String".equals(column.getJavaType()) && column.getLength() > 0));
    }

    public boolean needsCreateGroupImport(ColumnInfo column) {
        return shouldValidateRequired(column);
    }

    public boolean needsSizeImport(ColumnInfo column) {
        return "String".equals(column.getJavaType()) && column.getLength() > 0;
    }

    public String schemaDescription(ColumnInfo column) {
        String comment = column.getColumnComment();
        if (comment == null) {
            comment = "";
        }
        if (shouldValidateRequired(column)) {
            return comment + "（新增必填）";
        }
        return comment;
    }

    public int schemaMaxLength(ColumnInfo column) {
        if ("String".equals(column.getJavaType()) && column.getLength() > 0) {
            return column.getLength();
        }
        return 0;
    }
}
