package com.itwill.userinfo.test;

import com.itwill.userinfo.UserInfo;
import com.itwill.userinfo.UserInfoService;
import com.itwill.userinfo.UserInfoServiceImpl;

import java.util.List;

public class UserInfoServiceTestMain {
    public static void main(String[] args) throws Exception {
        UserInfoService userInfoService = new UserInfoServiceImpl();

        // 사용자 정보 
        String testId = "sejun5";
        UserInfo user = new UserInfo();
        user.setUserinfoId(testId);
        user.setUserinfoPassword("1111");
        user.setUserinfoName("임세준31");
        user.setUserinfoEmail("itcha3@naver.com");

        System.out.println("===== 1. 중복 ID 체크 테스트 =====");
        boolean isExistBefore = userInfoService.isUserIdExist(testId);
        System.out.println("생성 전 ID 존재 여부: " + isExistBefore);

        // 회원 생성 (중복 체크 포함)
        System.out.println("\n===== 2. 회원 생성 테스트 =====");
        if (!isExistBefore) {
            int createResult = userInfoService.create(user);
            System.out.println("회원 생성 결과: " + createResult);
            
            // 생성 후 다시 중복 체크
            boolean isExistAfter = userInfoService.isUserIdExist(testId);
            System.out.println("생성 후 ID 존재 여부: " + isExistAfter);
        } else {
            System.out.println("이미 존재하는 ID입니다: " + testId);
        }

        // 회원 조회
        System.out.println("\n===== 3. 회원 조회 테스트 =====");
        UserInfo foundUser = userInfoService.findUser(testId);
        if (foundUser != null) {
            System.out.println("조회된 사용자: " + foundUser);
            
            //회원 정보 수정
            System.out.println("\n===== 4. 회원 수정 테스트 =====");
            foundUser.setUserinfoName("임세준이에용");
            foundUser.setUserinfoEmail("update@email.com");
            int updateResult = userInfoService.update(foundUser);
            System.out.println("수정 결과: " + updateResult);
            
            // 수정 후 재조회
            UserInfo updatedUser = userInfoService.findUser(testId);
            System.out.println("수정 후 사용자: " + updatedUser);
        } else {
            System.out.println("회원 조회 실패: 해당 ID가 존재하지 않음");
        }

        //전체 사용자 조회
        System.out.println("\n===== 5. 전체 회원 조회 테스트 =====");
        List<UserInfo> userList = userInfoService.findAll();
        System.out.println("전체 사용자 수: " + userList.size());
        userList.forEach(System.out::println);

        //회원 삭제
        System.out.println("\n===== 6. 회원 삭제 테스트 =====");
        int deleteResult = userInfoService.remove(testId);
        System.out.println("삭제 결과: " + deleteResult);

        //삭제 후 확인
        System.out.println("\n===== 7. 삭제 후 확인 테스트 =====");
        boolean existsAfterDelete = userInfoService.isUserIdExist(testId);
        System.out.println("삭제 후 ID 존재 여부: " + existsAfterDelete);
        UserInfo deletedUser = userInfoService.findUser(testId);
        System.out.println("삭제 후 조회 시도: " + (deletedUser != null ? deletedUser : "null"));
    }
}