package ${config.getServicePackage()};

import com.g2rain.common.model.PageData;
import com.g2rain.common.model.PageSelectListDto;
import ${config.getDtoPackage()}.${table.entityName}AddDto;
import ${config.getDtoPackage()}.${table.entityName}Dto;
import ${config.getDtoPackage()}.${table.entityName}EditDto;
import ${config.getDtoPackage()}.${table.entityName}SelectDto;
import ${config.getVoPackage()}.${table.entityName}Vo;

import java.util.List;

/**
 * ${table.tableComment!''}服务接口
 * 表名: ${table.tableName}
 *
 * @author ${config.getAuthor()}
 */
public interface ${table.entityName}Service {

    /**
     * 根据条件查询列表
     *
     * @param selectDto 查询条件 DTO
     * @return VO 对象列表
     */
    List<${table.entityName}Vo> selectList(${table.entityName}SelectDto selectDto);

    /**
     * 根据条件分页查询
     *
     * @param selectDto 查询条件DTO（包含分页参数）
     * @return 分页 VO 数据
     */
    PageData<${table.entityName}Vo> selectPage(PageSelectListDto<${table.entityName}SelectDto> selectDto);

    /**
     * 新增或更新数据
     *
     * @param dto 数据传输对象
     * @return 操作结果（影响行数）
     */
    ${table.primaryKey.javaType} save(${table.entityName}Dto dto);

    /**
     * 新增数据。
     *
     * @param addDto 新增入参
     * @return 新增记录的主键
     */
    ${table.primaryKey.javaType} add(${table.entityName}AddDto addDto);

    /**
     * 修改数据；只传要修改的字段，未传的字段不修改。
     *
     * @param editDto 修改入参
     * @return 修改记录的主键
     */
    ${table.primaryKey.javaType} edit(${table.entityName}EditDto editDto);

    /**
     * 根据 ID 删除数据
     *
     * @param id 主键 ID
     * @return 操作结果（影响行数）
     */
    int delete(${table.primaryKey.javaType} id);
}