.class Lcom/mimikko/servant/function/debug/b$a;
.super Ljava/lang/Object;
.source "ServantDebugWindowManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/debug/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field static final dgO:Lcom/mimikko/servant/function/debug/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    new-instance v0, Lcom/mimikko/servant/function/debug/b;

    invoke-direct {v0}, Lcom/mimikko/servant/function/debug/b;-><init>()V

    sput-object v0, Lcom/mimikko/servant/function/debug/b$a;->dgO:Lcom/mimikko/servant/function/debug/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
