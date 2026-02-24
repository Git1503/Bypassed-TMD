
   
    
    .method public onLocationChanged(Landroid/location/Location;)V
    .registers 6

    if-eqz p1, :cond_24

    .line 726
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->isMockLocation:Z

    .line 733
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->pLat:Ljava/lang/String;

    .line 734
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->pLong:Ljava/lang/String;

    .line 735
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->getAddressFromLocation(DD)V

    :cond_24
    return-void
.end method


       ////////Actual Code

       .method public onLocationChanged(Landroid/location/Location;)V
    .registers 6

    if-eqz p1, :cond_32

    .line 726
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_d

    .line 727
    invoke-virtual {p1}, Landroid/location/Location;->isMock()Z

    move-result v0

    goto :goto_11

    .line 729
    :cond_d
    invoke-virtual {p1}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v0

    .line 726
    :goto_11
    
    iput-boolean v0, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->isMockLocation:Z

    .line 733
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->pLat:Ljava/lang/String;

    .line 734
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->pLong:Ljava/lang/String;

    .line 735
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/cms/epanchayat/mas/fragments/AttendanceActivity;->getAddressFromLocation(DD)V

    :cond_32
    return-void
.end method

   