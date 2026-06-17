<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    pageContext.setAttribute("App_Path", request.getContextPath()+"/");
%>
<!doctype html>
<html lang="zh-CN">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- 上述3个meta标签*必须*放在最前面，任何其他内容都*必须*跟随其后！ -->
    <title>HR System - 编辑宠物信息</title>

    <link rel="shortcut icon " type="images/x-icon" href="${App_Path}/static/favicon.ico">
    <link rel="stylesheet" type="text/css" href="${App_Path}/static/css/base.css">
    <!-- Bootstrap -->
    <link rel="stylesheet" href="${App_Path}/static/bootstrap-3.37-dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="${App_Path}/static/css/sticky-footer-navbar.css">
    <link rel="stylesheet" href="${App_Path}/static/bootstrap-select-1.13.9-dist/css/bootstrap-select.css">

    <script src="${App_Path}/static/js/respond.min.js"></script>
    <%--  使html5适用于IE浏览器--%>
    <script src="${App_Path}/static/js/html5shiv.min.js"></script>
    <script src="${App_Path}/static/js/jquery.min.js"></script>

</head>
<body>
<h1></h1>
<!-- Fixed navbar -->
<nav class="navbar navbar-default navbar-fixed-top">
    <div class="container">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle collapsed" data-toggle="collapse" data-target="#navbar"
                    aria-expanded="false" aria-controls="navbar">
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
                <span style="float: right;">${user} <span class="label label-success">在线</span> <button type="button"
                                                                                                          class="btn btn-warning navbar-btn"
                                                                                                          id="out_btn">退出</button></span>
            </c:if>

            <c:if test="${sessionScope.user eq null}">
                <script type="text/javascript">
                    window.location.href = "${App_Path}/loginInfo";
                </script>
                <%--        <span style="float: right;">未登录<span  class="label label-success" >离线</span> <button type="button" class="btn btn-default navbar-btn">登出</button></span>--%>
            </c:if>
        </div><!--/.nav-collapse -->
    </div>
</nav>

<!-- Begin page content -->
<div class="container">
    <div class="page-header">
        <h3>修改宠物信息</h3>
    </div>
    <form class="form-horizontal form">
        <div class="form-group">
            <span class="help-block">    </span>
            <label for="empName_update_input" class="col-sm-2 control-label">种类</label>
            <div class="col-sm-10">
                <input type="text" class="form-control" disabled required id="empName_update_input" name="empName"
                       placeholder="请输入宠物种类">
            </div>

        </div>
        <div class="form-group">
            <span class="help-block">    </span>
            <label for="gender" class="col-sm-2 control-label">类型</label>
            <div class="col-sm-10">
                <label class="radio-inline">
                    <input type="radio" name="empGender" id="gender" value="0"> 猫科
                </label>
                <label class="radio-inline">
                    <input type="radio" name="empGender" id="gender2" value="1"> 犬科
                </label>
                <label class="radio-inline">
                    <input type="radio" name="empGender" id="gender3" value="2"> 其他
                </label>
            </div>
        </div>
        <div class="form-group">
            <span class="help-block">    </span>
            <label for="empEmail_update_input" class="col-sm-2 control-label">Email</label>
            <div class="col-sm-10">
                <input type="email" class="form-control" name="empEmail" required id="empEmail_update_input"
                       placeholder="请输入Email">
            </div>
        </div>
        <div class="form-group">

            <label for="department" class="col-sm-2 control-label">管理员</label>
            <div class="col-sm-10">
                <select class="selectpicker" data-width="100%" id="department" name="department.deptId"
                        title="请选择管理员">

                </select>
                <span class="help-block">    </span>
            </div>
        </div>
        <%--        <h3>edit:${requestScope.empId}</h3>--%>
        <%--        <a class="btn btn-lg btn-primary btn-block" id="emp_save_btn" href="${App_Path}/input"><span class="glyphicon glyphicon-save"></span>修改</a>--%>
        <button type="button" id="emp_update_btn" class="btn btn-primary btn-lg btn-block"
                edit_id="${requestScope.empId}" pn="${requestScope.pn}"><span class="glyphicon glyphicon-save"></span>修改
        </button>
    </form>
</div>

<footer class="footer navbar-fixed-bottom">
    <div class="container">
        <p style="float: right;" class="text-muted">copyright©2024</p>
    </div>
</footer>


<!-- jQuery (Bootstrap 的所有 JavaScript 插件都依赖 jQuery，所以必须放在前边) -->
<script src="${App_Path}/static/js/jquery.min.js"></script>
<!-- 加载 Bootstrap 的所有 JavaScript 插件。你也可以根据需要只加载单个插件。 -->
<script src="${App_Path}/static/bootstrap-3.37-dist/js/bootstrap.min.js"></script>
<script src="${App_Path}/static/bootstrap-select-1.13.9-dist/js/bootstrap-select.js"></script>

<script type="text/javascript">
    $(function () {
        getDepts();
    });

    function getDepts() {
        $.ajax({
            url: "${App_Path}/depts",
            type: "GET",
            dataType: "json",
            success: function (result) {
                $("form select").empty();
                $.each(result.extend.depts, function (index, department) {
                    optionElement = $("<options></options>").append(department.deptName).attr({"value": department.deptId});
                    optionElement.appendTo($("form select"));
                });
                getEmp($("#emp_update_btn").attr("edit_id"));
            }
        });
    }

    function getEmp(id) {
        //alert("edit中的id:"+id)
        $.ajax({
            url: "${App_Path}/emp/" + id,
            type: "GET",
            dataType: "json",
            success: function (result) {
                if (result.code === 100) {
                    var empData = result.extend.emp;
                    $("#empName_update_input").val(empData.empName);
                    $("#empEmail_update_input").val(empData.empEmail);
                    if (empData.empGender == true) {
                        $('input:radio:last').attr("checked", 'checked');
                    } else {
                        $('input:radio:first').attr("checked", 'checked');
                    }
                    $(".selectpicker").selectpicker('val', [empData.department.deptId]);
                }
            }
        });
    }

    $("#emp_update_btn").click(function () {
        var empEmail = $("#empEmail_update_input").val();
        var regEmail = /^[a-zA-Z0-9_-]+@[a-zA-Z0-9_-]+(\.[a-zA-Z0-9_-]+)+$/;
        if (!regEmail.test(empEmail)) {
            show_validate_msg("#empEmail_update_input", "error", "Email格式不正确！");
            return false;
        } else {
            show_validate_msg("#empEmail_update_input", "success", "");
        }
        var pn = $(this).attr("pn");
        $.ajax({
            url: "${App_Path}/emp/" + $(this).attr("edit_id"),
            data: $("form").serialize(),
            type: "PUT",
            dataType: "json",
            success: function (result) {
                if (result.code === 100) {
                    window.location.href = "${App_Path}/list?pn=" + pn;
                } else {
                    if (result.extend.fieldErrors.empEmail !== undefined) {
                        show_validate_msg("#empEmail_update_input", "error", result.extend.fieldErrors.empEmail);
                    }
                }
            }

        });
    });

    /*提交函数*/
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


<script type="text/javascript">
    $(function () {
        /*异步请求获取管理员信息并显示*/
        $.ajax({
            url: "${App_Path}/depts",
            type: "GET",
            dataType: "json",
            beforeSend: function () {
                $(".selectpicker").empty();
                $(".selectpicker").attr({"title": "正在加载管理员信息..."});
                $(".selectpicker").prop('disabled', false);
                $(".selectpicker").selectpicker('refresh');
            },
            success: function (result) {
                if (result.code == 100) {
                    $(".selectpicker").empty();
                    $.each(result.extend.depts, function (index, dept) {
                        $("<option></option>").attr({"value": dept.deptId})
                            .append(dept.deptName)
                            .appendTo($(".selectpicker"));
                    });
                    $(".selectpicker").selectpicker("refresh");
                    $(".selectpicker").parent().find("button").attr({'title': "请选择管理员"});
                    $(".selectpicker").parent().find("div.filter-option-inner-inner").text("请选择管理员");
                }
            }
        });
    });

    /*退出登录*/
    $("#out_btn").click(function () {
        $.ajax({
            url: "${App_Path}/loginout",
            type: "GET",
            success: function (result) {
                if (result.code == 100) {
                    window.location.href = "${App_Path}/loginInfo";
                }
            }
        });
    });
</script>

</body>
</html>
