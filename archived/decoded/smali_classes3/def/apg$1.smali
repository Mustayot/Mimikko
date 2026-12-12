.class final Ldef/apg$1;
.super Ljava/lang/Object;
.source "GeoFenceManager.java"

# interfaces
.implements Lcom/amap/api/location/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/apg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic bCn:Ldef/apg;


# direct methods
.method constructor <init>(Ldef/apg;)V
    .locals 0

    iput-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/amap/api/location/AMapLocation;)V
    .locals 11

    :try_start_0
    iget-object v0, p0, Ldef/apg$1;->bCn:Ldef/apg;

    iput-object p1, v0, Ldef/apg;->bCk:Lcom/amap/api/location/AMapLocation;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v5

    if-nez v5, :cond_0

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    invoke-static {}, Ldef/asf;->b()J

    move-result-wide v5

    iput-wide v5, p1, Ldef/apg;->c:J

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    const/4 v5, 0x5

    invoke-virtual {p1, v5, v4, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const-string v5, "\u5b9a\u4f4d\u5931\u8d25"

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v6

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->fU()Ljava/lang/String;

    move-result-object v7

    new-array v8, v0, [Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "locationDetail:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->fT()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v8, v1

    invoke-static {v5, v6, v7, v8}, Ldef/asf;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const/4 v5, 0x6

    if-eqz p1, :cond_2

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    iput v1, p1, Ldef/apg;->d:I

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    invoke-virtual {p1, v5, v4, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    goto :goto_1

    :cond_2
    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    iget-boolean p1, p1, Ldef/apg;->a:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    const/4 v1, 0x7

    invoke-virtual {p1, v1}, Ldef/apg;->a(I)V

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "interval"

    const-wide/16 v6, 0x7d0

    invoke-virtual {p1, v1, v6, v7}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    const/16 v1, 0x8

    invoke-virtual {p1, v1, v4, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V

    :cond_3
    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    iget v1, p1, Ldef/apg;->d:I

    add-int/2addr v1, v0

    iput v1, p1, Ldef/apg;->d:I

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    iget p1, p1, Ldef/apg;->d:I

    const/4 v0, 0x3

    if-lt p1, v0, :cond_4

    iget-object p1, p0, Ldef/apg$1;->bCn:Ldef/apg;

    invoke-virtual {p1, v5, v4, v2, v3}, Ldef/apg;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    :goto_1
    return-void
.end method
