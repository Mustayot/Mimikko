.class public Ldef/km$a;
.super Ljava/lang/Object;
.source "UnaryOperator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/km;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static vo()Ldef/km;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/km<",
            "TT;>;"
        }
    .end annotation

    .line 22
    new-instance v0, Ldef/km$a$1;

    invoke-direct {v0}, Ldef/km$a$1;-><init>()V

    return-object v0
.end method
