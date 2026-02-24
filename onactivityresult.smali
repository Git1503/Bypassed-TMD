

  .method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 12

    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1
    if-ne p2, v0, :end

    ################################################
    # CAMERA RESULT   requestCode = 0
    ################################################
    const/4 v1, 0x0
    if-ne p1, v1, :check_gallery

    if-eqz p3, :end

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;
    move-result-object v2
    if-eqz v2, :end

    const-string v3, "data"
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/graphics/Bitmap;

    iput-object v2, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->capturedBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x1
    iput-boolean v3, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->isFaceDetectionInProgress:Z

    if-eqz v2, :end

    invoke-direct {p0, v2}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->detectFace(Landroid/graphics/Bitmap;)V

    goto :end

    ################################################
    # GALLERY RESULT   requestCode = 1
    ################################################
    :check_gallery
    const/4 v1, 0x1
    if-ne p1, v1, :end

    if-eqz p3, :end

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v2
    if-eqz v2, :end

    invoke-virtual {p0}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v4
    if-eqz v4, :end

    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    move-result-object v5

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    if-eqz v5, :end

    iput-object v5, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->capturedBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x1
    iput-boolean v3, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->isFaceDetectionInProgress:Z

    invoke-direct {p0, v5}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->detectFace(Landroid/graphics/Bitmap;)V

    :end
    return-void
.end method