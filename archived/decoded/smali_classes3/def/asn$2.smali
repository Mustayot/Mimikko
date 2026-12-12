.class final Ldef/asn$2;
.super Ljava/lang/Object;
.source "GPSLocation.java"

# interfaces
.implements Landroid/location/GpsStatus$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/asn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic bGu:Ldef/asn;


# direct methods
.method constructor <init>(Ldef/asn;)V
    .locals 0

    iput-object p1, p0, Ldef/asn$2;->bGu:Ldef/asn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onGpsStatusChanged(I)V
    .locals 3

    iget-object v0, p0, Ldef/asn$2;->bGu:Ldef/asn;

    iget-object v1, p0, Ldef/asn$2;->bGu:Ldef/asn;

    iget-object v1, v1, Ldef/asn;->bGn:Landroid/location/LocationManager;

    iget-object v2, p0, Ldef/asn$2;->bGu:Ldef/asn;

    iget-object v2, v2, Ldef/asn;->bGs:Landroid/location/GpsStatus;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getGpsStatus(Landroid/location/GpsStatus;)Landroid/location/GpsStatus;

    move-result-object v1

    iput-object v1, v0, Ldef/asn;->bGs:Landroid/location/GpsStatus;

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object p1, p0, Ldef/asn$2;->bGu:Ldef/asn;

    iget-object p1, p1, Ldef/asn;->bGs:Landroid/location/GpsStatus;

    invoke-virtual {p1}, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    iget-object v1, p0, Ldef/asn$2;->bGu:Ldef/asn;

    iget-object v1, v1, Ldef/asn;->bGs:Landroid/location/GpsStatus;

    invoke-virtual {v1}, Landroid/location/GpsStatus;->getMaxSatellites()I

    move-result v1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    if-ge v0, v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/GpsSatellite;

    invoke-virtual {v2}, Landroid/location/GpsSatellite;->usedInFix()Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Ldef/asn$2;->bGu:Ldef/asn;

    iput v0, p1, Ldef/asn;->i:I

    :goto_1
    return-void
.end method
