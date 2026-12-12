.class public Ldef/ol$a;
.super Ljava/lang/Object;
.source "UnitModelLoader.java"

# interfaces
.implements Ldef/oe;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Model:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/oe<",
        "TModel;TModel;>;"
    }
.end annotation


# static fields
.field private static final aEh:Ldef/ol$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ol$a<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 93
    new-instance v0, Ldef/ol$a;

    invoke-direct {v0}, Ldef/ol$a;-><init>()V

    sput-object v0, Ldef/ol$a;->aEh:Ldef/ol$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static zb()Ldef/ol$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/ol$a<",
            "TT;>;"
        }
    .end annotation

    .line 97
    sget-object v0, Ldef/ol$a;->aEh:Ldef/ol$a;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/oh;)Ldef/od;
    .locals 0
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/oh;",
            ")",
            "Ldef/od<",
            "TModel;TModel;>;"
        }
    .end annotation

    .line 111
    invoke-static {}, Ldef/ol;->za()Ldef/ol;

    move-result-object p1

    return-object p1
.end method

.method public yM()V
    .locals 0

    return-void
.end method
