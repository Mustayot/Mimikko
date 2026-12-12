.class Ldef/bga$2;
.super Landroid/widget/ArrayAdapter;
.source "PromptDialogController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bga;->b([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic cSv:Ldef/bga;


# direct methods
.method constructor <init>(Ldef/bga;Landroid/content/Context;IILjava/util/List;)V
    .locals 0

    .line 305
    iput-object p1, p0, Ldef/bga$2;->cSv:Ldef/bga;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;IILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 308
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 309
    iget-object p3, p0, Ldef/bga$2;->cSv:Ldef/bga;

    iget-object p3, p3, Ldef/bga;->mCheckedItems:[Z

    if-eqz p3, :cond_0

    iget-object p3, p0, Ldef/bga$2;->cSv:Ldef/bga;

    invoke-static {p3}, Ldef/bga;->j(Ldef/bga;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 310
    iget-object p3, p0, Ldef/bga$2;->cSv:Ldef/bga;

    iget-object p3, p3, Ldef/bga;->mCheckedItems:[Z

    aget-boolean p3, p3, p1

    if-eqz p3, :cond_0

    .line 312
    iget-object p3, p0, Ldef/bga$2;->cSv:Ldef/bga;

    invoke-static {p3}, Ldef/bga;->j(Ldef/bga;)Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxListView;->setItemChecked(IZ)V

    :cond_0
    return-object p2
.end method
