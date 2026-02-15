$(document).ready(function () {
    $(".side-nav-item").removeClass("menuitem-active");
    $(".settings").addClass("menuitem-active");

    let activeTab = localStorage.getItem("activeTab-settings");

    if (activeTab) {
        $('.main-nav-link[href="' + activeTab + '"]').tab("show");
    } else {
        $(".first-nav-link").addClass("show active");
        $(".first-tab-pane").addClass("show active");
    }

    $(".main-nav-link").on("click", function () {
        let tabId = $(this).attr("href");
        localStorage.setItem("activeTab-settings", tabId);
    });

    $("#brandSettingForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}saveSettings`;
            var formId = "#brandSettingForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        window.location.reload();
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

    $("#generalSettingsForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}saveSettings`;
            var formId = "#generalSettingsForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        window.location.reload();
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

    $("#deepLinkingForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}saveSettings`;
            var formId = "#deepLinkingForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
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

    $("#androidDeepLinkingForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}androidDeepLinking`;
            var formId = "#androidDeepLinkingForm";
            var formData = collectFormData(formId);

            let shaValues = [];
            $(".sha-input").each(function () {
                let val = $(this).val().trim();
                if (val) shaValues.push(val);
            });
            formData["sha_256"] = shaValues.join(",");

            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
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

    $("#iOSDeepLinkingForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}iOSDeepLinking`;
            var formId = "#iOSDeepLinkingForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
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

    $("#webSettingForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}saveSettings`;
            var formId = "#webSettingForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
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

    $("#changePasswordForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}changePassword`;
            var formId = "#changePasswordForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        resetForm("#changePasswordForm");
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

    $("#admobForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}admobSettingSave`;
            var formId = "#admobForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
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

    var toolbarOptions = [
        [{ font: [] }, { size: [] }],
        ["bold", "italic", "underline", "strike"],
        [{ color: [] }, { background: [] }],
        [{ script: "super" }, { script: "sub" }],
        [{ header: [!1, 1, 2, 3, 4, 5, 6] }, "blockquote", "code-block"],
        [
            { list: "ordered" },
            { list: "bullet" },
            { indent: "-1" },
            { indent: "+1" },
        ],
        // ["direction", { align: [] }],
        [{ align: [] }],
        ["link", "image"],
        ["clean"],
    ];

    var quillPrivacy = new Quill("#privacyEditor", {
        theme: "snow",
        modules: {
            toolbar: {
                container: toolbarOptions,
                handlers: {
                    image: () => imageHandler(quillPrivacy),
                },
            },
        },
    });

    var quillTerms = new Quill("#termsOfUsesEditor", {
        theme: "snow",
        modules: {
            toolbar: {
                container: toolbarOptions,
                handlers: {
                    image: () => imageHandler(quillTerms),
                },
            },
        },
    });

    function imageHandler(editorInstance) {
        const input = document.createElement("input");
        var domainUrl = $("#appUrl").val();
        input.setAttribute("type", "file");
        input.setAttribute("accept", "image/*");
        input.click();

        input.onchange = async () => {
            const file = input.files[0];
            if (file) {
                const formData = new FormData();
                formData.append("image", file);

                $.ajax({
                    type: "POST",
                    url: `${domainUrl}imageUploadInEditor`,
                    data: formData,
                    contentType: false,
                    processData: false,
                    success: function ({ imagePath }) {
                        const url = `${domainUrl}storage/${imagePath}`;
                        if (url) {
                            const range = editorInstance.getSelection();
                            editorInstance.insertEmbed(
                                range.index,
                                "image",
                                url
                            );

                            const img = editorInstance.container.querySelector(
                                `img[src="${url}"]`
                            );
                            if (img) {
                                img.setAttribute("width", "100%");
                            }
                        }
                    },
                    error: function (error) {
                        console.error("Error uploading image:", error);
                    },
                });
            }
        };
    }

    function addWidthToExistingImages(editorInstance) {
        const imgs = editorInstance.container.querySelectorAll("img");
        imgs.forEach((img) => {
            img.setAttribute("width", "100%");
        });
    }

    addWidthToExistingImages(quillPrivacy);
    addWidthToExistingImages(quillTerms);

    $("#privacyPolicyForm").on("submit", function (e) {
        e.preventDefault();
        const editorContent = quillPrivacy.root.innerHTML;
        if (!editorContent.trim()) {
            showErrorToast();
            return;
        }
        checkUserType(() => {
            var url = `${domainUrl}updatePrivacyAndTerms`;
            var formId = "#privacyPolicyForm";
            var formData = collectFormData(formId);
            formData.append("privacy_policy", editorContent);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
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

    $("#termsOfUsesForm").on("submit", function (e) {
        e.preventDefault();
        const editorContent = quillTerms.root.innerHTML;
        if (!editorContent.trim()) {
            showErrorToast();
            return;
        }
        checkUserType(() => {
            var url = `${domainUrl}updatePrivacyAndTerms`;
            var formId = "#termsOfUsesForm";
            var formData = collectFormData(formId);
            formData.append("terms_of_use", editorContent);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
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

    $("#reportReasonTable").DataTable({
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
            url: `${domainUrl}reportReasonList`,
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

    $("#addReportReasonForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}addReportReason`;
            var formId = "#addReportReasonForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["reportReasonTable"]);
                        modalHide("#addReportReasonModal");
                        resetForm("#addReportReasonForm");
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

    $("#reportReasonTable").on("click", ".edit", function (e) {
        e.preventDefault();
        var id = $(this).attr("rel");
        var title = $(this).data("title");

        $("#report_reason_id").val(id);
        $("#edit_reason_title").val(title);

        modalShow("#editReportReasonModal");
    });

    $("#editReportReasonForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}updateReportReason`;
            var formId = "#editReportReasonForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["reportReasonTable"]);
                        modalHide("#editReportReasonModal");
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

    $("#reportReasonTable").on("click", ".delete", function (e) {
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
                    var url = `${domainUrl}deleteReportReason`;
                    var formData = new FormData();
                    formData.append("report_reason_id", itemId);
                    try {
                        doAjax(url, formData).then(function (response) {
                            if (response.status) {
                                reloadDataTables(["reportReasonTable"]);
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

    $("#onboardingTable").DataTable({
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
            url: `${domainUrl}onboardingList`,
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

    $("#addOnboardingForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}addOnboarding`;
            var formId = "#addOnboardingForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["onboardingTable"]);
                        modalHide("#addOnboardingModal");
                        resetForm("#addOnboardingForm");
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

    $("#onboardingTable").on("click", ".edit", function (e) {
        e.preventDefault();
        var id = $(this).attr("rel");
        var title = $(this).data("title");
        var description = $(this).data("description");

        $("#edit_onboarding_id").val(id);
        $("#edit_onboarding_title").val(title);
        $("#edit_onboarding_description").val(description);

        modalShow("#editOnboardingModal");
    });

    $("#editOnboardingForm").on("submit", function (e) {
        e.preventDefault();
        checkUserType(() => {
            var url = `${domainUrl}updateOnboardingScreen`;
            var formId = "#editOnboardingForm";
            var formData = collectFormData(formId);
            showFormSpinner(formId);
            try {
                doAjax(url, formData).then(function (response) {
                    hideFormSpinner(formId);
                    if (response.status) {
                        reloadDataTables(["onboardingTable"]);
                        modalHide("#editOnboardingModal");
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

    $("#onboardingTable").on("click", ".delete", function (e) {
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
                    var url = `${domainUrl}deleteOnboardingScreen`;
                    var formData = new FormData();
                    formData.append("onboarding_id", itemId);
                    try {
                        doAjax(url, formData).then(function (response) {
                            if (response.status) {
                                reloadDataTables(["onboardingTable"]);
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

    $("#onboardingTable tbody").sortable({
        handle: ".sort-handler",
        update: function () {
            sendOnBoardingOrderToServer();
        },
    });

    function sendOnBoardingOrderToServer() {
        var order = [];
        $("div.sort-handler").each(function (index, element) {
            order.push({
                id: $(this).attr("data-id"),
                position: index + 1,
            });
        });

        $.ajax({
            type: "POST",
            dataType: "json",
            url: `${domainUrl}updateOnboardingOrder`,
            data: {
                order: order,
            },
            success: function (response) {
                reloadDataTables(["onboardingTable"]);
                if (response.status) {
                    showSuccessToast(response.message);
                } else {
                    console.log(response);
                }
            },
        });
    }

    $(document).on("change", ".admobStatusToggle", function (e) {
        e.preventDefault();

        const platform = $(this).data("platform"); // 'android' or 'ios'
        const value = $(this).is(":checked") ? 1 : 0;
        const url = `${domainUrl}admob${platform}StatusByAdmin`;

        checkUserType(() => {
            let formData = new FormData();
            formData.append("status", value);

            try {
                doAjax(url, formData).then(function (response) {
                    if (response.status) {
                        showSuccessToast(response.message);
                    } else {
                        showErrorToast(response.message);
                        // Revert checkbox state if the request fails
                        $(
                            `.admobStatusToggle[data-platform="${platform}"]`
                        ).prop("checked", !value);
                    }
                });
            } catch (error) {
                console.log("Error! : ", error.message);
                showErrorToast(error.message);
                // Revert checkbox state if error occurs
                $(`.admobStatusToggle[data-platform="${platform}"]`).prop(
                    "checked",
                    !value
                );
            }
        });
    });
});
