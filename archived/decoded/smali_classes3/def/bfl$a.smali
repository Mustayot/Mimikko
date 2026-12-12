.class public final Ldef/bfl$a;
.super Ljava/lang/Object;
.source "ThemeAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bfl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final cRF:Ldef/bfl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Ldef/bfl;

    invoke-direct {v0}, Ldef/bfl;-><init>()V

    sput-object v0, Ldef/bfl$a;->cRF:Ldef/bfl;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
