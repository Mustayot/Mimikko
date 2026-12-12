.class final Landroid/arch/lifecycle/o$1;
.super Ljava/lang/Object;
.source "Transformations.java"

# interfaces
.implements Landroid/arch/lifecycle/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/arch/lifecycle/o;->a(Landroid/arch/lifecycle/LiveData;Ldef/g;)Landroid/arch/lifecycle/LiveData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/arch/lifecycle/l<",
        "TX;>;"
    }
.end annotation


# instance fields
.field final synthetic bR:Landroid/arch/lifecycle/i;

.field final synthetic bS:Ldef/g;


# direct methods
.method constructor <init>(Landroid/arch/lifecycle/i;Ldef/g;)V
    .locals 0

    .line 67
    iput-object p1, p0, Landroid/arch/lifecycle/o$1;->bR:Landroid/arch/lifecycle/i;

    iput-object p2, p0, Landroid/arch/lifecycle/o$1;->bS:Ldef/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TX;)V"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Landroid/arch/lifecycle/o$1;->bR:Landroid/arch/lifecycle/i;

    iget-object v1, p0, Landroid/arch/lifecycle/o$1;->bS:Ldef/g;

    invoke-interface {v1, p1}, Ldef/g;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/arch/lifecycle/i;->setValue(Ljava/lang/Object;)V

    return-void
.end method
