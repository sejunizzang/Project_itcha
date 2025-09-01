<%@page import="java.io.File"%>
<%@page import="com.itwill.movie.Movie"%>
<%@page import="com.itwill.movie.MovieService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%

	String movieNoStr = request.getParameter("movieNo");
	if (movieNoStr == null || movieNoStr.trim().isEmpty()) {
		out.println("<script>alert('영화 번호가 올바르지 않습니다.'); history.back();</script>");
		return;
	}
	
	try {
		int movieNo = Integer.parseInt(movieNoStr);
		MovieService movieService = new MovieService();
		
		Movie movie = movieService.searchByMovieNo(movieNo);
		
		if (movie != null && movie.getMovieImg() != null && !movie.getMovieImg().isEmpty()) {
			String fileName = movie.getMovieImg();

			// no-image.png는 삭제 안 함
			if (!fileName.equals("no-image.png")) {
				String imagePath = application.getRealPath("/image/" + fileName);
				File imageFile = new File(imagePath);

				if (imageFile.exists()) {
					boolean deleted = imageFile.delete();
					System.out.println("이미지 삭제됨? : " + deleted);
				}
			}
		}

		movieService.movieDelete(movieNo);
	
		response.sendRedirect("admin_movie_list.jsp");
	} catch (Exception e) {
		e.printStackTrace();
		out.println("<script>alert('삭제 중 오류가 발생했습니다.'); history.back();</script>");
	}
%>