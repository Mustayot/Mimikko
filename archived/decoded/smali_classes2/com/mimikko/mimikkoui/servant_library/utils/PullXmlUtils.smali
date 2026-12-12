.class public Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;
.super Ljava/lang/Object;
.source "PullXmlUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private bMa:Ljava/lang/String;

.field private bMb:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field private bMc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private bMd:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private bMe:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMa:Ljava/lang/String;

    .line 94
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMb:Ljava/lang/Class;

    .line 95
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    .line 96
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMd:Ljava/util/Map;

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMd:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 343
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->eH(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 345
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMd:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/reflect/Method;

    .line 346
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 347
    invoke-virtual {v2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Ljava/lang/Class;Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/xmlpull/v1/XmlPullParser;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 261
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMd:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 264
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMd:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 267
    :goto_0
    invoke-interface {p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 268
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p2, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-interface {p2, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, p1

    invoke-direct {p0, v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 8

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMa:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMd:Ljava/util/Map;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMb:Ljava/lang/Class;

    .line 201
    :goto_0
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/reflect/Method;

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMd:Ljava/util/Map;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    .line 204
    :goto_1
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 205
    iget-object v5, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMa:Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->eH(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 206
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 212
    :try_start_0
    iget-object v4, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v4}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v4

    iget-object v5, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMa:Ljava/lang/String;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-direct {p0, v4, v5, v6}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v4

    const-string v5, "log"

    .line 215
    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    return-void
.end method

.method private b(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 228
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 230
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->empty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMb:Ljava/lang/Class;

    .line 231
    :goto_0
    invoke-direct {p0, v1, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    :goto_1
    if-eqz v1, :cond_1

    .line 236
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 238
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->valueOfTE(Ljava/lang/String;)Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    move-result-object v2

    .line 239
    sget-object v3, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->EMPTY:Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    if-ne v2, v3, :cond_2

    .line 240
    invoke-direct {p0, v1, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->a(Ljava/lang/Class;Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_3

    :catch_0
    move-exception v1

    goto :goto_2

    .line 242
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMb:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 244
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMb:Ljava/lang/Class;

    invoke-direct {p0, v1, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->a(Ljava/lang/Class;Lorg/xmlpull/v1/XmlPullParser;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :goto_2
    const-string v2, "log"

    .line 247
    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    :cond_2
    :goto_3
    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMa:Ljava/lang/String;

    .line 251
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->a(Lorg/xmlpull/v1/XmlPullParser;)V

    return-void
.end method

.method private c(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 279
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->valueOfTE(Ljava/lang/String;)Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;

    move-result-object p1

    .line 280
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 281
    sget-object v1, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$1;->cOu:[I

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils$TypeEnum;->ordinal()I

    move-result p1

    aget p1, v1, p1

    packed-switch p1, :pswitch_data_0

    return-object p2

    :pswitch_0
    return-object v0

    .line 297
    :pswitch_1
    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 295
    :pswitch_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 293
    :pswitch_3
    invoke-static {v0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    return-object p1

    .line 291
    :pswitch_4
    invoke-static {v0}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object p1

    return-object p1

    .line 289
    :pswitch_5
    invoke-static {v0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    :pswitch_6
    const/4 p1, 0x0

    .line 287
    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    return-object p1

    .line 285
    :pswitch_7
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(Ljava/lang/String;)Ljava/lang/Byte;

    move-result-object p1

    return-object p1

    .line 283
    :pswitch_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private eG(Ljava/lang/String;)V
    .locals 4

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMb:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 170
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMc:Ljava/util/List;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 175
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    .line 181
    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMe:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-direct {p0, v1, p1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "log"

    .line 184
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 187
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMa:Ljava/lang/String;

    return-void
.end method

.method private eH(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 315
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v1

    .line 316
    invoke-static {v1}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v1

    invoke-virtual {v0, p1, v1}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    const-string v1, "set"

    .line 317
    invoke-virtual {v0, p1, v1}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private varargs i(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 331
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 333
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    .line 334
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    aget-object p3, p3, v2

    invoke-direct {p0, v0, p3}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->c(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    aput-object p3, v1, v2

    invoke-virtual {p2, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public d(Landroid/content/res/XmlResourceParser;)Ljava/util/List;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/res/XmlResourceParser;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 138
    :try_start_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getEventType()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 151
    :pswitch_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->eG(Ljava/lang/String;)V

    goto :goto_1

    .line 147
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->b(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_1

    .line 143
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMc:Ljava/util/List;

    .line 154
    :goto_1
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    goto :goto_0

    .line 156
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMc:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 158
    :catch_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public x(Ljava/io/InputStream;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 110
    invoke-interface {v0, p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 113
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p1

    :goto_0
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    if-eqz p1, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    .line 126
    :pswitch_0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->eG(Ljava/lang/String;)V

    goto :goto_1

    .line 122
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->b(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_1

    .line 118
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMc:Ljava/util/List;

    .line 129
    :goto_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p1

    goto :goto_0

    .line 131
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_library/utils/PullXmlUtils;->bMc:Ljava/util/List;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
