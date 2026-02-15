$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".episodes").addClass("menuitem-active");

    $("#episodeTable").DataTable({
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
            url: `${domainUrl}episodeList`,
            data: function (data) {
            },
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

    $("#dramaEpisodeTable").on("change", ".episodeLockSwitch", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var itemId = $(this).attr("rel");
            var status = $(this).is(":checked") ? 1 : 0;
            var url = `${domainUrl}episodeLockSwitch`;
            var formData = new FormData();
            formData.append("episode_id", itemId);
            formData.append("status", status);
            try {
                doAjax(url, formData).then(function (response) {
                    if (response.status) {
                        reloadDataTables(["dramaEpisodeTable"]);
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
