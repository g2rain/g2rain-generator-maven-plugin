package ${config.getControllerPackage()};

import com.g2rain.common.model.PageData;
import com.g2rain.common.model.PageSelectListDto;
import com.g2rain.common.model.Result;
import ${config.getApiPackage()}.${table.entityName}Api;
import ${config.getDtoPackage()}.${table.entityName}AddDto;
import ${config.getDtoPackage()}.${table.entityName}Dto;
import ${config.getDtoPackage()}.${table.entityName}EditDto;
import ${config.getDtoPackage()}.${table.entityName}SelectDto;
import ${config.getServicePackage()}.${table.entityName}Service;
import ${config.getVoPackage()}.${table.entityName}Vo;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import jakarta.annotation.Resource;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * ${table.tableComment!''}控制器
 * 表名: ${table.tableName}
 *
 * @author ${config.getAuthor()}
 */
@RestController
@RequestMapping("/${table.tableName}")
public class ${table.entityName}Controller implements ${table.entityName}Api {

    @Resource(name = "${table.entityNameLower}ServiceImpl")
    private ${table.entityName}Service ${table.entityNameLower}Service;

    @Override
    public Result<List<${table.entityName}Vo>> selectList(${table.entityName}SelectDto selectDto) {
        return Result.success(${table.entityNameLower}Service.selectList(selectDto));
    }

    @Override
    public Result<PageData<${table.entityName}Vo>> selectPage(PageSelectListDto<${table.entityName}SelectDto> selectDto) {
        return Result.successPage(${table.entityNameLower}Service.selectPage(selectDto));
    }

    @PostMapping("/save")
    @Operation(summary = "新增或更新${table.tableComment}信息", description = "新增或更新${table.tableComment}基础信息")
    public Result<${table.primaryKey.javaType}> save(@RequestBody ${table.entityName}Dto dto) {
        return Result.success(${table.entityNameLower}Service.save(dto));
    }

    /**
     * 新增数据。
     *
     * @param dto 新增入参
     * @return 新增记录的主键
     */
    @PostMapping("/add")
    @Operation(summary = "新增${table.tableComment}", description = "新增${table.tableComment}，必填字段在请求参数中单独标记")
    public Result<${table.primaryKey.javaType}> add(@RequestBody @Validated ${table.entityName}AddDto dto) {
        return Result.success(${table.entityNameLower}Service.add(dto));
    }

    /**
     * 修改数据；只传要修改的字段，未传的字段不修改。
     *
     * @param dto 修改入参
     * @return 修改记录的主键
     */
    @PostMapping("/edit")
    @Operation(summary = "修改${table.tableComment}", description = "修改${table.tableComment}：只传要修改的字段，未传的字段不修改")
    public Result<${table.primaryKey.javaType}> edit(@RequestBody @Validated ${table.entityName}EditDto dto) {
        return Result.success(${table.entityNameLower}Service.edit(dto));
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "删除${table.tableComment}记录", description = "根据主键删除${table.tableComment}记录")
    public Result<Integer> delete(@Parameter(description = "${table.tableComment}标识") @PathVariable ${table.primaryKey.javaType} id) {
        return Result.success(${table.entityNameLower}Service.delete(id));
    }
}