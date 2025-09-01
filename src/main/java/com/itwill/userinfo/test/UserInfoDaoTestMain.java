package com.itwill.userinfo.test;

import com.itwill.userinfo.UserInfo;
import com.itwill.userinfo.UserInfoDao;
import com.itwill.userinfo.UserInfoDaoImplMyBatis;

import java.util.List;

public class UserInfoDaoTestMain {
    public static void main(String[] args) throws Exception {
        UserInfoDao userInfoDao = new UserInfoDaoImplMyBatis();

        String testId = "testDao123";

        // 1. 중복 체크
        System.out.println("===== 1. ID 중복 체크 =====");
        int idCountBefore = userInfoDao.countByUserId(testId);
        System.out.println("ID 존재 여부 (0이면 사용 가능): " + idCountBefore);

        // 2. 회원가입
        if (idCountBefore == 0) {
            System.out.println("\n===== 2. 회원가입 =====");
            UserInfo newUser = new UserInfo();
            newUser.setUserinfoId(testId);
            newUser.setUserinfoPassword("daoPass");
            newUser.setUserinfoName("DAO테스트");
            newUser.setUserinfoEmail("dao@test.com");

            int insertResult = userInfoDao.insert(newUser);
            System.out.println("회원가입 결과: " + insertResult);
        }

        // 3. 사용자 정보 조회
        System.out.println("\n===== 3. 사용자 정보 조회 =====");
        UserInfo foundUser = userInfoDao.findUserInfo(testId);
        if (foundUser != null) {
            System.out.println("조회된 사용자: " + foundUser);
        } else {
            System.out.println("사용자를 찾을 수 없습니다.");
        }

        // 4. 사용자 정보 수정
        System.out.println("\n===== 4. 사용자 정보 수정 =====");
        if (foundUser != null) {
            foundUser.setUserinfoName("DAO수정됨");
            foundUser.setUserinfoEmail("updated@dao.com");
            int updateResult = userInfoDao.update(foundUser);
            System.out.println("수정 결과: " + updateResult);
        }

        // 5. 전체 사용자 조회
        System.out.println("\n===== 5. 전체 사용자 조회 =====");
        List<UserInfo> userList = userInfoDao.findUserInfoList();
        System.out.println("전체 사용자 수: " + userList.size());
        for (UserInfo user : userList) {
            System.out.println(user);
        }

        // 6. 사용자 삭제
        System.out.println("\n===== 6. 사용자 삭제 =====");
        int deleteResult = userInfoDao.delete(testId);
        System.out.println("삭제 결과: " + deleteResult);

        // 7. 삭제 후 ID 존재 여부
        System.out.println("\n===== 7. 삭제 후 중복 체크 =====");
        int idCountAfter = userInfoDao.countByUserId(testId);
        System.out.println("ID 존재 여부 (0이면 삭제됨): " + idCountAfter);
    }
}
