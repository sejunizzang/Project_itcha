package com.itwill.purchase;

import java.util.List;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import com.itwill.purchase.mapper.PurchaseMapper;

public class PurchaseDaoImplMyBatis implements PurchaseDao {
	private SqlSessionFactory sqlSessionFactory;
	
    public PurchaseDaoImplMyBatis() throws Exception {
        this.sqlSessionFactory = new SqlSessionFactoryBuilder()
                .build(Resources.getResourceAsStream("mybatis-config.xml"));
    }
    
    @Override
    public int add(Purchase purchase) throws Exception {
    	SqlSession sqlSession = sqlSessionFactory.openSession(true);
        PurchaseMapper purchaseMapper = sqlSession.getMapper(PurchaseMapper.class);
        int rowCount = purchaseMapper.insert(purchase);
        sqlSession.close();
        
        return rowCount;
    }
    
    @Override
    public List<Purchase> findAllPurchase() throws Exception {
    	SqlSession sqlSession = sqlSessionFactory.openSession(true);
        PurchaseMapper purchaseMapper = sqlSession.getMapper(PurchaseMapper.class);
        List<Purchase> purchases = purchaseMapper.findAllPurchases();
        sqlSession.close();
        
        return purchases;
    }
    
    @Override
    public List<Purchase> findByUserId(String userinfo_Id) throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        PurchaseMapper purchaseMapper = sqlSession.getMapper(PurchaseMapper.class);
        List<Purchase> purchases = purchaseMapper.findByUserId(userinfo_Id);
        sqlSession.close();
        
        return purchases;
    }
    
    @Override
    public List<Purchase> findByMovieNo(int movie_No) throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        PurchaseMapper purchaseMapper = sqlSession.getMapper(PurchaseMapper.class);
        List<Purchase> purchases = purchaseMapper.findByMovieNo(movie_No);
        sqlSession.close();
        
        return purchases;
    }
    
    @Override
    public Purchase findByPurchaseNo(int purchase_No) throws Exception {
        SqlSession sqlSession = sqlSessionFactory.openSession(true);
        PurchaseMapper purchaseMapper = sqlSession.getMapper(PurchaseMapper.class);
        Purchase purchase = purchaseMapper.findByPurchaseNo(purchase_No);
        sqlSession.close();
        
        return purchase;
    }
    
    @Override
    public int countByUserIdAndMovieNo(String userinfoId, int movieNo) throws Exception {
    	SqlSession sqlSession = sqlSessionFactory.openSession(true);
    	PurchaseMapper purchaseMapper = sqlSession.getMapper(PurchaseMapper.class);
    	int count = purchaseMapper.countByUserIdandMovieNo(userinfoId, movieNo);
    	sqlSession.close();
    	
    	return count;
    }
}
