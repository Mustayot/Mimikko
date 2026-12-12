.class public Ldef/bs;
.super Ljava/lang/Object;
.source "AnimatableTextProperties.java"


# instance fields
.field public final iF:Ldef/bi;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field public final iG:Ldef/bi;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field public final iH:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field public final iI:Ldef/bj;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/bi;Ldef/bi;Ldef/bj;Ldef/bj;)V
    .locals 0
    .param p1    # Ldef/bi;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Ldef/bi;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ldef/bj;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Ldef/bj;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Ldef/bs;->iF:Ldef/bi;

    .line 16
    iput-object p2, p0, Ldef/bs;->iG:Ldef/bi;

    .line 17
    iput-object p3, p0, Ldef/bs;->iH:Ldef/bj;

    .line 18
    iput-object p4, p0, Ldef/bs;->iI:Ldef/bj;

    return-void
.end method
