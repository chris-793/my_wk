package com.rfgz.mywiki.modules.system.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rfgz.mywiki.modules.system.entity.AuthRefreshToken;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AuthRefreshTokenMapper extends BaseMapper<AuthRefreshToken> {
}
