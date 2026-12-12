.class public Ldef/bey;
.super Ljava/lang/Object;
.source "ThemeConfigure.java"


# static fields
.field public static cQO:Ljava/lang/String; = "mimikko_sp"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hU(Ljava/lang/String;)V
    .locals 0
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 10
    sput-object p0, Ldef/bey;->cQO:Ljava/lang/String;

    return-void
.end method
