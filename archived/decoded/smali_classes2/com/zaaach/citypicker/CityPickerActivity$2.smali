.class Lcom/zaaach/citypicker/CityPickerActivity$2;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Ldef/boh$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/zaaach/citypicker/CityPickerActivity;->ZQ()V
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

    .line 92
    iput-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$2;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ZT()V
    .locals 3

    .line 100
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$2;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->a(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boh;

    move-result-object v0

    const/16 v1, 0x6f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ldef/boh;->B(ILjava/lang/String;)V

    .line 101
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$2;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->b(Lcom/zaaach/citypicker/CityPickerActivity;)Lcom/amap/api/location/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/location/a;->gi()V

    return-void
.end method

.method public fc(Ljava/lang/String;)V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$2;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0, p1}, Lcom/zaaach/citypicker/CityPickerActivity;->a(Lcom/zaaach/citypicker/CityPickerActivity;Ljava/lang/String;)V

    return-void
.end method
