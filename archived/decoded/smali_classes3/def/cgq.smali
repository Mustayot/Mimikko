.class public Ldef/cgq;
.super Ldef/cgn;
.source "CFlowPlusState.java"


# instance fields
.field private ebe:[Ljava/lang/Object;


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ldef/cgn;-><init>()V

    .line 21
    iput-object p1, p0, Ldef/cgq;->ebe:[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 25
    invoke-direct {p0, p2}, Ldef/cgn;-><init>(Ljava/lang/Object;)V

    .line 26
    iput-object p1, p0, Ldef/cgq;->ebe:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 1

    .line 30
    iget-object v0, p0, Ldef/cgq;->ebe:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method
