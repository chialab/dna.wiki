## [DNA](DNA)[.MIXINS](DNA.MIXINS).ComponentMixin
The base custom component mixins. Just add life cycles callback and `is` getter.
    















### Properties


#### node : *HTMLElement*



**Type:** *`HTMLElement`*

#### Properties:

| Name | Type | Description |
|---|---|---|
| `node` | *`HTMLElement`* | Get component node reference. |



















**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 17](src_mixins_component.js#line17)


### Methods



#### connectedCallback()



Fires when an instance was inserted into the document.




























**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 31](src_mixins_component.js#line31)

---




#### disconnectedCallback()



Fires when an instance was detached from the document.




























**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 40](src_mixins_component.js#line40)

---




#### attributeChangedCallback(attrName, oldVal, newVal)



Fires when an attribute was added, removed, or updated.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`attrName` |*`String`* |The changed attribute name.|
|`oldVal` |*`String`* |The value of the attribute before the change.|
|`newVal` |*`String`* |The value of the attribute after the change.|

























**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 47](src_mixins_component.js#line47)

---





**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 3](src_mixins_component.js#line3)