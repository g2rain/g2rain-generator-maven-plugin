package com.g2rain.generator.template;

import com.g2rain.generator.config.FoundryConfig;
import com.g2rain.generator.generator.FoundryGenerator;
import com.g2rain.generator.model.ColumnInfo;
import com.g2rain.generator.model.TableInfo;
import com.g2rain.generator.utils.ValidationRuleHelper;
import freemarker.template.Configuration;
import freemarker.template.Template;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class AddEditDtoTemplateRenderingTest {

    private Configuration configuration;

    @BeforeEach
    void setUp() throws Exception {
        configuration = new Configuration(Configuration.VERSION_2_3_31);
        configuration.setClassForTemplateLoading(FoundryGenerator.class, "/templates");
        configuration.setDefaultEncoding(StandardCharsets.UTF_8.name());
        configuration.setSharedVariable("validation", ValidationRuleHelper.INSTANCE);
    }

    @Test
    void addDtoHasSeparateRequiredFieldsAndOnlyBusinessFields() throws Exception {
        String rendered = render("addDto.ftl");

        assertFalse(rendered.contains("extends BaseDto"));
        assertFalse(rendered.contains("private Long sampleRecordId;"));
        assertFalse(rendered.contains("private String createTime;"));
        assertTrue(rendered.contains("@NotBlank"));
        assertTrue(rendered.contains("@NotNull"));
        assertTrue(rendered.contains("requiredMode = Schema.RequiredMode.REQUIRED"));
        assertTrue(rendered.contains("@Size(max = 64)"));
        assertFalse(rendered.contains("CreateGroup"));
        assertFalse(rendered.contains("新增必填"));
        assertTrue(rendered.contains("private String roleType;"));
    }

    @Test
    void editDtoRequiresIdAndKeepsBusinessFieldsOptional() throws Exception {
        String rendered = render("editDto.ftl");

        assertTrue(rendered.contains(
            "@NotNull\n    @Schema(description = \"记录标识\", requiredMode = Schema.RequiredMode.REQUIRED)\n"
                + "    private Long sampleRecordId;"
        ));
        assertTrue(rendered.contains("只传要修改的字段，未传的字段不修改。"));
        assertTrue(rendered.contains("@Size(max = 64)"));
        assertFalse(rendered.contains("@NotBlank"));
        assertFalse(rendered.contains("新增必填"));
        assertFalse(fieldBlock(rendered, "private String roleName;").contains("@NotNull"));
        assertFalse(fieldBlock(rendered, "private String roleName;").contains("@NotBlank"));
        assertFalse(fieldBlock(rendered, "private Long organId;").contains("@NotNull"));
    }

    private String render(String templateName) throws Exception {
        Template template = configuration.getTemplate(templateName);
        StringWriter writer = new StringWriter();
        template.process(Map.of("config", config(), "table", table()), writer);
        return writer.toString().replace("\r\n", "\n");
    }

    private static String fieldBlock(String rendered, String field) {
        int fieldIndex = rendered.indexOf(field);
        int commentIndex = rendered.lastIndexOf("    /**", fieldIndex);
        return rendered.substring(commentIndex, fieldIndex);
    }

    private static FoundryConfig config() {
        return new FoundryConfig(
            "g2rain-demo",
            "com.g2rain.demo",
            "jdbc:mysql://localhost:3306/demo",
            "com.mysql.cj.jdbc.Driver",
            "test-user",
            "not-a-real-password"
        );
    }

    private static TableInfo table() {
        TableInfo table = new TableInfo();
        table.setTableName("sample_record");
        table.setEntityName("SampleRecord");
        table.setEntityNameLower("sampleRecord");
        table.setTableComment("示例记录");
        table.setPrimaryKey(column("sample_record_id", "sampleRecordId", "Long", "BIGINT", "记录标识", true, false, 0));
        table.setColumns(List.of(
            column("sample_record_id", "sampleRecordId", "Long", "BIGINT", "记录标识", true, false, 0),
            column("organ_id", "organId", "Long", "BIGINT", "机构 ID", false, false, 0),
            column("role_name", "roleName", "String", "VARCHAR", "角色名称", false, false, 64),
            column("role_type", "roleType", "String", "VARCHAR", "角色类型", false, true, 32)
        ));
        return table;
    }

    private static ColumnInfo column(String columnName, String propertyName, String javaType, String columnType,
                                     String comment, boolean primaryKey, boolean nullable, int length) {
        ColumnInfo column = new ColumnInfo();
        column.setColumnName(columnName);
        column.setPropertyName(propertyName);
        column.setJavaType(javaType);
        column.setColumnType(columnType);
        column.setColumnComment(comment);
        column.setPrimaryKey(primaryKey);
        column.setNullable(nullable);
        column.setLength(length);
        return column;
    }
}
