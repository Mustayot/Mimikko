.class public Ldef/rd;
.super Ljava/lang/Object;
.source "NoTransition.java"

# interfaces
.implements Ldef/re;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/rd$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/re<",
        "TR;>;"
    }
.end annotation


# static fields
.field static final aJt:Ldef/rd;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/rd<",
            "*>;"
        }
    .end annotation
.end field

.field private static final aJu:Ldef/rf;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/rf<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Ldef/rd;

    invoke-direct {v0}, Ldef/rd;-><init>()V

    sput-object v0, Ldef/rd;->aJt:Ldef/rd;

    .line 15
    new-instance v0, Ldef/rd$a;

    invoke-direct {v0}, Ldef/rd$a;-><init>()V

    sput-object v0, Ldef/rd;->aJu:Ldef/rf;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static BA()Ldef/re;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/re<",
            "TR;>;"
        }
    .end annotation

    .line 44
    sget-object v0, Ldef/rd;->aJt:Ldef/rd;

    return-object v0
.end method

.method public static Bz()Ldef/rf;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/rf<",
            "TR;>;"
        }
    .end annotation

    .line 36
    sget-object v0, Ldef/rd;->aJu:Ldef/rf;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ldef/re$a;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
