.class Ldef/ha$1;
.super Ljava/lang/Object;
.source "ViewGroupFocusHelper.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ha;->qZ()Landroid/view/View$OnFocusChangeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic acf:Ldef/ha;


# direct methods
.method constructor <init>(Ldef/ha;)V
    .locals 0

    .line 73
    iput-object p1, p0, Ldef/ha$1;->acf:Ldef/ha;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 77
    iget-object p1, p0, Ldef/ha$1;->acf:Ldef/ha;

    invoke-virtual {p1}, Ldef/ha;->qX()V

    .line 78
    iget-object p1, p0, Ldef/ha$1;->acf:Ldef/ha;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldef/ha;->N(Landroid/view/View;)V

    .line 79
    iget-object p1, p0, Ldef/ha$1;->acf:Ldef/ha;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldef/ha;->setAlpha(F)V

    .line 80
    iget-object p1, p0, Ldef/ha$1;->acf:Ldef/ha;

    invoke-virtual {p1}, Ldef/ha;->qV()V

    :cond_0
    return-void
.end method
