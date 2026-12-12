.class final Landroid/arch/lifecycle/o$2;
.super Ljava/lang/Object;
.source "Transformations.java"

# interfaces
.implements Landroid/arch/lifecycle/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/arch/lifecycle/o;->b(Landroid/arch/lifecycle/LiveData;Ldef/g;)Landroid/arch/lifecycle/LiveData;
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

.field bT:Landroid/arch/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/arch/lifecycle/LiveData<",
            "TY;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ldef/g;Landroid/arch/lifecycle/i;)V
    .locals 0

    .line 128
    iput-object p1, p0, Landroid/arch/lifecycle/o$2;->bS:Ldef/g;

    iput-object p2, p0, Landroid/arch/lifecycle/o$2;->bR:Landroid/arch/lifecycle/i;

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

    .line 133
    iget-object v0, p0, Landroid/arch/lifecycle/o$2;->bS:Ldef/g;

    invoke-interface {v0, p1}, Ldef/g;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/arch/lifecycle/LiveData;

    .line 134
    iget-object v0, p0, Landroid/arch/lifecycle/o$2;->bT:Landroid/arch/lifecycle/LiveData;

    if-ne v0, p1, :cond_0

    return-void

    .line 137
    :cond_0
    iget-object v0, p0, Landroid/arch/lifecycle/o$2;->bT:Landroid/arch/lifecycle/LiveData;

    if-eqz v0, :cond_1

    .line 138
    iget-object v0, p0, Landroid/arch/lifecycle/o$2;->bR:Landroid/arch/lifecycle/i;

    iget-object v1, p0, Landroid/arch/lifecycle/o$2;->bT:Landroid/arch/lifecycle/LiveData;

    invoke-virtual {v0, v1}, Landroid/arch/lifecycle/i;->a(Landroid/arch/lifecycle/LiveData;)V

    .line 140
    :cond_1
    iput-object p1, p0, Landroid/arch/lifecycle/o$2;->bT:Landroid/arch/lifecycle/LiveData;

    .line 141
    iget-object p1, p0, Landroid/arch/lifecycle/o$2;->bT:Landroid/arch/lifecycle/LiveData;

    if-eqz p1, :cond_2

    .line 142
    iget-object p1, p0, Landroid/arch/lifecycle/o$2;->bR:Landroid/arch/lifecycle/i;

    iget-object v0, p0, Landroid/arch/lifecycle/o$2;->bT:Landroid/arch/lifecycle/LiveData;

    new-instance v1, Landroid/arch/lifecycle/o$2$1;

    invoke-direct {v1, p0}, Landroid/arch/lifecycle/o$2$1;-><init>(Landroid/arch/lifecycle/o$2;)V

    invoke-virtual {p1, v0, v1}, Landroid/arch/lifecycle/i;->a(Landroid/arch/lifecycle/LiveData;Landroid/arch/lifecycle/l;)V

    :cond_2
    return-void
.end method
