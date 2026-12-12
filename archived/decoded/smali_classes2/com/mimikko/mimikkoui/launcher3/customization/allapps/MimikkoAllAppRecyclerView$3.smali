.class Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$3;
.super Landroid/support/v7/widget/RecyclerView$AdapterDataObserver;
.source "MimikkoAllAppRecyclerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$3;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$AdapterDataObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$3;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->d(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method
