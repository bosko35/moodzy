$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".coinPacks").addClass("menuitem-active");

    $("#coinPacksTable").DataTable({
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
            url: `${domainUrl}coinPacksList`,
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

    $("#addCoinPackForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}addCoinPackForm`;
            var formId = "#addCoinPackForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["coinPacksTable"]);
                        modalHide("#addCoinPackModal");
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

    $("#coinPacksTable").on("click", ".edit", function (e) {
        e.preventDefault();
        var id = $(this).attr("rel");
        var price = $(this).data("price");
        var coins = $(this).data("coins");
        var bonus_coins = $(this).data("bonus_coins");
        var playstore_product_id = $(this).data("playstore_product_id");
        var appstore_product_id = $(this).data("appstore_product_id");

        $("#coin_pack_id").val(id);
        $("#edit_price").val(price);
        $("#edit_coins").val(coins);
        $("#edit_bonus_coins").val(bonus_coins);
        $("#edit_playstore_product_id").val(playstore_product_id);
        $("#edit_appstore_product_id").val(appstore_product_id);

        modalShow("#editCoinPackModal");
    });

    $("#editCoinPackForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}updateCoinPack`;
            var formId = "#editCoinPackForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["coinPacksTable"]);
                        modalHide("#editCoinPackModal");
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

    $("#coinPacksTable").on("click", ".delete", function (e) {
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
                    var url = `${domainUrl}deleteCoinPack`;
                    var formData = new FormData();
                    formData.append("coin_pack_id", itemId);
                    try {
                        doAjax(url, formData).then(function (response) {
                            if (response.status) {
                                reloadDataTables(["coinPacksTable"]);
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

    $(document).on("change", ".coinPackActiveSwitch", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var itemId = $(this).attr("rel");
            var status = $(this).is(":checked") ? 1 : 0;
            var url = `${domainUrl}coinPackActiveSwitch`;
            var formData = new FormData();
            formData.append("coin_pack_id", itemId);
            formData.append("status", status);
            try {
                doAjax(url, formData).then(function (response) {
                    if (response.status) {
                        reloadDataTables(["coinPacksTable"]);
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
