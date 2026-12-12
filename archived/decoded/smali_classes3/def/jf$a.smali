.class public Ldef/jf$a;
.super Ljava/lang/Object;
.source "IntUnaryOperator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/jf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static vl()Ldef/jf;
    .locals 1

    .line 28
    new-instance v0, Ldef/jf$a$1;

    invoke-direct {v0}, Ldef/jf$a$1;-><init>()V

    return-object v0
.end method
