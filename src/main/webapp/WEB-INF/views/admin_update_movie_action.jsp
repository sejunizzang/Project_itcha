<%@page import="com.itwill.movie.MovieService"%>
<%@page import="com.itwill.movie.Movie"%>
<%@page import="java.io.File"%>
<%@page import="java.nio.file.Path"%>
<%@page import="java.nio.charset.Charset"%>
<%@page import="java.util.List"%>
<%@page import="org.apache.commons.fileupload2.core.DiskFileItem"%>
<%@page import="org.apache.commons.fileupload2.jakarta.JakartaServletDiskFileUpload"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	if(request.getMethod().equalsIgnoreCase("GET")){
		response.sendRedirect("user_write_form.jsp");
		return;
	}
	
	response.setContentType("text/html; charset=UTF-8");
	request.setCharacterEncoding("UTF-8");
	
	String uploadPath = application.getRealPath("/image");
	File uploadDir = new File(uploadPath);
	if (!uploadDir.exists()) uploadDir.mkdirs();

	int movieNo = 0;
	String movieTitle = "";
	String movieContent = "";
	String movieDetail = "";
	String movieGenre = "";
	int movieRunningtime = 0;
	int moviePrice = 0;
	String movieImg = "";
	String existingImg = "";

	if (JakartaServletDiskFileUpload.isMultipartContent(request)) {
		JakartaServletDiskFileUpload upload = new JakartaServletDiskFileUpload();
		List<DiskFileItem> items = upload.parseRequest(request);

		for (DiskFileItem item : items) {
			if (item.isFormField()) {
				item.setCharsetDefault(Charset.forName("UTF-8"));
				String name = item.getFieldName();
				String value = item.getString();

				switch (name) {
					case "movieNo": movieNo = Integer.parseInt(value); break;
					case "movieTitle": movieTitle = value; break;
					case "movieContent": movieContent = value; break;
					case "movieDetail": movieDetail = value; break;
					case "movieGenre": movieGenre = value; break;
					case "movieRunningtime": movieRunningtime = Integer.parseInt(value); break;
					case "moviePrice": moviePrice = Integer.parseInt(value); break;
					case "existingImg": existingImg = value; break;
				}
			} else {
				String fileName = new File(item.getName()).getName();
				if (!fileName.isEmpty()) {
					File saveFile = new File(uploadPath, fileName);
					if (saveFile.exists()) saveFile.delete(); // 기존 파일 삭제
					item.write(saveFile.toPath());
					movieImg = fileName;
				}
			}
		}
	}

	// 새 이미지 없으면 기존 이미지 유지
	if (movieImg == null || movieImg.trim().isEmpty()) {
		movieImg = existingImg;
	}

	Movie movie = new Movie(movieNo, movieTitle, movieContent, movieDetail, movieGenre, movieRunningtime, moviePrice, movieImg);
	MovieService movieService = new MovieService();
	movieService.movieUpdate(movie);

	response.sendRedirect("admin_movie_list.jsp");
%>