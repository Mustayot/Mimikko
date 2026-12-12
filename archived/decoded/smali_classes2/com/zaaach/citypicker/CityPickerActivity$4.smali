.class Lcom/zaaach/citypicker/CityPickerActivity$4;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/zaaach/citypicker/CityPickerActivity;->Qz()V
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

    .line 124
    iput-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    .line 133
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 134
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 135
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {p1}, Lcom/zaaach/citypicker/CityPickerActivity;->d(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 136
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {p1}, Lcom/zaaach/citypicker/CityPickerActivity;->e(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 137
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {p1}, Lcom/zaaach/citypicker/CityPickerActivity;->f(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setVisibility(I)V

    goto :goto_1

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->d(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 140
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->f(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 141
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->g(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/bok;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bok;->mi(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 142
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 145
    :cond_1
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->e(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 146
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->h(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boj;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/boj;->bN(Ljava/util/List;)V

    goto :goto_1

    .line 143
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$4;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {p1}, Lcom/zaaach/citypicker/CityPickerActivity;->e(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/view/ViewGroup;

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
