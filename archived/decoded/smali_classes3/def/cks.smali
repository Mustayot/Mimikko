.class public Ldef/cks;
.super Ljava/lang/Object;
.source "FormattingTuple.java"


# static fields
.field public static efG:Ldef/cks;


# instance fields
.field private efA:[Ljava/lang/Object;

.field private message:Ljava/lang/String;

.field private throwable:Ljava/lang/Throwable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Ldef/cks;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/cks;-><init>(Ljava/lang/String;)V

    sput-object v0, Ldef/cks;->efG:Ldef/cks;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, v0, v0}, Ldef/cks;-><init>(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Ldef/cks;->message:Ljava/lang/String;

    .line 46
    iput-object p3, p0, Ldef/cks;->throwable:Ljava/lang/Throwable;

    .line 47
    iput-object p2, p0, Ldef/cks;->efA:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public baF()[Ljava/lang/Object;
    .locals 1

    .line 55
    iget-object v0, p0, Ldef/cks;->efA:[Ljava/lang/Object;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Ldef/cks;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/cks;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method
