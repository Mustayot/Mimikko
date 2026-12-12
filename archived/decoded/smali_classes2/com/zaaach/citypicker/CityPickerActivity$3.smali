.class Lcom/zaaach/citypicker/CityPickerActivity$3;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Lcom/zaaach/citypicker/view/SideLetterBar$a;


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

    .line 115
    iput-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$3;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLetterChanged(Ljava/lang/String;)V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$3;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->a(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boh;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/boh;->mh(Ljava/lang/String;)I

    move-result p1

    .line 119
    iget-object v0, p0, Lcom/zaaach/citypicker/CityPickerActivity$3;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {v0}, Lcom/zaaach/citypicker/CityPickerActivity;->c(Lcom/zaaach/citypicker/CityPickerActivity;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method
