.class final Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Any;
.super Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;


# instance fields
.field final _property:Lcom/flurry/org/codehaus/jackson/map/deser/SettableAnyProperty;

.field final _propertyName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/map/deser/SettableAnyProperty;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;-><init>(Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Any;->_property:Lcom/flurry/org/codehaus/jackson/map/deser/SettableAnyProperty;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Any;->_propertyName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public assign(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Any;->_property:Lcom/flurry/org/codehaus/jackson/map/deser/SettableAnyProperty;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Any;->_propertyName:Ljava/lang/String;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Any;->value:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1, v2}, Lcom/flurry/org/codehaus/jackson/map/deser/SettableAnyProperty;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
