.class public Ldef/ir$a;
.super Ljava/lang/Object;
.source "DoubleUnaryOperator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ir;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static vk()Ldef/ir;
    .locals 1

    .line 31
    new-instance v0, Ldef/ir$a$1;

    invoke-direct {v0}, Ldef/ir$a$1;-><init>()V

    return-object v0
.end method
