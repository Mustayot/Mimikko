.class Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$1;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Ldef/boh$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->ZR()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$1;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ZT()V
    .locals 3

    .line 196
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$1;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->a(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Ldef/boh;

    move-result-object v0

    const/16 v1, 0x6f

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ldef/boh;->B(ILjava/lang/String;)V

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$1;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->gi()V

    return-void
.end method

.method public fc(Ljava/lang/String;)V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$1;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->a(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;Ljava/lang/String;)V

    return-void
.end method
