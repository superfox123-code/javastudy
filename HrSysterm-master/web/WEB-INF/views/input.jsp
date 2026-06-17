<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    pageContext.setAttribute("App_Path",request.getContextPath());
%>
<!doctype html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- 上述3个meta标签*必须*放在最前面，任何其他内容都*必须*跟随其后！ -->
    <title>HR System - 添加宠物信息</title>

    <link rel="shortcut icon " type="images/x-icon" href="${App_Path}/static/favicon.ico">
    <link rel="stylesheet" type="text/css" href="${App_Path}/static/css/base.css">
    <!-- Bootstrap -->
    <link rel="stylesheet" href="${App_Path}/static/bootstrap-3.37-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="${App_Path}/static/css/sticky-footer-navbar.css">
    <link rel="stylesheet" href="${App_Path}/static/bootstrap-select-1.13.9-dist/css/bootstrap-select.css">
    <script src="${App_Path}/static/js/respond.min.js"></script>
    <%--  使html5适用于IE浏览器--%>
    <script src="${App_Path}/static/js/html5shiv.min.js"></script>
    <script  src="${App_Path}/static/js/jquery.min.js"></script>

</head>
<body>
<h1></h1>
<!-- Fixed navbar -->
<nav class="navbar navbar-default navbar-fixed-top">
    <div class="container">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#navbar" aria-expanded="false" aria-controls="navbar">
                <span class="sr-only">Toggle navigation</span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
            </button>
            <a class="navbar-brand" href="${App_Path}">宠物管理系统</a>
        </div>
        <div id="navbar" class="collapse navbar-collapse">
            <ul class="nav navbar-nav">
                <li class="active"><a href="${App_Path}">首页</a></li>
                <li class="dropdown">
                    <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-haspopup="true"
                       aria-expanded="false">宠物管理 <span class="caret"></span></a>
                    <ul class="dropdown-menu">
                        <li><a href="${App_Path}/list">查看宠物信息</a></li>
                        <li><a href="${App_Path}/input">新增宠物信息</a></li>
                    </ul>
                </li>
            </ul>
            <c:if test="${sessionScope.user ne null}">
                <span style="float: right;">${user} <span  class="label label-success" >在线</span> <button type="button" class="btn btn-warning navbar-btn" id="out_btn">登出</button></span>
            </c:if>

            <c:if test="${sessionScope.user eq null}">
                <script type="text/javascript">
                    window.location.href="${App_Path}/loginInfo";
                </script>
                <%--        <span style="float: right;">未登录<span  class="label label-success" >离线</span> <button type="button" class="btn btn-default navbar-btn">登出</button></span>--%>
            </c:if>
        </div><!--/.nav-collapse -->
    </div>
</nav>

<!-- Begin page content -->
<div class="container">
    <div class="page-header">
        <h3>新增宠物信息</h3>
    </div>
    <form class="form-horizontal">
        <div class="form-group">
            <span class="help-block">    </span>
            <label for="empName_add_input"  class="col-sm-2 control-label">宠物种类</label>
            <div class="col-sm-10">
                <input type="text" class="form-control"  required  id="empName_add_input" name="empName" placeholder="请输入宠物种类">
            </div>

        </div>
        <div class="form-group">
            <span class="help-block">    </span>
            <label for="gender" class="col-sm-2 control-label">宠物类型</label>
            <div class="col-sm-10">
                <label class="radio-inline">
                    <input type="radio" name="empGender"  id="gender" value="0">猫科
                </label>
                <label class="radio-inline">
                    <input type="radio"  name="empGender" id="gender2" value="1">犬科
                </label>
                <label class="radio-inline">
                    <input type="radio"  name="empGender" id="gender3" value="2">其他
                </label>
            </div>
        </div>
        <div class="form-group">
            <label for="department" class="col-sm-2 control-label">宠物管理员</label>
            <div class="col-sm-10">
                <select class="selectpicker" data-width="100%" id="department"   name="dId" title="请选择人物">

                </select>
                <span class="help-block">    </span>
            </div>
        </div>
        <div class="form-group">
            <span class="help-block">    </span>
            <label for="empEmail_add_input"  class="col-sm-2 control-label">Email</label>
            <div class="col-sm-10">
                <input type="email" class="form-control" name="empEmail"  required  id="empEmail_add_input" placeholder="请输入Email">
            </div>
        </div>
<%--        <a class="btn btn-lg btn-primary btn-block" id="emp_save_btn" href="${App_Path}/input"><span class="glyphicon glyphicon-save"></span>修改</a>--%>
        <button type="button"  id="emp_save_btn" class="btn btn-primary btn-lg btn-block"><span class="glyphicon glyphicon-save"></span>新增</button>
    </form>
</div>

<footer class="footer navbar-fixed-bottom">
    <div class="container">
        <p style="float: right;" class="text-muted">copyright©2024</p>
    </div>
</footer>




<!-- 加载 Bootstrap -->
<script src="${App_Path}/static/bootstrap-3.37-dist/js/bootstrap.min.js"></script>
<script src="${App_Path}/static/bootstrap-select-1.13.9-dist/js/bootstrap-select.js"></script>

<script type="text/javascript">
    var checkNameflag=false;
     $("#emp_save_btn").click(function () {
         /*用户名如果不可以*/
         if (!checkNameflag) {
             return false;
         }
         var empName = $("#empName_add_input").val();
         var reg = /[\u4e00-\u9fa5_a-zA-Z]{2,5}$/;
         if (!reg.test(empName)) {
             show_validate_msg("#empName_add_input", "error", "用户名必须是2-5位中英文组合！");
             return false;
         } else {
             show_validate_msg("#empName_add_input", "success", "");
         }
         /*邮箱验证*/
         var empEmail = $("#empEmail_add_input").val();
         var reg = /^[a-zA-Z0-9_-]+@[a-zA-Z0-9_-]+(\.[a-zA-Z0-9_-]+)+$/;
         if (!reg.test(empEmail)) {
             show_validate_msg("#empEmail_add_input", "error", "Email格式不正确，请正确输入！");
             return false;
         } else {
             show_validate_msg("#empEmail_add_input", "success", "");
         }
         if ($("[name='empGender']:checked").length == 0) {
             show_validate_msg("[name='empGender']", "error", "请选择科目！");
             return false;
         } else {
             show_validate_msg("[name='empGender']", "success", "");
         }
         /*验证管理员选择*/
         if ($("[name='dId']").val() === "") {
             show_validate_msg("[name='dId']", "error", "请选择管理员!",);
             return false;
         } else {
             show_validate_msg("[name='dId']", "success", "");
         }
     });
    $("#empName_add_input").change(function () {
        $.ajax({
            url:"${App_Path}/checkName",
            data:{"empName":$(this).val()},
            type:"GET",
            dataType:"json",
            success:function (result) {
                if(result.code==100){
                    show_validate_msg("#empName_add_input","success",result.extend.msg);
                    checkNameflag=true;
                }else{
                    show_validate_msg("#empName_add_input","error",result.extend.msg)
                    checkNameflag=false;
                }
            }
        });
    })
        //前端校验
        //return;

        //与服务器交互的校验
    $("#emp_save_btn").click(function () {
        $.ajax({
            url: "${App_Path}/emp",
            data: $("form").serialize(),
            type: "POST",
            dataType: "json",
            success: function (result) {
                if (result.code === 100) {
                    //重定向到宠物信息列表页面
                    //alert(result.msg);
                    window.location.href = "${App_Path}/list";
                } else {
                    //姓名错误
                    if (result.extend.fieldError.empName != undefined) {
                        $("#empName_add_input").parents("div.form-group").addClass("has-error");
                        $("#empName_add_input").parents("div.form-group").find("span.help-block").text(result.extend.fieldError.empName);
                        return false;
                    }
                    //Email错误
                    if (result.extend.fieldError.empEmail != undefined) {
                        $("#empEmail_add_input").parents("div.form-group").addClass("has-error");
                        $("#empEmail_add_input").parents("div.form-group").find("span.help-block").text(result.extend.fieldError.empEmail);
                        return false;
                    }
                    //性别错误
                    if (result.extend.fieldError.empGender != undefined) {
                        $("[name='empGender']").parents("div.form-group").addClass("has-error");
                        $("[name='empGender']").parents("div.form-group").find("span.help-block").text(result.extend.fieldError.empGender);
                        return false;
                    }
                    //管理员错误
                    if (result.extend.fieldError.dId != undefined) {
                        $("[name='dId']").parents("div.form-group").addClass("has-error");
                        $("[name='dId']").parents("div.form-group").find("span.help-block").text(result.extend.fieldError.dId);
                        return false;
                    }
                }
            }
        });
    });


    /*提交函数*/
    function show_validate_msg(element, status, msg) {
        var ctrl=$(element).parents("div.form-group");
        ctrl.removeClass("has-error has-success");
        if ("success" === status) {
            ctrl.addClass("has-success");
        } else if ("error" === status) {
            ctrl.addClass("has-error");
        }
        ctrl.find("span.help-block").text(msg);
        }

</script>


<script type="text/javascript">
    $(function () {
        /*异步请求获取管理员信息并显示*/
       $.ajax({
           url:"${App_Path}/depts",
           type:"GET",
           dataType:"json",
           beforeSend:function () {
               $(".selectpicker").empty();
               $(".selectpicker").attr({"title":"正在加载管理员信息..."});
               $(".selectpicker").prop('disabled', false);
               $(".selectpicker").selectpicker('refresh');
           },
           success:function (result) {
               if(result.code==100){
                   $(".selectpicker").empty();
                   $.each(result.extend.depts,function (index,dept) {
                      $("<option></option>").attr({"value":dept.deptId})
                          .append(dept.deptName)
                          .appendTo($(".selectpicker"));
                   });
                   $(".selectpicker").selectpicker("refresh");
                   $(".selectpicker").parent().find("button").attr({'title':"请选择管理员"});
                   $(".selectpicker").parent().find("div.filter-option-inner-inner").text("请选择管理员");
               }
           }
       });
    });


    // function show_validation_msg(element, status, msg) {
    //
    // }
    /*前端表单校验开始*/



    /*前端表单校验结束*/
    /*退出登录*/
    $("#out_btn").click(function () {
        $.ajax({
            url:"${App_Path}/loginout",
            type:"GET",
            success:function (result) {
                if(result.code==100){
                    window.location.href="${App_Path}/loginInfo";
                }
            }
        });
    });
</script>

</body>
</html>
