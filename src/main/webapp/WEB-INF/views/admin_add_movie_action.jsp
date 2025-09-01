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
	if(!uploadDir.exists()){
		uploadDir.mkdirs();
	}
	

	
	String movieTitle = "";
	String movieContent = "";
	String movieDetail = "";
	String movieGenre = "";
	int movieRunningtime = 0;
	int moviePrice = 0;
	String movieImg = "";
		
	if(JakartaServletDiskFileUpload.isMultipartContent(request)){
		JakartaServletDiskFileUpload upload = new JakartaServletDiskFileUpload();
		List<DiskFileItem> items = upload.parseRequest(request);

		for (DiskFileItem item : items) {
			if (item.isFormField()) {
				item.setCharsetDefault(Charset.forName("UTF-8"));
				String name = item.getFieldName();
				String value = item.getString();

				switch (name) {
					case "movieTitle": movieTitle = value; break;
					case "movieContent": movieContent = value; break;
					case "movieDetail": movieDetail = value; break;
					case "movieGenre": movieGenre = value; break;
					case "movieRunningtime": movieRunningtime = Integer.parseInt(value); break;
					case "moviePrice": moviePrice = Integer.parseInt(value); break;
				}
			} else {
				String fileName = new File(item.getName()).getName();
				if (!fileName.isEmpty()) {
					File saveFile = new File(uploadPath, fileName);

					// 파일이 이미 존재하면 삭제 후 write
					if (saveFile.exists()) {
						saveFile.delete();
					}

					item.write(saveFile.toPath());
					movieImg = fileName;
				}
			}
		}
	}
	MovieService movieService = new MovieService();
	if(movieService.isExistByTitle(movieTitle)){
	%>
		<script>
			alert("이미 등록된 영화 제목입니다.");
			history.back();
		</script>
	<%
	}
	
	Movie movie = new Movie();
	movie.setMovieTitle(movieTitle);
	movie.setMovieContent(movieContent);
	movie.setMovieDetail(movieDetail);
	movie.setMovieGenre(movieGenre);
	movie.setMovieRunningtime(movieRunningtime);
	movie.setMoviePrice(moviePrice);
	movie.setMovieImg(movieImg);
	
	movieService.movieInsert(movie);
	
	response.sendRedirect("admin_movie_list.jsp");
%>