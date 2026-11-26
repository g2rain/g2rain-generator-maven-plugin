package com.g2rain.generator.template;

import com.g2rain.generator.config.FoundryConfig;
import com.g2rain.generator.generator.FoundryGenerator;
import com.g2rain.generator.model.ColumnInfo;
import com.g2rain.generator.model.TableInfo;
import freemarker.template.Configuration;
import freemarker.template.Template;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.assertFalse;

class AddEditOperationsTemplateRenderingTest {

    private Configuration configuration;

    @BeforeEach
    void setUp() {
        configuration = new Configuration(Configuration.VERSION_2_3_31);
        configuration.setClassForTemplateLoading(FoundryGenerator.class, "/templates");
        configuration.setDefaultEncoding(StandardCharsets.UTF_8.name());
    }

    @Test
    void converterMapsBothInputTypesToSaveDto() throws Exception {
        String rendered = render("converter.ftl");

        assertTrue(rendered.contains("SampleRecordDto add2dto(SampleRecordAddDto addDto);"));
        assertTrue(rendered.contains("SampleRecordDto edit2dto(SampleRecordEditDto editDto);"));
        assertTrue(rendered.contains("@Mapping(target = \"sampleRecordId\", source = \"id\")"));
        assertTrue(rendered.contains("@Mapping(target = \"id\", source = \"sampleRecordId\")"));
    }

    @Test
    void serviceValidatesAndDelegatesThroughSave() throws Exception {
        String service = render("service.ftl");
        String implementation = render("serviceImpl.ftl");

        assertTrue(service.contains("Long add(SampleRecordAddDto addDto);"));
        assertTrue(service.contains("Long edit(SampleRecordEditDto editDto);"));
        assertTrue(implementation.contains("return save(SampleRecordConverter.INSTANCE.add2dto(addDto));"));
        assertTrue(implementation.contains("return save(SampleRecordConverter.INSTANCE.edit2dto(editDto));"));
        assertFalse(implementation.contains("Validations.validateDefault(addDto);"));
        assertFalse(implementation.contains("Validations.validateDefault(editDto);"));
    }

    @Test
    void apiAndControllerExposeAddAndEditEndpoints() throws Exception {
        String api = render("api.ftl");
        String controller = render("controller.ftl");

        assertTrue(api.contains("selectList(SampleRecordSelectDto selectDto);"));
        assertTrue(api.contains("selectPage(PageSelectListDto<SampleRecordSelectDto> selectDto);"));
        assertFalse(api.contains(" add("));
        assertFalse(api.contains(" edit("));
        assertTrue(controller.contains("@PostMapping(\"/add\")"));
        assertTrue(controller.contains("@RequestBody @Validated SampleRecordAddDto dto"));
        assertTrue(controller.contains("sampleRecordService.add(dto)"));
        assertTrue(controller.contains("@PostMapping(\"/edit\")"));
        assertTrue(controller.contains("@RequestBody @Validated SampleRecordEditDto dto"));
        assertTrue(controller.contains("sampleRecordService.edit(dto)"));
        assertTrue(controller.contains("只传要修改的字段，未传的字段不修改"));
    }

    private String render(String templateName) throws Exception {
        Template template = configuration.getTemplate(templateName);
        StringWriter writer = new StringWriter();
        template.process(Map.of("config", config(), "table", table()), writer);
        return writer.toString();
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
        table.setPrimaryKey(column("sample_record_id", "sampleRecordId", "Long", true, false));
        table.setColumns(List.of(
            column("sample_record_id", "sampleRecordId", "Long", true, false),
            column("role_name", "roleName", "String", false, false),
            column("role_type", "roleType", "String", false, true)
        ));
        return table;
    }

    private static ColumnInfo column(String name, String property, String javaType, boolean primaryKey,
                                     boolean nullable) {
        ColumnInfo column = new ColumnInfo();
        column.setColumnName(name);
        column.setPropertyName(property);
        column.setJavaType(javaType);
        column.setColumnType("VARCHAR");
        column.setPrimaryKey(primaryKey);
        column.setNullable(nullable);
        column.setLength(64);
        return column;
    }
}
