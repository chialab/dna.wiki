## DNA















**Source:**

> [index.js](index.js.md), [line 12](index.js.md#line12)




  
  ### Classes
      
**[BaseComponent](DNA.BaseComponent.md)**


### Namespaces

**[.DOM](DNA.DOM.md)**

**[.MIXINS](DNA.MIXINS.md)**

**[.registry](DNA.registry.md)**


### Methods



#### *(static) *.define(name, Ctr, config)



Register a new component.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*String* |The id of the component.|
|`Ctr` |*function* |The component constructor.|
|`config` |*Object* |Optional component configuration.|
















**Source:**

> [index.js](index.js.md), [line 18](index.js.md#line18)











---




#### *(static) *.isArray(obj)* &rarr; {Boolean}*



Check if an value is an array.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`obj` |*** |The value to check.|
















**Source:**

> [src/lib/typeof.js](src_lib_typeof.js.md), [line 49](src_lib_typeof.js.md#line49)










**Returns**:


**Type**: *Boolean*


---




#### *(static) *.isFunction(obj)* &rarr; {Boolean}*



Check if an value is a function.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`obj` |*** |The value to check.|
















**Source:**

> [src/lib/typeof.js](src_lib_typeof.js.md), [line 1](src_lib_typeof.js.md#line1)










**Returns**:


**Type**: *Boolean*


---




#### *(static) *.isObject(obj)* &rarr; {Boolean}*



Check if an value is an object.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`obj` |*** |The value to check.|
















**Source:**

> [src/lib/typeof.js](src_lib_typeof.js.md), [line 25](src_lib_typeof.js.md#line25)










**Returns**:


**Type**: *Boolean*


---




#### *(static) *.isString(obj)* &rarr; {Boolean}*



Check if an value is a string.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`obj` |*** |The value to check.|
















**Source:**

> [src/lib/typeof.js](src_lib_typeof.js.md), [line 13](src_lib_typeof.js.md#line13)










**Returns**:


**Type**: *Boolean*


---




#### *(static) *.isUndefined(obj)* &rarr; {Boolean}*



Check if an value is undefined.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`obj` |*** |The value to check.|
















**Source:**

> [src/lib/typeof.js](src_lib_typeof.js.md), [line 37](src_lib_typeof.js.md#line37)










**Returns**:


**Type**: *Boolean*


---




#### *(static) *.mix(...).with(superClass)* &rarr; {function}*



Mix a class with a mixin.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`superClass` |*function* |The class to extend.|
















**Source:**

> [src/lib/mixins.js](src_lib_mixins.js.md), [line 7](src_lib_mixins.js.md#line7)










**Returns**:


**Type**: *function*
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


---




#### *(static) *.prop(ctrs)* &rarr; {[Property](Property.md)}*



Helper method for Property creation.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`ctrs` |*Property*, *function*, *Array* |A Property to clone or a single or a list of valid constructors for the property value.|


#### Properties:

| Name | Type | Description |
|---|---|---|
| `ANY` | *Property* | A property without type validation. |
| `STRING` | *Property* | A property which accepts only strings. |
| `BOOLEAN` | *Property* | A property which accepts only booleans. |
| `NUMBER` | *Property* | A property which accepts only numbers. |















**Source:**

> [src/lib/property.js](src_lib_property.js.md), [line 223](src_lib_property.js.md#line223)










**Returns**:


**Type**: *Property*
The new property.

---




#### *(static) *.render(node, Component, props)* &rarr; {HTMLElement}*



Create and append a new component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The parent node.|
|`Component` |*function* |The component constructor.|
|`props` |*Object* |Optional set of properties to set to the component.|
















**Source:**

> [index.js](index.js.md), [line 31](index.js.md#line31)










**Returns**:


**Type**: *HTMLElement*
The new component instance.

---




#### *(static) *.shim(Original)* &rarr; {function}*



Shim original Element constructors in order to be used with `new`.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`Original` |*function* |The original constructor to shim.|
















**Source:**

> [src/lib/shim.js](src_lib_shim.js.md), [line 18](src_lib_shim.js.md#line18)










**Returns**:


**Type**: *function*
The shimmed constructor.

#### Example

```js
// shim audio element
import { shim } from '@dnajs/core';

class MyAudio extends shim(HTMLAudioElement) {
    ...
}

let audio = new MyAudio();
```


---