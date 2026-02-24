

  .method private static final selectImageno$lambda-15([Ljava/lang/CharSequence;Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;Landroid/content/DialogInterface;I)V
    .registers 7

    const-string v0, "$options"
    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    # Get clicked item
    aget-object v0, p0, p3

    ##############################################
    # OPTION 1: TAKE PHOTO   (index=0, req=0)
    ##############################################
    const-string v1, "Take Photo"
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :check_gallery

    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.media.action.IMAGE_CAPTURE"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0
    invoke-virtual {p1, v0, v1}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->startActivityForResult(Landroid/content/Intent;I)V
    goto :end

    ##############################################
    # OPTION 2: PICK FROM GALLERY (index=1, req=1)
    ##############################################
    :check_gallery
    aget-object v0, p0, p3

    const-string v1, "Pick from Gallery"
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :end

    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.PICK"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "Select Image"
    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;
    move-result-object v0

    const/4 v1, 0x1
    invoke-virtual {p1, v0, v1}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :end
    return-void
.end method