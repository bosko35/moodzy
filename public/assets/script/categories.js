$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".categories").addClass("menuitem-active");

    $("#categoryTable").DataTable({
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
            url: `${domainUrl}categoryList`,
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

    $("#addCategoryForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}addCategoryForm`;
            var formId = "#addCategoryForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["categoryTable"]);
                        modalHide("#addCategoryModal");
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

    $("#categoryTable").on("click", ".edit", function (e) {
        e.preventDefault();
        var id = $(this).attr("rel");
        var title = $(this).data("title");

        $("#category_id").val(id);
        $("#edit_title").val(title);

        modalShow("#editCategoryModal");
    });

    $("#editCategoryForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}updateCategory`;
            var formId = "#editCategoryForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["categoryTable"]);
                        modalHide("#editCategoryModal");
                        resetForm(formId);
                        showSuccessToast(response.message);
                        $("#reloadContent").load(location.href + " #reloadContent>*","");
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

    $("#categoryTable").on("click", ".delete", function (e) {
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
                    var url = `${domainUrl}deleteCategory`;
                    var formData = new FormData();
                    formData.append("category_id", itemId);
                    try {
                        doAjax(url, formData).then(function (response) {
                            if (response.status) {
                                reloadDataTables(["categoryTable"]);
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

});
