.class Lcom/zaaach/citypicker/CityPickerActivity$5;
.super Ljava/lang/Object;
.source "CityPickerActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 155
    iput-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$5;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 158
    iget-object p1, p0, Lcom/zaaach/citypicker/CityPickerActivity$5;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    iget-object p2, p0, Lcom/zaaach/citypicker/CityPickerActivity$5;->dCg:Lcom/zaaach/citypicker/CityPickerActivity;

    invoke-static {p2}, Lcom/zaaach/citypicker/CityPickerActivity;->h(Lcom/zaaach/citypicker/CityPickerActivity;)Ldef/boj;

    move-result-object p2

    invoke-virtual {p2, p3}, Ldef/boj;->qD(I)Ldef/bol;

    move-result-object p2

    invoke-virtual {p2}, Ldef/bol;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/zaaach/citypicker/CityPickerActivity;->a(Lcom/zaaach/citypicker/CityPickerActivity;Ljava/lang/String;)V

    return-void
.end method
