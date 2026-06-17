
<%
    pageContext.setAttribute("App_Path", request.getContextPath()+"/");
%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- 上述3个meta标签*必须*放在最前面，任何其他内容都*必须*跟随其后！ -->
    <title>宠物管理系统</title>

    <link rel="shortcut icon " type="images/x-icon" href="${App_Path}/static/favicon.ico">

    <link rel="stylesheet" type="text/css" href="${App_Path}/static/css/base.css">
    <link rel="stylesheet" type="text/css" href="${App_Path}/static/css/style.css">
    <!-- Bootstrap -->
    <link rel="stylesheet" href="${App_Path}/static/bootstrap-3.37-dist/css/bootstrap.min.css">

    <style>
        body {
            text-align: center
        }

        a {
            text-decoration: none;
        }
    </style>
</head>
<body class="bg-info">
<h1>宠物管理系统-登录</h1>
<div class="page-header" style="margin-top: 10%">
    <h1><small>
        <form class="form-horizontal loginw" id="login_form">
            <div class="form-group">
                <span class="help-block"></span>
                <label for="userName" class="col-sm-2 control-label">账号</label>
                <div class="col-sm-10">
                    <input type="text" style="width: 400px;" required class="form-control"
                           name="userName" id="userName" placeholder="2-5为中英文字符组成"/>
                </div>
            </div>
            <div class="form-group">
                <span class="help-block"></span>
                <label for="userPassword" class="col-sm-2 control-label">密码</label>
                <div class="col-sm-10">
                    <input type="password" style="width: 400px;" required class="form-control"
                           name="userPassword" id="userPassword" placeholder="2-10为字符">
                </div>
            </div>
            <div class="form-group">--%>
               <span style="font-size: 16px;float: right;padding-right: 65px;">
                   <a href="${App_Path}/passwordInfo" style="text-decoration: none">忘记密码？</a>
               </span>
<          </div>
            <div class="form-group">
                <div class="col-sm-offset-2 col-sm-10">
                    <!-- Split button -->
                    <div class="btn-group" style="margin-right: 25%">
                        <button type="button" class="btn btn-primary" id="login_btn">登录</button>
                        <span class="btn btn-primary" style="margin-right: 50px"><a href="${App_Path}/registerInfo" style="text-decoration: none;color: #ffffff;">注册</a></span>
                    </div>
                </div>
            </div>
</div>
<!-- jQuery (Bootstrap 的所有 JavaScript 插件都依赖 jQuery，所以必须放在前边) -->
<script src="${App_Path}/static/js/jquery.min.js"></script>
<!-- 加载 Bootstrap 的所有 JavaScript 插件。你也可以根据需要只加载单个插件。 -->
<script src="${App_Path}/static/bootstrap-3.37-dist/js/bootstrap.min.js"></script>
</body>
<script type="text/javascript">

    /*表单校验*/
    $("#login_btn").click(function () {
        /*用户名是否可用校验*/
        var flag = false;
        /*用户名校验*/
        var userName = $("#userName").val();
        var reg = /[\u4e00-\u9fa5_a-zA-Z]{2,5}$/;
        if (!reg.test(userName)) {
            show_validate_msg("#userName", "error", "用户名必须是2-5位中英文组合！");
            flag = false;
        } else {
            show_validate_msg("#userName", "success", "");
            flag = true;
        }
        /*密码校验*/
        var userPassword = $("#userPassword").val();
        var reg = /[a-zA-Z0-9]{4,10}$/;
        if (!reg.test(userPassword)) {
            show_validate_msg("#userPassword", "error", "密码必须由4-10位数字字母组成！");
            flag = false;
        } else {
            show_validate_msg("#userPassword", "success", "");
            flag = true;
        }
        if (flag == true) {
            $.ajax({
                url: "${App_Path}/login",
                data: $("#login_form").serialize(),
                type: "POST",
                dataType: "json",
                success: function (result) {
                    if (result.code == 100) {
                        //alert("登录信息"+result.extend.user)
                        window.location.href = "${App_Path}/index.jsp";
                    } else {
                        show_validate_msg("#userName", "error", result.extend.msg);
                    }
                }
            });
        }
    });


    /*信息反馈提示函数*/
    function show_validate_msg(element, status, msg) {
        var ctrl = $(element).parents("div.form-group");
        ctrl.removeClass("has-error has-success");
        if ("success" === status) {
            ctrl.addClass("has-success");
        } else if ("error" === status) {
            ctrl.addClass("has-error");
        }
        ctrl.find("span.help-block").text(msg);
    }


</script>
</html>
