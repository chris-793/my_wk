package com.rfgz.mywiki.modules.system.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rfgz.mywiki.modules.system.entity.AuthTokenBlacklist;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AuthTokenBlacklistMapper extends BaseMapper<AuthTokenBlacklist> {
}
