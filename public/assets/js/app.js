if (typeof domainUrl === 'undefined') {
    var domainUrl = $("#appUrl").val();
}
if (domainUrl && !domainUrl.endsWith('/')) {
    domainUrl += '/';
}
const user_type = $("#user_type").val();

$.ajaxSetup({
    headers: {
        "X-CSRF-TOKEN": $('meta[name="csrf-token"]').attr("content"),
    },
});

$("#app_name").keyup(function () {
    let appName = $(this).val();
    document.title = appName;
});

function previewImage(event, previewId) {
    const file = event.target.files[0];
    if (file) {
        const reader = new FileReader();
        reader.onload = function (e) {
            document.getElementById(previewId).src = e.target.result;
        };
        reader.readAsDataURL(file);
    }
}

$(document).on("hidden.bs.modal", function () {
    $("#thumbnailPreview").attr(
        "src",
        domainUrl + "assets/img/placeholder-2.png"
    );
    $(".select2").val(null).trigger("change");
    resetForm("#editLanguageForm");
});

function showFormSpinner(formId) {
    var form = $(formId);
    const spinner = $(form).find(".spinner");
    spinner.addClass("show");
    spinner.removeClass("hide");
}

function checkUserType(callback) {
    if (user_type == 1) {
        callback();
    } else {
        testerToast();
    }
}

function loginSuccessFullToast() {
    $.NotificationApp.send(
        "Success",
        "Login Successfully!",
        "top-right",
        "rgba(0,0,0,0.2)",
        "success",
        3000
    );
}
function incorrectPasswordToast(message) {
    $.NotificationApp.send(
        "Oops",
        message || "Something went wrong!",
        "top-right",
        "rgba(0,0,0,0.2)",
        "error",
        3000
    );
}
function testerToast() {
    $.NotificationApp.send(
        "Oops",
        "You are Tester. You can't make this change!",
        "top-right",
        "rgba(0,0,0,0.2)",
        "error",
        3000
    );
}
function somethingWentWrongToast(message) {
    $.NotificationApp.send(
        "Oops",
        message || "Something went wrong!",
        "top-right",
        "rgba(0,0,0,0.2)",
        "error",
        3000
    );
}

function showSuccessToast(message) {
    $.NotificationApp.send(
        "Success",
        message || "Your Action Successfully Completed!",
        "top-right",
        "rgba(0,0,0,0.2)",
        "success",
        3000
    );
}

function showErrorToast(message) {
    $.NotificationApp.send(
        "Oops",
        message || "Something went wrong!",
        "top-right",
        "rgba(0,0,0,0.2)",
        "error",
        2000
    );
}

function hideFormSpinner(formId) {
    var form = $(formId);
    const spinner = $(form).find(".spinner");
    spinner.addClass("hide");
    spinner.removeClass("show");
}

function collectFormData(formId) {
    return new FormData($(formId)[0]);
}

function reloadDataTables(tableIds) {
    if (Array.isArray(tableIds)) {
        tableIds.forEach(function (tableId) {
            try {
                $(`#${tableId}`).DataTable().ajax.reload(null, false);
            } catch (error) {
                console.error(
                    `Error reloading DataTable with ID: ${tableId}`,
                    error.message
                );
            }
        });
    } else {
        console.error(
            "The provided input is not an array. Please pass an array of table IDs."
        );
    }
}

function modalHide(modelId) {
    $(modelId).modal("hide");
}
function modalShow(modelId) {
    $(modelId).modal("show");
}
function resetForm(formId) {
    $(formId).trigger("reset");
}
function resetSelect2(select2Id) {
    $(select2Id).select2("destroy").select2();
}

function dataTableReload() {
    $(".table").DataTable().ajax.reload();
}

async function doAjax(url, formData = {}, method = "POST") {
    return $.ajax({
        url: url,
        type: method,
        dataType: "json",
        data: formData,
        contentType: false,
        cache: false,
        processData: false,
    });
}

$(document).on("change", ".dramaHotSearchSwitch", function (e) {
    e.preventDefault();
    checkUserType(() => {
        var itemId = $(this).attr("rel");
        var status = $(this).is(":checked") ? 1 : 0;
        var url = `${domainUrl}dramaHotSearchSwitch`;
        var formData = new FormData();
        formData.append("drama_id", itemId);
        formData.append("status", status);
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
    });
});

$(document).on("change", ".dramaFeaturedSwitch", function (e) {
    e.preventDefault();
    checkUserType(() => {
        var itemId = $(this).attr("rel");
        var status = $(this).is(":checked") ? 1 : 0;
        var url = `${domainUrl}dramaFeaturedSwitch`;
        var formData = new FormData();
        formData.append("drama_id", itemId);
        formData.append("status", status);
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
    });
});

$(document).on("change", ".dramaActiveSwitch", function (e) {
    e.preventDefault();
    checkUserType(() => {
        var itemId = $(this).attr("rel");
        var status = $(this).is(":checked") ? 1 : 0;
        var url = `${domainUrl}dramaActiveSwitch`;
        var formData = new FormData();
        formData.append("drama_id", itemId);
        formData.append("status", status);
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
    });
});

$(document).on("click", ".editDrama", function (e) {
    e.preventDefault();
    var id = $(this).attr("rel");
    var title = $(this).data("title");
    var description = $(this).data("description");
    var category_ids = $(this).data("category_ids");
    var thumbnail = $(this).data("thumbnail");

    $("#drama_id").val(id);
    $("#edit_title").val(title);
    $("#edit_description").val(description);

    if (category_ids) {
        let selectedCategories = category_ids
            .toString()
            .split(",")
            .map((id) => id.trim());
        $("#edit_categories").val(selectedCategories).trigger("change");
    } else {
        $("#edit_categories").val([]).trigger("change");
    }

    $("#editThumbnailPreview").attr("src", thumbnail);

    modalShow("#editDramaModal");
});

$("#editDramaForm").on("submit", function (e) {
    e.preventDefault();
    checkUserType(() => {
        var url = `${domainUrl}editDramaForm`;
        var formId = "#editDramaForm";
        var formData = collectFormData(formId);
        showFormSpinner(formId);
        try {
            doAjax(url, formData).then(function (response) {
                hideFormSpinner(formId);
                if (response.status) {
                    reloadDataTables(["dramaTable"]);
                    modalHide("#editDramaModal");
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

$(document).on("click", ".deleteDrama", function (e) {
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
                            window.location.replace(`${domainUrl}dramas`);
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

$(document).on("click", ".editEpisode", function (e) {
    e.preventDefault();
    var id = $(this).attr("rel");
    var drama_id = $(this).data("drama_id");
    var episode_number = $(this).data("episode_number");
    var title = $(this).data("title");
    var description = $(this).data("description");
    var coins = $(this).data("coins");
    var thumbnail = $(this).data("thumbnail");

    $("#episode_id").val(id);
    $("#epi_drama_id").val(drama_id);
    $("#epi_edit_episode_number").val(episode_number);
    $("#epi_edit_coins").val(coins);
    $("#epi_edit_title").val(title);
    $("#epi_edit_description").val(description);
    $("#epi_editThumbnailPreview").attr("src", thumbnail);

    modalShow("#editEpisodeModal");
});

$("#editEpisodeForm").on("submit", function (e) {
    e.preventDefault();
    checkUserType(() => {
        var url = `${domainUrl}editEpisodeForm`;
        var formId = "#editEpisodeForm";
        var formData = collectFormData(formId);
        showFormSpinner(formId);
        try {
            doAjax(url, formData).then(function (response) {
                hideFormSpinner(formId);
                if (response.status) {
                    reloadDataTables(["dramaEpisodeTable", "episodeTable"]);
                    modalHide("#editEpisodeModal");
                    showSuccessToast(response.message);
                } else {
                    showErrorToast(response.message);
                }
            }).catch(function (error) {
                hideFormSpinner(formId);
                console.log("Error! : ", error);
                showErrorToast("Something went wrong!");
            });
        } catch (error) {
            console.log("Error! : ", error.message);
            showErrorToast(error.message);
        }
    });
});

$(document).on("click", ".deleteEpisode", function (e) {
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
                var url = `${domainUrl}deleteDramaEpisode`;
                var formData = new FormData();
                formData.append("episode_id", itemId);
                try {
                    doAjax(url, formData).then(function (response) {
                        if (response.status) {
                            reloadDataTables([
                                "dramaEpisodeTable",
                                "episodeTable",
                            ]);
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

document.addEventListener("DOMContentLoaded", () => {
    const msg = sessionStorage.getItem("flash_success");
    if (msg) {
        showSuccessToast(msg); // You can pass the message
        sessionStorage.removeItem("flash_success"); // Clear it after showing
    }
});

const generateVideoThumbnail = async (file, maxFileSizeMB = 1) => {
    try {
        if (!file || file?.type?.split("/")?.[0] !== "video") {
            console.log("Invalid input: Please provide a valid video file.");
            return null;
        }

        const createThumbnail = (video, scaleFactor, quality) => {
            return new Promise((resolve, reject) => {
                const canvas = document.createElement("canvas");
                canvas.width = video.videoWidth * scaleFactor;
                canvas.height = video.videoHeight * scaleFactor;

                const context = canvas.getContext("2d");
                context.drawImage(video, 0, 0, canvas.width, canvas.height);

                const thumbnailDataUrl = canvas.toDataURL(
                    "image/jpeg",
                    quality
                );
                const byteString = atob(thumbnailDataUrl.split(",")[1]);
                const byteLength = byteString.length;

                if (byteLength <= maxFileSizeMB * 1024 * 1024) {
                    resolve(thumbnailDataUrl);
                } else {
                    reject("Thumbnail size exceeds limit");
                }
            });
        };

        const url = await new Promise((resolve) => {
            const video = document.createElement("video");
            video.src = URL.createObjectURL(file);
            video.crossOrigin = "anonymous";

            video.addEventListener("loadeddata", () => {
                video.currentTime = 1;
            });

            video.addEventListener("seeked", async () => {
                let scaleFactor = 1.0;
                let quality = 1;
                const retrySteps = 10;

                for (let attempt = 0; attempt < retrySteps; attempt++) {
                    try {
                        const thumbnailUrl = await createThumbnail(
                            video,
                            scaleFactor,
                            quality
                        );
                        URL.revokeObjectURL(video.src);

                        function base64ToBlob(base64, mime = "image/png") {
                            const byteString = atob(base64.split(",")[1]);
                            const ab = new ArrayBuffer(byteString.length);
                            const ia = new Uint8Array(ab);
                            for (let i = 0; i < byteString.length; i++) {
                                ia[i] = byteString.charCodeAt(i);
                            }
                            return new Blob([ab], { type: mime });
                        }

                        const blob = base64ToBlob(thumbnailUrl, "image/png");

                        const thumbnailFile = new File(
                            [blob],
                            "thumbnail.png",
                            {
                                type: "image/png",
                            }
                        );
                        resolve(thumbnailFile);
                        return;
                    } catch (error) {
                        console.log(`Attempt ${attempt + 1} failed: ${error}`);
                        scaleFactor -= 0.1;
                        quality -= 0.1;
                        if (scaleFactor <= 0.1 || quality <= 0.1) {
                            break;
                        }
                    }
                }

                console.log(
                    "Failed to generate a thumbnail under 1 MB. Please try another video."
                );
                URL.revokeObjectURL(video.src);
                resolve(null);
            });

            video.onerror = () => {
                console.log("Error loading video. Please try again.");
                resolve(null);
            };
        });

        return url;
    } catch (error) {
        console.log("🚀 ~ generateThumbnail ~ error:", error);
    }
};

let autoGeneratedThumbnailFile = null;
let isCustomThumbnailUsed = false;

$("#content").on("change", async function () {
    const file = this.files[0];
    if (!file) return;

    const generated = await generateVideoThumbnail(file);

    if (generated) {
        autoGeneratedThumbnailFile = generated;

        const previewURL = URL.createObjectURL(generated);
        $("#thumbnailPreview").attr("src", previewURL);

        isCustomThumbnailUsed = false;
        $("#thumbnail").val("");
    }
});

$("#thumbnail").on("change", function () {
    const file = this.files[0];
    if (!file) return;

    isCustomThumbnailUsed = true;

    const previewURL = URL.createObjectURL(file);
    $("#thumbnailPreview").attr("src", previewURL);
});

$("#edit_content").on("change", async function () {
    const file = this.files[0];
    if (!file) return;

    const generated = await generateVideoThumbnail(file);

    if (generated) {
        autoGeneratedThumbnailFile = generated;

        const previewURL = URL.createObjectURL(generated);
        $("#epi_editThumbnailPreview").attr("src", previewURL);

        isCustomThumbnailUsed = false;
        $("#thumbnail").val("");
    }
});

$("#addEpisodeForm").on("submit", function (e) {
    e.preventDefault();
    checkUserType(async () => {
        var url = `${domainUrl}addEpisodeForm`;
        var formId = "#addEpisodeForm";
        var formData = collectFormData(formId);
        showFormSpinner(formId);
        try {
            const manualThumbInput = document.getElementById("thumbnail");

            if (isCustomThumbnailUsed && manualThumbInput.files.length > 0) {
                formData.append("thumbnail", manualThumbInput.files[0]);
            } else {
                formData.append("thumbnail", autoGeneratedThumbnailFile);
            }
            doAjax(url, formData).then(function (response) {
                hideFormSpinner(formId);
                if (response.status) {
                    reloadDataTables(["dramaEpisodeTable", "episodeTable"]);
                    modalHide("#addEpisodeModal");
                    resetForm(formId);
                    $("#thumbnailPreview").attr(
                        "src",
                        "{{ asset('assets/img/placeholder-2.png') }}"
                    );
                    showSuccessToast(response.message);
                } else {
                    showErrorToast(response.message);
                }
            }).catch(function (error) {
                hideFormSpinner(formId);
                console.log("Error! : ", error);
                showErrorToast("Something went wrong!");
            });
        } catch (error) {
            console.log("Error! : ", error.message);
            showErrorToast(error.message);
        }
    });
});

$(document).on("change", ".episodeLockSwitch", function (e) {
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

$("#bulkEpisodeForm").on("submit", async function (e) {
    e.preventDefault();
    // Show spinner
    showFormSpinner("#bulkEpisodeForm");

    const videos = $("input[name='episodes[]']")[0].files;

    if (videos.length > 10) {
        showErrorToast("You can only upload a maximum of 10 episodes at once.");
        hideFormSpinner("#bulkEpisodeForm");
        return false;
    }

    let formData = new FormData(this);
    let url = `${domainUrl}bulkEpisodeUpload`;

    // ✅ Generate thumbnails per video
    for (let i = 0; i < videos.length; i++) {
        let thumbFile = await generateVideoThumbnail(videos[i]);
        if (thumbFile) {
            const baseName = videos[i].name.split(".")[0];
            let renamedThumb = new File([thumbFile], `${baseName}.png`, { type: "image/png" });
            formData.append("thumbnails[]", renamedThumb);
        }
    }



    $.ajax({
        url: url,
        method: "POST",
        data: formData,
        processData: false,
        contentType: false,
        success: function (response) {
            hideFormSpinner("#bulkEpisodeForm");

            if (response.status) {
                reloadDataTables(["dramaEpisodeTable", "episodeTable"]);
                modalHide("#bulkEpisodeModal");
                resetForm("#bulkEpisodeForm");
                showSuccessToast(response.message);
            } else {
                showErrorToast(response.message);
            }
        },
        error: function (xhr) {
            hideFormSpinner("#bulkEpisodeForm");
            console.error("Bulk upload error:", xhr.responseText);
            showErrorToast("Something went wrong!");
        }
    });
});
