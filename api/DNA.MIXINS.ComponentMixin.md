## [DNA](DNA.md)[.MIXINS](DNA.MIXINS.md).ComponentMixin
The base custom component mixins. Just add life cycles callback and `is` getter.
    















**Source:**

> [dna-core/src/mixins/component.js](dna-core_src_mixins_component.js.md), [line 4](dna-core_src_mixins_component.js.md#line4)



### Properties


##### node : *HTMLElement*



**Type:** *`HTMLElement`*


#### Properties:

| Name | Type | Description |
|---|---|---|
| `node` | *`HTMLElement`*
 | Get component node reference. |

















**Source:**

> [dna-core/src/mixins/component.js](dna-core_src_mixins_component.js.md), [line 17](dna-core_src_mixins_component.js.md#line17)





### Methods



#### constructor()



Fires on component creation.




























**Source:**

> [dna-core/src/mixins/component.js](dna-core_src_mixins_component.js.md), [line 31](dna-core_src_mixins_component.js.md#line31)


---





#### connectedCallback()



Fires when an instance was inserted into the document.




























**Source:**

> [dna-core/src/mixins/component.js](dna-core_src_mixins_component.js.md), [line 41](dna-core_src_mixins_component.js.md#line41)


---





#### disconnectedCallback()



Fires when an instance was detached from the document.




























**Source:**

> [dna-core/src/mixins/component.js](dna-core_src_mixins_component.js.md), [line 51](dna-core_src_mixins_component.js.md#line51)


---





#### attributeChangedCallback(attrName, oldVal, newVal)



Fires when an attribute was added, removed, or updated.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`attrName` |*`String`*
 |The changed attribute name.|
|`oldVal` |*`String`*
 |The value of the attribute before the change.|
|`newVal` |*`String`*
 |The value of the attribute after the change.|

























**Source:**

> [dna-core/src/mixins/component.js](dna-core_src_mixins_component.js.md), [line 60](dna-core_src_mixins_component.js.md#line60)


---