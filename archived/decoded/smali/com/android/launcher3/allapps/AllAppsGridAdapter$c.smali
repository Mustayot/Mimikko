.class public Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;
.super Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;
.source "AllAppsGridAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/AllAppsGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    .line 176
    invoke-direct {p0}, Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    const/4 p1, 0x1

    .line 177
    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;->setSpanIndexCacheEnabled(Z)V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {v0}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->b(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)Lcom/android/launcher3/allapps/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/e;->of()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/allapps/e$a;

    iget p1, p1, Lcom/android/launcher3/allapps/e$a;->Qq:I

    invoke-static {p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->aJ(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 186
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsGridAdapter$c;->OV:Lcom/android/launcher3/allapps/AllAppsGridAdapter;

    invoke-static {p1}, Lcom/android/launcher3/allapps/AllAppsGridAdapter;->c(Lcom/android/launcher3/allapps/AllAppsGridAdapter;)I

    move-result p1

    return p1
.end method
