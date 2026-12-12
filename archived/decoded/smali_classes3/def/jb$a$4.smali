.class final Ldef/jb$a$4;
.super Ljava/lang/Object;
.source "IntPredicate.java"

# interfaces
.implements Ldef/jb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jb$a;->k(Ldef/jb;)Ldef/jb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arF:Ldef/jb;


# direct methods
.method constructor <init>(Ldef/jb;)V
    .locals 0

    .line 80
    iput-object p1, p0, Ldef/jb$a$4;->arF:Ldef/jb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .locals 1

    .line 83
    iget-object v0, p0, Ldef/jb$a$4;->arF:Ldef/jb;

    invoke-interface {v0, p1}, Ldef/jb;->test(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
