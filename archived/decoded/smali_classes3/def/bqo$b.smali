.class public Ldef/bqo$b;
.super Ljava/lang/Object;
.source "Function.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bqo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final dHd:Z

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, p1, v0}, Ldef/bqo$b;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p1, p0, Ldef/bqo$b;->name:Ljava/lang/String;

    .line 111
    iput-boolean p2, p0, Ldef/bqo$b;->dHd:Z

    return-void
.end method


# virtual methods
.method public aJg()Z
    .locals 1

    .line 119
    iget-boolean v0, p0, Ldef/bqo$b;->dHd:Z

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Ldef/bqo$b;->name:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Ldef/bqo$b;->name:Ljava/lang/String;

    return-object v0
.end method
