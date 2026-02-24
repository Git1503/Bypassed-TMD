

   .method private final selectImageno()V
    .registers 5

    const/4 v0, 0x2
    new-array v0, v0, [Ljava/lang/CharSequence;

    const-string v1, "Take Photo"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0x0
    aput-object v1, v0, v2

    const-string v1, "Pick from Gallery"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0x1
    aput-object v1, v0, v2

    new-instance v1, Landroid/app/AlertDialog$Builder;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Select Image"
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance v2, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity$$ExternalSyntheticLambda0;
    invoke-direct {v2, v0, p0}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity$$ExternalSyntheticLambda0;-><init>([Ljava/lang/CharSequence;Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method