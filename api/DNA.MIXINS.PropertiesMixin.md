## [DNA](DNA.md)[.MIXINS](DNA.MIXINS.md).PropertiesMixin
Simple Custom Component for properties initialization via attributes.
    















**Source:**

> [dna-core/src/mixins/properties-component.js](dna-core_src_mixins_properties-component.js.md), [line 52](dna-core_src_mixins_properties-component.js.md#line52)

### Example

```js
// my-component.js
import { BaseComponent } from '@dnajs/core';
export class MyComponent extends BaseComponent {
  get properties() {
    return { name: String };
  }
}
```
```js
// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var temp = document.createElement('div');
temp.innerHTML = '&lt;my-component name="Albert">&lt;/my-component>';
var element = temp.firstChild;
console.log(element.name); // logs "Albert"
```



### Methods



#### constructor()



Attach properties on component creation.




























**Source:**

> [dna-core/src/mixins/properties-component.js](dna-core_src_mixins_properties-component.js.md), [line 80](dna-core_src_mixins_properties-component.js.md#line80)


---





#### connectedCallback()



Sync initial attributes with properties.




























**Source:**

> [dna-core/src/mixins/properties-component.js](dna-core_src_mixins_properties-component.js.md), [line 124](dna-core_src_mixins_properties-component.js.md#line124)


---





#### attributeChangedCallback(attrName, oldVal, newVal)



Sync attributes with properties.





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

> [dna-core/src/mixins/properties-component.js](dna-core_src_mixins_properties-component.js.md), [line 147](dna-core_src_mixins_properties-component.js.md#line147)


---





#### propertyChangedCallback(propName, oldVal, newVal)



Callback for property changes.
- Just define the callback, do nothing.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*`String`*
 |The changed property name.|
|`oldVal` |*`String`*
 |The value of the property before the change.|
|`newVal` |*`String`*
 |The value of the property after the change.|

























**Source:**

> [dna-core/src/mixins/properties-component.js](dna-core_src_mixins_properties-component.js.md), [line 168](dna-core_src_mixins_properties-component.js.md#line168)


---





#### observeProperty(propName, callback) *&rarr; {Object}*



Create a listener for node's property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*`string`*
 |The property name to observe.|
|`callback` |*`function`*
 |The callback to fire.|








**Returns**:


**Type**: *`Object`*

An object with `cancel` method.

















**Source:**

> [dna-core/src/mixins/properties-component.js](dna-core_src_mixins_properties-component.js.md), [line 182](dna-core_src_mixins_properties-component.js.md#line182)


---





#### unobserveProperty(propName, callback)



Remove a listener for node's property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*`string`*
 |The property name to unobserve.|
|`callback` |*`function`*
 |The callback to remove.|

























**Source:**

> [dna-core/src/mixins/properties-component.js](dna-core_src_mixins_properties-component.js.md), [line 195](dna-core_src_mixins_properties-component.js.md#line195)


---