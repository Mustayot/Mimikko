.class public Ldef/rb$a;
.super Ljava/lang/Object;
.source "DrawableCrossFadeFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/rb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final aJr:I = 0x12c


# instance fields
.field private aJp:Z

.field private final aJs:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x12c

    .line 51
    invoke-direct {p0, v0}, Ldef/rb$a;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Ldef/rb$a;->aJs:I

    return-void
.end method


# virtual methods
.method public By()Ldef/rb;
    .locals 3

    .line 79
    new-instance v0, Ldef/rb;

    iget v1, p0, Ldef/rb$a;->aJs:I

    iget-boolean v2, p0, Ldef/rb$a;->aJp:Z

    invoke-direct {v0, v1, v2}, Ldef/rb;-><init>(IZ)V

    return-object v0
.end method

.method public bo(Z)Ldef/rb$a;
    .locals 0

    .line 74
    iput-boolean p1, p0, Ldef/rb$a;->aJp:Z

    return-object p0
.end method
