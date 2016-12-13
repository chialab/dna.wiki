## [DNA](DNA)[.MIXINS](DNA.MIXINS).PropertiesMixin
Simple Custom Component for properties initialization via attributes.
    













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

> [src/mixins/properties-component.js](src_mixins_properties-component.js), [line 80](src_mixins_properties-component.js#line80)

---




#### connectedCallback()



Sync initial attributes with properties.




























**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js), [line 124](src_mixins_properties-component.js#line124)

---




#### attributeChangedCallback(attrName, oldVal, newVal)



Sync attributes with properties.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`attrName` |*`String`* |The changed attribute name.|
|`oldVal` |*`String`* |The value of the attribute before the change.|
|`newVal` |*`String`* |The value of the attribute after the change.|

























**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js), [line 147](src_mixins_properties-component.js#line147)

---




#### propertyChangedCallback(propName, oldVal, newVal)



Callback for property changes.
- Just define the callback, do nothing.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*`String`* |The changed property name.|
|`oldVal` |*`String`* |The value of the property before the change.|
|`newVal` |*`String`* |The value of the property after the change.|

























**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js), [line 168](src_mixins_properties-component.js#line168)

---




#### observeProperty(propName, callback) *&rarr; {Object}*



Create a listener for node's property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*`string`* |The property name to observe.|
|`callback` |*`function`* |The callback to fire.|








**Returns**:


**Type**: *`Object`*
An object with `cancel` method.

















**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js), [line 182](src_mixins_properties-component.js#line182)

---




#### unobserveProperty(propName, callback)



Remove a listener for node's property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*`string`* |The property name to unobserve.|
|`callback` |*`function`* |The callback to remove.|

























**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js), [line 195](src_mixins_properties-component.js#line195)

---





**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js), [line 52](src_mixins_properties-component.js#line52)