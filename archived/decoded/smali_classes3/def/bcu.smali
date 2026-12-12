.class public Ldef/bcu;
.super Ldef/bct;
.source "PathPreviewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bct<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1, p2}, Ldef/bct;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic a(Landroid/widget/ImageView;Ljava/lang/Object;I)Z
    .locals 0

    .line 30
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Ldef/bcu;->a(Landroid/widget/ImageView;Ljava/lang/String;I)Z

    move-result p1

    return p1
.end method

.method protected a(Landroid/widget/ImageView;Ljava/lang/String;I)Z
    .locals 2

    .line 38
    invoke-static {}, Lcom/mimikko/mimikkoui/photo_process/album/b;->apT()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object p3

    .line 39
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/photo_process/album/c;->apU()Lcom/mimikko/mimikkoui/photo_process/album/d;

    move-result-object p3

    sget v0, Ldef/bcw;->cGQ:I

    sget v1, Ldef/bcw;->cGR:I

    .line 40
    invoke-interface {p3, p1, p2, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/d;->a(Landroid/widget/ImageView;Ljava/lang/String;II)V

    const/4 p1, 0x1

    return p1
.end method
