.class public final enum Lio/requery/util/LanguageVersion;
.super Ljava/lang/Enum;
.source "LanguageVersion.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/requery/util/LanguageVersion;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum JAVA_1_5:Lio/requery/util/LanguageVersion;

.field public static final enum JAVA_1_6:Lio/requery/util/LanguageVersion;

.field public static final enum JAVA_1_7:Lio/requery/util/LanguageVersion;

.field public static final enum JAVA_1_8:Lio/requery/util/LanguageVersion;

.field public static final enum JAVA_1_9:Lio/requery/util/LanguageVersion;

.field private static dLj:Lio/requery/util/LanguageVersion;

.field private static final synthetic dLk:[Lio/requery/util/LanguageVersion;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 26
    new-instance v0, Lio/requery/util/LanguageVersion;

    const-string v1, "JAVA_1_5"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/requery/util/LanguageVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_5:Lio/requery/util/LanguageVersion;

    .line 27
    new-instance v0, Lio/requery/util/LanguageVersion;

    const-string v1, "JAVA_1_6"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lio/requery/util/LanguageVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_6:Lio/requery/util/LanguageVersion;

    .line 28
    new-instance v0, Lio/requery/util/LanguageVersion;

    const-string v1, "JAVA_1_7"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lio/requery/util/LanguageVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_7:Lio/requery/util/LanguageVersion;

    .line 29
    new-instance v0, Lio/requery/util/LanguageVersion;

    const-string v1, "JAVA_1_8"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lio/requery/util/LanguageVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_8:Lio/requery/util/LanguageVersion;

    .line 30
    new-instance v0, Lio/requery/util/LanguageVersion;

    const-string v1, "JAVA_1_9"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lio/requery/util/LanguageVersion;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_9:Lio/requery/util/LanguageVersion;

    const/4 v0, 0x5

    .line 24
    new-array v1, v0, [Lio/requery/util/LanguageVersion;

    sget-object v7, Lio/requery/util/LanguageVersion;->JAVA_1_5:Lio/requery/util/LanguageVersion;

    aput-object v7, v1, v2

    sget-object v7, Lio/requery/util/LanguageVersion;->JAVA_1_6:Lio/requery/util/LanguageVersion;

    aput-object v7, v1, v3

    sget-object v7, Lio/requery/util/LanguageVersion;->JAVA_1_7:Lio/requery/util/LanguageVersion;

    aput-object v7, v1, v4

    sget-object v7, Lio/requery/util/LanguageVersion;->JAVA_1_8:Lio/requery/util/LanguageVersion;

    aput-object v7, v1, v5

    sget-object v7, Lio/requery/util/LanguageVersion;->JAVA_1_9:Lio/requery/util/LanguageVersion;

    aput-object v7, v1, v6

    sput-object v1, Lio/requery/util/LanguageVersion;->dLk:[Lio/requery/util/LanguageVersion;

    :try_start_0
    const-string v1, "java.specification.version"

    .line 36
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v7, -0x1

    .line 37
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v8

    const v9, 0xb9fb

    if-eq v8, v9, :cond_0

    packed-switch v8, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v2, "1.9"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :pswitch_1
    const-string v0, "1.8"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :pswitch_2
    const-string v0, "1.7"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    goto :goto_1

    :pswitch_3
    const-string v0, "1.6"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_1

    :pswitch_4
    const-string v0, "1.5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    const-string v0, "0.9"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_1

    .line 60
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_8:Lio/requery/util/LanguageVersion;

    goto :goto_2

    .line 56
    :pswitch_5
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_9:Lio/requery/util/LanguageVersion;

    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    goto :goto_3

    .line 53
    :pswitch_6
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_8:Lio/requery/util/LanguageVersion;

    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    goto :goto_3

    .line 50
    :pswitch_7
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_7:Lio/requery/util/LanguageVersion;

    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    goto :goto_3

    .line 47
    :pswitch_8
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_6:Lio/requery/util/LanguageVersion;

    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    goto :goto_3

    .line 44
    :pswitch_9
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_5:Lio/requery/util/LanguageVersion;

    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    goto :goto_3

    .line 41
    :pswitch_a
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_7:Lio/requery/util/LanguageVersion;

    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    goto :goto_3

    .line 60
    :goto_2
    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 63
    :catch_0
    sget-object v0, Lio/requery/util/LanguageVersion;->JAVA_1_7:Lio/requery/util/LanguageVersion;

    sput-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xbdb8
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static current()Lio/requery/util/LanguageVersion;
    .locals 1

    .line 68
    sget-object v0, Lio/requery/util/LanguageVersion;->dLj:Lio/requery/util/LanguageVersion;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lio/requery/util/LanguageVersion;
    .locals 1

    .line 24
    const-class v0, Lio/requery/util/LanguageVersion;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/requery/util/LanguageVersion;

    return-object p0
.end method

.method public static values()[Lio/requery/util/LanguageVersion;
    .locals 1

    .line 24
    sget-object v0, Lio/requery/util/LanguageVersion;->dLk:[Lio/requery/util/LanguageVersion;

    invoke-virtual {v0}, [Lio/requery/util/LanguageVersion;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/requery/util/LanguageVersion;

    return-object v0
.end method


# virtual methods
.method public atLeast(Lio/requery/util/LanguageVersion;)Z
    .locals 1

    .line 72
    invoke-virtual {p0}, Lio/requery/util/LanguageVersion;->ordinal()I

    move-result v0

    invoke-virtual {p1}, Lio/requery/util/LanguageVersion;->ordinal()I

    move-result p1

    if-lt v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
