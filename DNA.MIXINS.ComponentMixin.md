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



#### constructor()



Fires on component creation.




























**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 31](src_mixins_component.js#line31)

---




#### connectedCallback()



Fires when an instance was inserted into the document.




























**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 41](src_mixins_component.js#line41)

---




#### disconnectedCallback()



Fires when an instance was detached from the document.




























**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 51](src_mixins_component.js#line51)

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

> [src/mixins/component.js](src_mixins_component.js), [line 60](src_mixins_component.js#line60)

---





**Source:**

> [src/mixins/component.js](src_mixins_component.js), [line 4](src_mixins_component.js#line4)