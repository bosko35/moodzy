$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".users").addClass("menuitem-active");

    $("#usersTable").DataTable({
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
            url: `${domainUrl}usersList`,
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

    $(document).on("change", ".userBlockedSwitch", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var itemId = $(this).attr("rel");
            var status = $(this).is(":checked") ? 1 : 0;
            var url = `${domainUrl}userBlockedSwitch`;
            var formData = new FormData();
            formData.append("user_id", itemId);
            formData.append("status", status);
            try {
                doAjax(url, formData).then(function (response) {
                    if (response.status) {
                        reloadDataTables(["usersTable"]);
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

    $("#usersTable").on("click", ".coins", function (e) {
        e.preventDefault();
        var id = $(this).attr("rel");
        $("#user_id").val(id);
        modalShow("#addCoinModal");
    });


    $("#addCoinForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}addCoinInWalletFromAdmin`;
            var formId = "#addCoinForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["usersTable"]);
                        modalHide("#addCoinModal");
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

});