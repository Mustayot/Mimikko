.class Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$d;
.super Landroid/database/DataSetObserver;
.source "MTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "d"
.end annotation


# instance fields
.field final synthetic cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;)V
    .locals 0

    .line 2206
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$d;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 2211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$d;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->populateFromPagerAdapter()V

    return-void
.end method

.method public onInvalidated()V
    .locals 1

    .line 2216
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$d;->cUx:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->populateFromPagerAdapter()V

    return-void
.end method
