.class Ldef/oc$1;
.super Ldef/ru;
.source "ModelCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/oc;-><init>(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/ru<",
        "Ldef/oc$a<",
        "TA;>;TB;>;"
    }
.end annotation


# instance fields
.field final synthetic aDM:Ldef/oc;


# direct methods
.method constructor <init>(Ldef/oc;J)V
    .locals 0

    .line 31
    iput-object p1, p0, Ldef/oc$1;->aDM:Ldef/oc;

    invoke-direct {p0, p2, p3}, Ldef/ru;-><init>(J)V

    return-void
.end method


# virtual methods
.method protected a(Ldef/oc$a;Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ldef/oc$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oc$a<",
            "TA;>;TB;)V"
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Ldef/oc$a;->release()V

    return-void
.end method

.method protected synthetic e(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 31
    check-cast p1, Ldef/oc$a;

    invoke-virtual {p0, p1, p2}, Ldef/oc$1;->a(Ldef/oc$a;Ljava/lang/Object;)V

    return-void
.end method
