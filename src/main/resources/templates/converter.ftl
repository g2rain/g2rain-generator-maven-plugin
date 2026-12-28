package ${config.getConverterPackage()};

import com.g2rain.common.converter.CommonConverter;
import ${config.getPoPackage()}.${table.entityName}Po;
import ${config.getDtoPackage()}.${table.entityName}AddDto;
import ${config.getDtoPackage()}.${table.entityName}Dto;
import ${config.getDtoPackage()}.${table.entityName}EditDto;
import ${config.getVoPackage()}.${table.entityName}Vo;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.factory.Mappers;

import java.time.LocalDateTime;

/**
 * ${table.tableComment!''}转换器
 * 用于Po、Vo、Dto之间的相互转换
 * 表名: ${table.tableName}
 *
 * @author ${config.getAuthor()}
 */
@Mapper(uses = CommonConverter.class)
public interface ${table.entityName}Converter {

    /**
     * 单例实例，通过 {@link Mappers#getMapper(Class)} 获取 MapStruct 自动生成的实现。
     */
    ${table.entityName}Converter INSTANCE = Mappers.getMapper(${table.entityName}Converter.class);

    /**
     * Po -> Vo
     * 自动将 createTime 和 updateTime 从 {@link LocalDateTime} 转换为 {@link String}
     */
    @Mapping(target = "id", source = "${table.primaryKey.propertyName}")
    @Mapping(target = "createTime", source = "createTime", qualifiedByName = "localDateTimeToString")
    @Mapping(target = "updateTime", source = "updateTime", qualifiedByName = "localDateTimeToString")
    ${table.entityName}Vo po2vo(${table.entityName}Po po);

    /**
     * Dto -> Po
     * 自动将 createTime 和 updateTime 从 {@link String} 转换为 {@link LocalDateTime}
     <#if table.versionColumn??>
     * 忽略 version 字段
     </#if>
     <#if table.deleteFlagColumn??>
     * 忽略 deleteFlag 字段
     </#if>
     */
    <#if table.versionColumn??>
    @Mapping(target = "version", ignore = true)
    </#if>
    <#if table.deleteFlagColumn??>
    @Mapping(target = "deleteFlag", ignore = true)
    </#if>
    @Mapping(target = "${table.primaryKey.propertyName}", source = "id")
    @Mapping(target = "createTime", source = "createTime", qualifiedByName = "stringToLocalDateTime")
    @Mapping(target = "updateTime", source = "updateTime", qualifiedByName = "stringToLocalDateTime")
    ${table.entityName}Po dto2po(${table.entityName}Dto dto);

    /**
     * 新增入参转为统一保存 DTO。
     *
     * @param addDto 新增入参
     * @return 保存 DTO
     */
    @Mapping(target = "id", ignore = true)
    @Mapping(target = "createTime", ignore = true)
    @Mapping(target = "updateTime", ignore = true)
    ${table.entityName}Dto add2dto(${table.entityName}AddDto addDto);

    /**
     * 修改入参转为统一保存 DTO。
     *
     * @param editDto 修改入参
     * @return 保存 DTO
     */
    @Mapping(target = "id", source = "${table.primaryKey.propertyName}")
    @Mapping(target = "createTime", ignore = true)
    @Mapping(target = "updateTime", ignore = true)
    ${table.entityName}Dto edit2dto(${table.entityName}EditDto editDto);
}
