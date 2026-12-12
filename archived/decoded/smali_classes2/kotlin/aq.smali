.class public final Lkotlin/aq;
.super Ljava/lang/Object;
.source "Unit.kt"


# annotations
.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u0010\n\u0002\u0010\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0002\u0008\u0002J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    aMD = {
        "",
        "",
        "toString",
        "",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# static fields
.field public static final dNh:Lkotlin/aq;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Lkotlin/aq;

    invoke-direct {v0}, Lkotlin/aq;-><init>()V

    sput-object v0, Lkotlin/aq;->dNh:Lkotlin/aq;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "kotlin.Unit"

    return-object v0
.end method
