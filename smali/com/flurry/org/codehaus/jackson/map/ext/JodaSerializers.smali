.class public Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/flurry/org/codehaus/jackson/map/util/Provider;


# static fields
.field static final _serializers:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;->_serializers:Ljava/util/HashMap;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;->_serializers:Ljava/util/HashMap;

    const-class v1, Lorg/joda/time/DateTime;

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$DateTimeSerializer;

    invoke-direct {v2}, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$DateTimeSerializer;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;->_serializers:Ljava/util/HashMap;

    const-class v1, Lorg/joda/time/LocalDateTime;

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$LocalDateTimeSerializer;

    invoke-direct {v2}, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$LocalDateTimeSerializer;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;->_serializers:Ljava/util/HashMap;

    const-class v1, Lorg/joda/time/LocalDate;

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$LocalDateSerializer;

    invoke-direct {v2}, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$LocalDateSerializer;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;->_serializers:Ljava/util/HashMap;

    const-class v1, Lorg/joda/time/DateMidnight;

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$DateMidnightSerializer;

    invoke-direct {v2}, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers$DateMidnightSerializer;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;->_serializers:Ljava/util/HashMap;

    const-class v1, Lorg/joda/time/Period;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/map/ser/std/ToStringSerializer;->instance:Lcom/flurry/org/codehaus/jackson/map/ser/std/ToStringSerializer;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public provide()Ljava/util/Collection;
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/ext/JodaSerializers;->_serializers:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
