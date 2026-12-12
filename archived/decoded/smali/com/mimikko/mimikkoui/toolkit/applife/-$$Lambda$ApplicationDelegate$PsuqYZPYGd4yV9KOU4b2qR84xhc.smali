.class public final synthetic Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;->INSTANCE:Lcom/mimikko/mimikkoui/toolkit/applife/-$$Lambda$ApplicationDelegate$PsuqYZPYGd4yV9KOU4b2qR84xhc;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    check-cast p2, Lcom/mimikko/mimikkoui/toolkit/applife/a;

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate;->lambda$PsuqYZPYGd4yV9KOU4b2qR84xhc(Lcom/mimikko/mimikkoui/toolkit/applife/a;Lcom/mimikko/mimikkoui/toolkit/applife/a;)I

    move-result p1

    return p1
.end method
