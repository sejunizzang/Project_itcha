package com.itwill.bookmark.test;

import java.util.List;

import com.itwill.bookmark.Bookmark;
import com.itwill.bookmark.BookmarkService;

public class BookmarkServiceTestMain {

    public static void main(String[] args) throws Exception {
        BookmarkService bookmarkService = new BookmarkService();
        
        // 1. bookmark insert
        int insertResult = bookmarkService.addBookmark("sejun1", 1);
        System.out.println("보고싶어요 추가 결과 : " + insertResult);
        
        
        // 2. 보고싶어요 목록 보기
        List<Bookmark> allBookmark = bookmarkService.getBookmarkByUserId("sejun1");
        System.out.println("전체 보고싶어요 목록 : ");
        for (Bookmark bookmark : allBookmark) {
			System.out.println(bookmark);
		}
        
        // 3. 보고싶어요 영화 1개 가져오기
        Bookmark oneBookmark = bookmarkService.getBookmarkByBookmarkNo(1);
        System.out.println("보고싶어요 1개 검색 결과 : " + oneBookmark);
        
        // 4. 보고싶어요 영화 1개 삭제하기
        int deleteResult = bookmarkService.deleteBookmarkByMovieNo("sejun1", 1);
        System.out.println("보고싶어요 삭제 결과 : " + deleteResult);
        
        
        // 5. 보고싶어요 전체 목록 삭제하기
        int deleteAllResult = bookmarkService.deleteBookmarkByUserId("sejun2");
        System.out.println("보고싶어요 삭제 결과 : " + deleteAllResult);
        
        
        
    }
    
}
