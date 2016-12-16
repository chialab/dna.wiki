## DNA














### Classes

**[BaseComponent](DNA.BaseComponent)**


### Members

**[DOM](DNA.DOM)**

**[MIXINS](DNA.MIXINS)**

**[notifications](DNA.notifications)**

**[registry](DNA.registry)**


### Methods



#### *(static)* .define(name, Ctr, config)



Register a new component.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*`String`* |The id of the component.|
|`Ctr` |*`function`* |The component constructor.|
|`config` |*`Object`* |Optional component configuration.|

























**Source:**

> [index.js](index.js), [line 18](index.js#line18)

---




#### *(static)* .render(node, Component, props) *&rarr; {HTMLElement}*



Create and append a new component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*`HTMLElement`* |The parent node.|
|`Component` |*`function`* |The component constructor.|
|`props` |*`Object`* |Optional set of properties to set to the component.|








**Returns**:


**Type**: *`HTMLElement`*
The new component instance.

















**Source:**

> [index.js](index.js), [line 31](index.js#line31)

---




#### *(static)* .mix(...).with(superClass) *&rarr; {function}*



Mix a class with a mixin.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`superClass` |*`function`* |The class to extend.|








**Returns**:


**Type**: *`function`*
A mixed class.

#### Example

```js
// my-super.js
export class MySuperClass {
    constructor() {
        // do something
    }
}
```
```js
// mixin.js
export const Mixin = (superClass) => class extends superClass {
    constructor() {
        super();
        // do something else
    }
};
```
```js
import { mix } from '@dnajs/core';
import { MySuperClass } from './my-super.js';
import { Mixin } from './mixin.js';

export class MixedClass extends mix(MySuperClass).with(Mixin) {
    ...
}
```












**Authors:**
    
* Justin Fagnani (https://github.com/justinfagnani)
    







**Source:**

> [src/lib/mixins.js](src_lib_mixins.js), [line 3](src_lib_mixins.js#line3)

---




#### *(static)* .prop(ctrs) *&rarr; {[Property](Property)}*



Helper method for Property creation.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`ctrs` |*`function`*, *`Array`* |A single or a list of valid constructors for the property value.|








**Returns**:


**Type**: *`Property`*
The new property.

#### Properties:

| Name | Type | Description |
|---|---|---|
| `ANY` | *`Property`* | A property without type validation. |
| `STRING` | *`Property`* | A property which accepts only strings. |
| `BOOLEAN` | *`Property`* | A property which accepts only booleans. |
| `NUMBER` | *`Property`* | A property which accepts only numbers. |

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 216](src_lib_property.js#line216)

---





**Source:**

> [index.js](index.js), [line 12](index.js#line12)