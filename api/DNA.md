## DNA
















**Source:**

> [dna-core/index.js](dna-core_index.js.md), [line 12](dna-core_index.js.md#line12)

### Classes

**[BaseComponent](DNA.BaseComponent.md)**


### Members

**[DOM](DNA.DOM.md)**

**[MIXINS](DNA.MIXINS.md)**

**[notifications](DNA.notifications.md)**

**[registry](DNA.registry.md)**


### Methods



#### *(static)* .define(name, Ctr, config)



Register a new component.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*`String`*
 |The id of the component.|
|`Ctr` |*`function`*
 |The component constructor.|
|`config` |*`Object`*
 |Optional component configuration.|

























**Source:**

> [dna-core/index.js](dna-core_index.js.md), [line 18](dna-core_index.js.md#line18)


---





#### *(static)* .render(node, Component, props) *&rarr; {HTMLElement}*



Create and append a new component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*`HTMLElement`*
 |The parent node.|
|`Component` |*`function`*
 |The component constructor.|
|`props` |*`Object`*
 |Optional set of properties to set to the component.|








**Returns**:


**Type**: *`HTMLElement`*

The new component instance.

















**Source:**

> [dna-core/index.js](dna-core_index.js.md), [line 31](dna-core_index.js.md#line31)


---





#### *(static)* .mix(...).with(superClass) *&rarr; {function}*



Mix a class with a mixin.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`superClass` |*`function`*
 |The class to extend.|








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
export const Mixin = (superClass) => class extend superClass {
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

> [dna-core/src/lib/mixins.js](dna-core_src_lib_mixins.js.md), [line 3](dna-core_src_lib_mixins.js.md#line3)


---





#### *(static)* .prop(ctrs) *&rarr; {[Property](Property.md)}*



Helper method for Property creation.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`ctrs` |*`function`*, *`Array`*
 |A single or a list of valid constructors for the property value.|








**Returns**:


**Type**: *`Property`*

The new property.

#### Properties:

| Name | Type | Description |
|---|---|---|
| `ANY` | *`Property`*
 | A property without type validation. |
| `STRING` | *`Property`*
 | A property which accepts only strings. |
| `BOOLEAN` | *`Property`*
 | A property which accepts only booleans. |
| `NUMBER` | *`Property`*
 | A property which accepts only numbers. |

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 216](dna-core_src_lib_property.js.md#line216)


---