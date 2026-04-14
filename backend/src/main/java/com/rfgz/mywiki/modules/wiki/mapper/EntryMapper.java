package com.rfgz.mywiki.modules.wiki.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.rfgz.mywiki.modules.wiki.entity.Entry;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface EntryMapper extends BaseMapper<Entry> {
}
