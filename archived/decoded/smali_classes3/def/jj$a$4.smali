.class final Ldef/jj$a$4;
.super Ljava/lang/Object;
.source "LongPredicate.java"

# interfaces
.implements Ldef/jj;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jj$a;->k(Ldef/jj;)Ldef/jj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arP:Ldef/jj;


# direct methods
.method constructor <init>(Ldef/jj;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ldef/jj$a$4;->arP:Ldef/jj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(J)Z
    .locals 1

    .line 86
    iget-object v0, p0, Ldef/jj$a$4;->arP:Ldef/jj;

    invoke-interface {v0, p1, p2}, Ldef/jj;->test(J)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
