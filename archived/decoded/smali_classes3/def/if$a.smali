.class public Ldef/if$a;
.super Ljava/lang/Object;
.source "BooleanConsumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/if;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ldef/if;Ldef/if;)Ldef/if;
    .locals 1

    .line 34
    new-instance v0, Ldef/if$a$1;

    invoke-direct {v0, p0, p1}, Ldef/if$a$1;-><init>(Ldef/if;Ldef/if;)V

    return-object v0
.end method
