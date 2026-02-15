$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".trending").addClass("menuitem-active");

    $("#trendingTable").DataTable({
        autoWidth: false,
        processing: true,
        serverSide: true,
        bFilter: false,
        bLengthChange: false,
        bPagination: false,
        paging: false,
        lengthChange: false,
        serverMethod: "post",
        ordering: false,
        language: {
            paginate: {
                previous: "<i class='mdi mdi-chevron-left'>",
                next: "<i class='mdi mdi-chevron-right'>",
            },
        },
        ajax: {
            url: `${domainUrl}trendingList`,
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

    $("#trendingTable tbody").sortable({
        handle: ".sort-handler",
        update: function () {
            savePosition();
        },
    });

    function savePosition() {
        var order = [];
        $("div.sort-handler").each(function (index, element) {
            order.push({
                id: $(this).attr("data-id"),
                order: index + 1,
            });
        });

        $.ajax({
            type: "POST",
            dataType: "json",
            url: `${domainUrl}savePosition`,
            data: {
                order: order,
            },
            success: function (response) {
                reloadDataTables(["trendingTable"]);
                if (response.status) {
                    showSuccessToast(response.message);
                } else {
                    console.log(response);
                }
            },
        });
    }

    $("#trendingTable").on("click", ".delete", function (e) {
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
                    var url = `${domainUrl}deleteTrendingDrama`;
                    var formData = new FormData();
                    formData.append("trending_id", itemId);
                    try {
                        doAjax(url, formData).then(function (response) {
                            if (response.status) {
                                sessionStorage.setItem(
                                    "flash_success",
                                    "Drama Deleted From Trending Successfully!"
                                );
                                setTimeout(() => {
                                    location.reload();
                                }, 300);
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

    $(document).on("click", ".content_checkbox", function (e) {
        e.preventDefault();
        var id = $(this).attr("rel");
        var checked = $(this).is(":checked");
        checkUserType(function (e) {
            if (checked) {
                $.ajax({
                    type: "POST",
                    url: `${domainUrl}dramaAddedToTrending`,
                    dataType: "json",
                    data: { drama_id: id },
                    success: function (response) {
                        if (response.status) {
                            sessionStorage.setItem(
                                "flash_success",
                                "Drama Added To Trending Successfully!"
                            );
                            setTimeout(() => {
                                location.reload();
                            }, 300);
                            // location.reload();
                        } else {
                            somethingWentWrongToast();
                        }
                    },
                });
            } else {
                showTesterToast();
            }
        });
    });
});
