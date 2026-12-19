.class final Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Regular;
.super Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;


# instance fields
.field final _property:Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;-><init>(Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue;Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Regular;->_property:Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;

    return-void
.end method


# virtual methods
.method public assign(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Regular;->_property:Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/PropertyValue$Regular;->value:Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
