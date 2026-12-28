package ${config.getServicePackage()}.impl;

import com.g2rain.common.exception.SystemErrorCode;
<#if !table.primaryKey?? || !table.primaryKey.autoIncrement>
import com.g2rain.common.id.IdGenerator;
</#if>
import com.g2rain.common.model.PageData;
import com.g2rain.common.model.PageSelectListDto;
import com.g2rain.common.utils.Asserts;
import com.g2rain.common.utils.Moments;
import com.g2rain.common.validation.Validations;
import ${config.getConverterPackage()}.${table.entityName}Converter;
import ${config.getDaoPackage()}.${table.entityName}Dao;
import ${config.getPoPackage()}.${table.entityName}Po;
import ${config.getDtoPackage()}.${table.entityName}AddDto;
import ${config.getDtoPackage()}.${table.entityName}Dto;
import ${config.getDtoPackage()}.${table.entityName}EditDto;
import ${config.getDtoPackage()}.${table.entityName}SelectDto;
import ${config.getServicePackage()}.${table.entityName}Service;
import ${config.getVoPackage()}.${table.entityName}Vo;
import com.g2rain.mybatis.pagination.PageContext;
import com.g2rain.mybatis.pagination.model.Page;
import jakarta.annotation.Resource;
<#if !table.primaryKey?? || !table.primaryKey.autoIncrement>
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
</#if>
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Objects;

/**
 * ${table.tableComment!''}服务实现类
 * 表名: ${table.tableName}
 *
 * @author ${config.getAuthor()}
 */
@Service(value = "${table.entityNameLower}ServiceImpl")
public class ${table.entityName}ServiceImpl implements ${table.entityName}Service {

    @Resource(name = "${table.entityNameLower}Dao")
    private ${table.entityName}Dao ${table.entityNameLower}Dao;
    <#if !table.primaryKey?? || !table.primaryKey.autoIncrement>

    private IdGenerator idGenerator;

    @Qualifier("idGenerator")
    @Autowired(required = false)
    public void setIdGenerator(IdGenerator idGenerator) {
        this.idGenerator = idGenerator;
    }
    </#if>

    @Override
    public List<${table.entityName}Vo> selectList(${table.entityName}SelectDto selectDto) {
        return ${table.entityNameLower}Dao.selectList(selectDto)
            .stream()
            .map(${table.entityName}Converter.INSTANCE::po2vo)
            .toList();
    }

    @Override
    public PageData<${table.entityName}Vo> selectPage(PageSelectListDto<${table.entityName}SelectDto> selectDto) {
        Page<${table.entityName}Po> page = PageContext.of(selectDto.getPageNum(), selectDto.getPageSize(), () ->
            ${table.entityNameLower}Dao.selectList(selectDto.getQuery())
        );
        List<${table.entityName}Vo> result = page.getResult()
            .stream()
            .map(${table.entityName}Converter.INSTANCE::po2vo)
            .toList();
        return PageData.of(page.getPageNum(), page.getPageSize(), page.getTotal(), result);
    }

    /**
     * 新增数据。
     *
     * @param addDto 新增入参
     * @return 新增记录的主键
     */
    @Override
    public ${table.primaryKey.javaType} add(${table.entityName}AddDto addDto) {
        return save(${table.entityName}Converter.INSTANCE.add2dto(addDto));
    }

    /**
     * 修改数据；只传要修改的字段，未传的字段不修改。
     *
     * @param editDto 修改入参
     * @return 修改记录的主键
     */
    @Override
    public ${table.primaryKey.javaType} edit(${table.entityName}EditDto editDto) {
        return save(${table.entityName}Converter.INSTANCE.edit2dto(editDto));
    }

    @Override
    public ${table.primaryKey.javaType} save(${table.entityName}Dto dto) {
        Validations.validateSave(dto);

        // 转换 DTO 为 PO
        ${table.entityName}Po entity = ${table.entityName}Converter.INSTANCE.dto2po(dto);

        // 判断是新增还是更新
        ${table.primaryKey.javaType} id = entity.get${table.primaryKey.propertyName?cap_first}();
        if (Objects.isNull(id) || id == 0) {
            <#if !table.primaryKey?? || !table.primaryKey.autoIncrement>
            // 新增：使用IdGenerator生成主键
            entity.set${table.primaryKey.propertyName?cap_first}(idGenerator.generateId());
            </#if>
            LocalDateTime now = Moments.now();
            entity.setUpdateTime(now);
            entity.setCreateTime(now);
            int success = ${table.entityNameLower}Dao.insert(entity);
            Asserts.greaterThan(success, 0, SystemErrorCode.CREATE_DATA_ERROR);
        } else {
            ${table.entityName}Po existing = ${table.entityNameLower}Dao.selectById(id);
            Asserts.isTrue(Objects.nonNull(existing), SystemErrorCode.DATA_NOT_EXISTS, id);
            // 更新：直接更新
            entity.setUpdateTime(Moments.now());
            int success = ${table.entityNameLower}Dao.update(entity);
            Asserts.greaterThan(success, 0, SystemErrorCode.UPDATE_DATA_ERROR, id);
        }

        return entity.get${table.primaryKey.propertyName?cap_first}();
    }

    @Override
    public int delete(${table.primaryKey.javaType} id) {
        ${table.entityName}Po existing = ${table.entityNameLower}Dao.selectById(id);
        Asserts.isTrue(Objects.nonNull(existing), SystemErrorCode.DATA_NOT_EXISTS, id);
        return ${table.entityNameLower}Dao.delete(id);
    }
}