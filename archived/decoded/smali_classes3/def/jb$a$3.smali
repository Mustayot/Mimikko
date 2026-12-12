.class final Ldef/jb$a$3;
.super Ljava/lang/Object;
.source "IntPredicate.java"

# interfaces
.implements Ldef/jb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jb$a;->c(Ldef/jb;Ldef/jb;)Ldef/jb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arF:Ldef/jb;

.field final synthetic arG:Ldef/jb;


# direct methods
.method constructor <init>(Ldef/jb;Ldef/jb;)V
    .locals 0

    .line 64
    iput-object p1, p0, Ldef/jb$a$3;->arF:Ldef/jb;

    iput-object p2, p0, Ldef/jb$a$3;->arG:Ldef/jb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .locals 2

    .line 67
    iget-object v0, p0, Ldef/jb$a$3;->arF:Ldef/jb;

    invoke-interface {v0, p1}, Ldef/jb;->test(I)Z

    move-result v0

    iget-object v1, p0, Ldef/jb$a$3;->arG:Ldef/jb;

    invoke-interface {v1, p1}, Ldef/jb;->test(I)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method
