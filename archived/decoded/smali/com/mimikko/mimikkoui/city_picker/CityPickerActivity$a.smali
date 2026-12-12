.class Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$a;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Lcom/amap/api/location/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private bRY:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a(Lcom/amap/api/location/AMapLocation;)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 77
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->e(Lcom/amap/api/location/AMapLocation;)V

    :cond_1
    return-void
.end method
