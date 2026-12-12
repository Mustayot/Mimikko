.class Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 201
    iput-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    .line 212
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 213
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 214
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->b(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 215
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->c(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 216
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->d(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setVisibility(I)V

    goto :goto_1

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->b(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->d(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->e(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Ldef/bok;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bok;->mi(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 221
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 224
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->c(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 225
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->f(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Ldef/boj;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/boj;->bN(Ljava/util/List;)V

    goto :goto_1

    .line 222
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity$2;->bRX:Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;->c(Lcom/mimikko/mimikkoui/city_picker/CityPickerActivity;)Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_1
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
