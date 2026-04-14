package com.rfgz.mywiki.modules.wiki.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rfgz.mywiki.modules.wiki.entity.EntryAuditLog;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface EntryAuditLogMapper extends BaseMapper<EntryAuditLog> {
}
