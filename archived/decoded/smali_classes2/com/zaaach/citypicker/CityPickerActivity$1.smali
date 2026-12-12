.class Lcom/zaaach/citypicker/CityPickerActivity$1;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Lcom/amap/api/location/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/zaaach/citypicker/CityPickerActivity;->ZP()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dCg:Lcom/zaaach/citypicker/CityPickerActivity;


# direct methods
.method constructor <init>(Lcom/zaaach/citypicker/CityPickerActivity;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$1;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 72
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 73
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getCity()Ljava/lang/String;

    move-result-object v0

    .line 74
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->fW()Ljava/lang/String;

    move-result-object p1

    .line 75
    invoke-static {v0, p1}, Ldef/boo;->aw(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 76
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$1;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->a(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boh;

    move-result-object v0

    const/16 v1, 0x378

    invoke-virtual {v0, v1, p1}, Ldef/boh;->B(ILjava/lang/String;)V

    goto :goto_0

    .line 79
    :cond_0
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$1;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {p1}, Lcom/zaaach/citypicker/CityPickerActivity;->a(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boh;

    move-result-object p1

    const/16 v0, 0x29a

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ldef/boh;->B(ILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
