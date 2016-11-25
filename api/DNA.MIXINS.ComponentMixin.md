## [DNA](DNA.md)[..MIXINS](DNA.MIXINS.md)ComponentMixin

THe base custom component mixins. Just add life cycles callback and `is` getter.
    













**Source:**

> [src/mixins/component.js](src_mixins_component.js.md), [line 1](src_mixins_component.js.md#line1)




  
  

### Members


##### is : *String*



**Type:** *String*

#### Properties:

| Name | Type | Description |
|---|---|---|
| `is` | *String* | Get component id. |















**Source:**

> [src/mixins/component.js](src_mixins_component.js.md), [line 8](src_mixins_component.js.md#line8)







### Methods



#### attributeChangedCallback(attrName, oldVal, newVal)



Fires when an attribute was added, removed, or updated.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`attrName` |*String* |The changed attribute name.|
|`oldVal` |*String* |The value of the attribute before the change.|
|`newVal` |*String* |The value of the attribute after the change.|
















**Source:**

> [src/mixins/component.js](src_mixins_component.js.md), [line 32](src_mixins_component.js.md#line32)











---




#### connectedCallback()



Fires when an instance was inserted into the document.



















**Source:**

> [src/mixins/component.js](src_mixins_component.js.md), [line 18](src_mixins_component.js.md#line18)











---




#### disconnectedCallback()



Fires when an instance was detached from the document.



















**Source:**

> [src/mixins/component.js](src_mixins_component.js.md), [line 25](src_mixins_component.js.md#line25)











---