.class public final Lcom/jakewharton/rxbinding2/internal/a;
.super Ljava/lang/Object;
.source "Functions.java"


# annotations
.annotation build Landroid/support/annotation/RestrictTo;
    value = {
        .enum Landroid/support/annotation/RestrictTo$Scope;->LIBRARY_GROUP:Landroid/support/annotation/RestrictTo$Scope;
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jakewharton/rxbinding2/internal/a$a;
    }
.end annotation


# static fields
.field private static final bpg:Lcom/jakewharton/rxbinding2/internal/a$a;

.field public static final bph:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final bpi:Lio/reactivex/functions/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/functions/Predicate<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Lcom/jakewharton/rxbinding2/internal/a$a;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/jakewharton/rxbinding2/internal/a$a;-><init>(Ljava/lang/Boolean;)V

    sput-object v0, Lcom/jakewharton/rxbinding2/internal/a;->bpg:Lcom/jakewharton/rxbinding2/internal/a$a;

    .line 12
    sget-object v0, Lcom/jakewharton/rxbinding2/internal/a;->bpg:Lcom/jakewharton/rxbinding2/internal/a$a;

    sput-object v0, Lcom/jakewharton/rxbinding2/internal/a;->bph:Ljava/util/concurrent/Callable;

    .line 13
    sget-object v0, Lcom/jakewharton/rxbinding2/internal/a;->bpg:Lcom/jakewharton/rxbinding2/internal/a$a;

    sput-object v0, Lcom/jakewharton/rxbinding2/internal/a;->bpi:Lio/reactivex/functions/Predicate;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "No instances."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method
