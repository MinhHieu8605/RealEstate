<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@include file="/common/taglib.jsp"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Đăng kí</title>
</head>
<body>
  <div class="container py-5">
    <div class="row justify-content-center">
      <div class="col-md-8 col-lg-6">
        <div class="card shadow-sm">
          <div class="card-body p-4" style="background-color: #35BF76">
            <h2 class="card-title text-center mb-4">Register</h2>
            <p class="text-black-100 mb-3 text-center">Please enter your Information</p>
            <form:form id="formRegister" method="get" modelAttribute="modelRegister">
              <div class="row">
                <div class="col-md-6 mb-3">
                  <label class="form-label" for="form3Example1m">First name</label>
                  <input name="firstName" class="form-control" placeholder="Nhập first name">
                </div>
                <div class="col-md-6 mb-3">
                  <label class="form-label" for="form3Example1m">Last name</label>
                  <input name="lastName" type="text" id="form3Example1m"
                         class="form-control" placeholder="Last name">
                </div>
              </div>

              <div class="mb-3">
                <label for="phoneNumber" class="form-label d-flex align-items-center">
                  Nhập số điện thoại
                </label>
                <input name="phone" type="text" class="form-control" id="phoneNumber" placeholder="Nhập số điện thoại">
              </div>

              <div class="mb-3">
                <label for="username" class="form-label d-flex align-items-center">
                  Nhập tên đăng nhập
                </label>
                <input name="userName" path="username" type="text" class="form-control" id="username" placeholder="Nhập tên đăng nhập">
              </div>

              <div class="mb-3">
                <label for="email" class="form-label d-flex align-items-center">
                  Nhập email
                </label>
                <input name="email" type="text" class="form-control" id="email" placeholder="Nhập địa chỉ email">
              </div>

              <div class="mb-3">
                <label for="password" class="form-label d-flex align-items-center">
                  Nhập mật khẩu
                </label>
                <input name="password" type="password" class="form-control" id="password" placeholder="Nhập mật khẩu">
              </div>

              <div class="mb-3">
                <label for="confirmPassword" class="form-label d-flex align-items-center">
                  Nhập lại mật khẩu
                </label>
                <input name="confirmPassword" type="password" class="form-control" id="confirmPassword" placeholder="Nhập lại mật khẩu">
              </div>

              <button type="submit" class="btn btn-primary w-100 py-2 mt-3" id="btnRegister">Register</button>
              <p class="text-center text-muted mt-2 mb-0">Have already an account? <a href="login"
                                                                                      class="fw-bold text-body"><u style="color: white ;">Login here</u></a></p>


              <div class="position-relative text-center">
                <hr class="w-100">
                <span class="top-50 start-50 translate-middle px-3">Đăng kí với</span>
              </div>

              <div class="d-flex justify-content-center gap-3">
                <button type="button" class="btn btn-outline-secondary border-0 fs-4">🗬</button>
                <button type="button" class="btn btn-outline-secondary border-0 fs-4">🗭</button>
                <button type="button" class="btn btn-outline-secondary border-0 fs-4">🗮️</button>
              </div>
            </form:form>
          </div>
        </div>
      </div>
    </div>
  </div>

  <script>
    $('#btnRegister').click(function (e) {
      e.preventDefault();
      var data = {};
      data['status'] = 1;
      var formData = $('#formRegister').serializeArray();
      $.each(formData, function (i, item) {
        data[item.name] = item.value;
      })
      // if(data['username'].trim() === " " || data['password'].trim() === " " || data['confirmPassword'].trim() === " "){
      //   alert("Vui lòng điền đầy đủ thông tin")
      // }else if(data['password'].trim() !== data['confirmPassword'].trim()){
      //     alert("Mật khẩu không khớp")
      // }else register(data);
        register(data);
    });

    function register(data) {
        $.ajax({
            type: "POST",
            url: "/register",
            data: JSON.stringify(data),
            contentType: "application/json",
            dataType: "JSON",
            success: function(respond){
                console.log("success");
                alert("Bạn đăng kí thành công!")
                window.location.href="<c:url value="/login?message=success"></c:url>"
            },
            error: function(respond){
                console.log("failed");
                window.location.href="<c:url value="/register?message=error"></c:url>"
            }
        });
    }
  </script>
</body>
</html>