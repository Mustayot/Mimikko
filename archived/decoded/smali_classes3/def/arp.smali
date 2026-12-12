.class public Ldef/arp;
.super Ljava/lang/Object;
.source "ConfigVersionInfo.java"


# annotations
.annotation runtime Ldef/apo;
    a = "b"
.end annotation


# instance fields
.field private a:I
    .annotation runtime Ldef/app;
        a = "b1"
        b = 0x2
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Ldef/arp;->a:I

    return v0
.end method

.method public final a(I)V
    .locals 0

    iput p1, p0, Ldef/arp;->a:I

    return-void
.end method
