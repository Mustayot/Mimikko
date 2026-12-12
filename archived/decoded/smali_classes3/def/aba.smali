.class public Ldef/aba;
.super Ljava/lang/Object;
.source "Edit.java"


# instance fields
.field private aKL:J

.field private aKM:D

.field private baJ:J

.field private baK:D


# direct methods
.method public constructor <init>(JJDD)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-wide p3, p0, Ldef/aba;->baJ:J

    .line 20
    iput-wide p7, p0, Ldef/aba;->baK:D

    .line 21
    iput-wide p1, p0, Ldef/aba;->aKL:J

    .line 22
    iput-wide p5, p0, Ldef/aba;->aKM:D

    return-void
.end method


# virtual methods
.method public Ck()J
    .locals 2

    .line 34
    iget-wide v0, p0, Ldef/aba;->aKL:J

    return-wide v0
.end method

.method public Cl()D
    .locals 2

    .line 38
    iget-wide v0, p0, Ldef/aba;->aKM:D

    return-wide v0
.end method

.method public JV()J
    .locals 2

    .line 26
    iget-wide v0, p0, Ldef/aba;->baJ:J

    return-wide v0
.end method

.method public JW()D
    .locals 2

    .line 30
    iget-wide v0, p0, Ldef/aba;->baK:D

    return-wide v0
.end method
