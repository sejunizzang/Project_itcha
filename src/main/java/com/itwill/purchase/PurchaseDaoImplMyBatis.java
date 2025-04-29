package com.itwill.purchase;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

public class PurchaseDaoImplMyBatis {
	private SqlSessionFactory sqlSessionFactory;
	
    public PurchaseDaoImplMyBatis() throws Exception {
        // mybatis-config.xml을 기반으로 SqlSessionFactory 생성
        this.sqlSessionFactory = new SqlSessionFactoryBuilder()
                .build(Resources.getResourceAsStream("mybatis-config.xml"));
    }

}
