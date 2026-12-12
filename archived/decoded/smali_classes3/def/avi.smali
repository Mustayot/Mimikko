.class public Ldef/avi;
.super Ldef/avj;
.source "GuideWindow.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    .line 15
    invoke-direct {p0, p1, p2, v0}, Ldef/avj;-><init>(Landroid/content/Context;Landroid/view/View;I)V

    .line 16
    invoke-virtual {p0}, Ldef/avi;->aaA()Ldef/avj;

    return-void
.end method


# virtual methods
.method public aaA()Ldef/avj;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x53

    .line 20
    invoke-super {p0, v1, v0, v0}, Ldef/avj;->p(III)Ldef/avj;

    move-result-object v0

    return-object v0
.end method

.method public cb(J)V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 28
    invoke-super {p0, p1, p2, v0, v1}, Ldef/avj;->u(JJ)V

    return-void
.end method

.method public show()V
    .locals 4

    const-wide/16 v0, 0x2710

    const-wide/16 v2, 0x1f4

    .line 24
    invoke-super {p0, v0, v1, v2, v3}, Ldef/avj;->u(JJ)V

    return-void
.end method
