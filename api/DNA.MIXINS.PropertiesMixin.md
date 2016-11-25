## [DNA](DNA.md)[..MIXINS](DNA.MIXINS.md)PropertiesMixin

Simple Custom Component for properties initialization via attributes.
    













**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js.md), [line 54](src_mixins_properties-component.js.md#line54)




  ### Examples

// my-component.js
import { BaseComponent } from '@dnajs/core';
export class MyComponent extends BaseComponent {
  get properties() {
    return { name: String };
  }
}

// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var temp = document.createElement('div');
temp.innerHTML = '&lt;my-component name="Albert">&lt;/my-component>';
var element = temp.firstChild;
console.log(element.name); // logs "Albert"

    
  


### Methods



#### attributeChangedCallback(attrName, oldVal, newVal)



Sync attributes with properties.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`attrName` |*String* |The changed attribute name.|
|`oldVal` |*String* |The value of the attribute before the change.|
|`newVal` |*String* |The value of the attribute after the change.|
















**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js.md), [line 150](src_mixins_properties-component.js.md#line150)











---




#### connectedCallback()



Sync initial attributes with properties.



















**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js.md), [line 127](src_mixins_properties-component.js.md#line127)











---




#### constructor()



Attach properties on component creation.



















**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js.md), [line 79](src_mixins_properties-component.js.md#line79)











---




#### observeProperty(propName, callback)* &rarr; {Object}*



Create a listener for node's property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*string* |The property name to observe.|
|`callback` |*function* |The callback to fire.|
















**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js.md), [line 171](src_mixins_properties-component.js.md#line171)










**Returns**:


**Type**: *Object*
An object with `cancel` method.

---




#### unobserveProperty(propName, callback)



Remove a listener for node's property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`propName` |*string* |The property name to unobserve.|
|`callback` |*function* |The callback to remove.|
















**Source:**

> [src/mixins/properties-component.js](src_mixins_properties-component.js.md), [line 184](src_mixins_properties-component.js.md#line184)











---