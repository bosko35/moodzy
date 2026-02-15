$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".notifications").addClass("menuitem-active");

    $("#notificationTable").DataTable({
        autoWidth: false,
        processing: true,
        serverSide: true,
        serverMethod: "post",
        ordering: false,
        language: {
            paginate: {
                previous: "<i class='mdi mdi-chevron-left'>",
                next: "<i class='mdi mdi-chevron-right'>",
            },
        },
        ajax: {
            url: `${domainUrl}notificationList`,
            data: function (data) {},
            error: (error) => {
                console.log(error);
            },
        },
        drawCallback: function () {
            $(".dataTables_paginate > .pagination").addClass(
                "pagination-rounded"
            );
        },
    });

    $("#sendNotificationForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}sendNotificationForm`;
            var formId = "#sendNotificationForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["notificationTable"]);
                        modalHide("#sendNotificationModal");
                        resetForm(formId);
                        showSuccessToast(response.message);
                    } else {
                        showErrorToast(response.message);
                    }
                });
            } catch (error) {
                console.log("Error! : ", error.message);
                showErrorToast(error.message);
            }
        });
    });

    $("#notificationTable").on("click", ".edit", function (e) {
        e.preventDefault();
        var id = $(this).attr("rel");
        var title = $(this).data("title");
        var description = $(this).data("description");

        $("#notification_id").val(id);
        $("#edit_title").val(title);
        $("#edit_description").val(description);

        modalShow("#editNotificationModal");
    });

    $("#editNotificationForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}updateNotification`;
            var formId = "#editNotificationForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["notificationTable"]);
                        modalHide("#editNotificationModal");
                        resetForm(formId);
                        showSuccessToast(response.message);
                    } else {
                        showErrorToast(response.message);
                    }
                });
            } catch (error) {
                console.log("Error! : ", error.message);
                showErrorToast(error.message);
            }
        });
    });

    $("#notificationTable").on("click", ".delete", function (e) {
        e.preventDefault();
        checkUserType(() => {
            Swal.fire({
                icon: "error",
                title: "Are you sure?",
                showDenyButton: true,
                denyButtonText: `Cancel`,
                confirmButtonText: "Yes",
            }).then((result) => {
                if (result.isConfirmed) {
                    var itemId = $(this).attr("rel");
                    var url = `${domainUrl}deleteNotification`;
                    var formData = new FormData();
                    formData.append("notification_id", itemId);
                    try {
                        doAjax(url, formData).then(function (response) {
                            if (response.status) {
                                reloadDataTables(["notificationTable"]);
                                showSuccessToast(response.message);
                            } else {
                                showErrorToast(response.message);
                            }
                        });
                    } catch (error) {
                        console.log("Error! : ", error.message);
                        showErrorToast(error.message);
                    }
                }
            });
        });
    });

    $("#notificationTable").on("click", ".repeat", function (e) {
        e.preventDefault();
        $(this).addClass("disabled");
        
        checkUserType(() => {
            var title = $(this).data("title");
            var description = $(this).data("description");
            var url = `${domainUrl}repeatNotification`;
            var formData = new FormData();
            formData.append("title", title);
            formData.append("description", description);
            try {
                doAjax(url, formData).then(function (response) {
                    $(this).removeClass("disabled");
                    if (response.status) {
                        reloadDataTables(["notificationTable"]);
                        showSuccessToast(response.message);
                    } else {
                        showErrorToast(response.message);
                    }
                });
            } catch (error) {
                console.log("Error! : ", error.message);
                showErrorToast(error.message);
            }
        });
    });
});
