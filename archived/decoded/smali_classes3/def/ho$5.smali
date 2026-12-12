.class final Ldef/ho$5;
.super Ljava/lang/Object;
.source "ComparatorCompat.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ho;->c(Ldef/kk;)Ldef/ho;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aqf:Ldef/kk;


# direct methods
.method constructor <init>(Ldef/kk;)V
    .locals 0

    .line 156
    iput-object p1, p0, Ldef/ho$5;->aqf:Ldef/kk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 160
    iget-object v0, p0, Ldef/ho$5;->aqf:Ldef/kk;

    invoke-interface {v0, p1}, Ldef/kk;->applyAsInt(Ljava/lang/Object;)I

    move-result p1

    .line 161
    iget-object v0, p0, Ldef/ho$5;->aqf:Ldef/kk;

    invoke-interface {v0, p2}, Ldef/kk;->applyAsInt(Ljava/lang/Object;)I

    move-result p2

    .line 162
    invoke-static {p1, p2}, Ldef/hu;->ad(II)I

    move-result p1

    return p1
.end method
