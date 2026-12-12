.class public Lio/requery/meta/q;
.super Lio/requery/meta/e;
.source "SetAttributeBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "S::",
        "Ljava/util/Set<",
        "TE;>;E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/meta/e<",
        "TT;TS;TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/util/Set;",
            ">;",
            "Ljava/lang/Class<",
            "TE;>;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2, p3}, Lio/requery/meta/e;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V

    return-void
.end method
