$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".dramas").addClass("menuitem-active");

    var drama_id = $("#drama_id_main").val();

    $("#dramaTable").DataTable({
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
            url: `${domainUrl}dramaList`,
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

    $("#addDramaForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}addDramaForm`;
            var formId = "#addDramaForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["dramaTable"]);
                        modalHide("#addDramaModal");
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
 
    $("#editDramaDetailPageForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}editDramaForm`;
            var formId = "#editDramaDetailPageForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        modalHide("#editDramaModal");
                        showSuccessToast(response.message);
                        $("#reloadContent").load(
                            location.href + " #reloadContent>*",
                            ""
                        );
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

    $("#dramaTable").on("click", ".delete", function (e) {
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
                    var url = `${domainUrl}deleteDrama`;
                    var formData = new FormData();
                    formData.append("drama_id", itemId);
                    try {
                        doAjax(url, formData).then(function (response) {
                            if (response.status) {
                                reloadDataTables(["dramaTable"]);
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
    
    $("#dramaEpisodeTable").DataTable({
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
            url: `${domainUrl}dramaEpisodeList`,
            data: function (data) {
                data.drama_id = drama_id;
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

    $(document).on("click", "[data-bs-target='#addEpisodeModal']", function () {
        var dramaId = $("input[name='drama_id']").val(); // Get drama ID
    
        $.ajax({
            url: `${domainUrl}getNextEpisodeNumber`,
            type: "GET",
            data: { drama_id: dramaId },
            success: function (response) {
                if (response.next_episode_number) {
                    $("#episode_number").val(response.next_episode_number); // Set the episode number
                }
            },
            error: function () {
                console.error("Failed to fetch next episode number.");
            }
        });
    });


  
    
});
