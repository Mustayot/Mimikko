.class final Ldef/ix$a$1;
.super Ljava/lang/Object;
.source "IndexedPredicate.java"

# interfaces
.implements Ldef/ix;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ix$a;->l(Ldef/jr;)Ldef/ix;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ix<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic apM:Ldef/jr;


# direct methods
.method constructor <init>(Ldef/jr;)V
    .locals 0

    .line 37
    iput-object p1, p0, Ldef/ix$a$1;->apM:Ldef/jr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public e(ILjava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)Z"
        }
    .end annotation

    .line 40
    iget-object p1, p0, Ldef/ix$a$1;->apM:Ldef/jr;

    invoke-interface {p1, p2}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
