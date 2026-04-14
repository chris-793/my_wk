package com.rfgz.mywiki.modules.system.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rfgz.mywiki.modules.system.entity.AppUser;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface AppUserMapper extends BaseMapper<AppUser> {
}
