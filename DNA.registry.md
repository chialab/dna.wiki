## [DNA](DNA).registry
A custom components registry.
It replicates the [CustomElementRegistry interface](https://www.w3.org/TR/custom-elements/#custom-elements-api).
    
















### Methods



#### *(static)* define(name, Ctr, config)



Register a new component.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*`String`* |The id of the component.|
|`Ctr` |*`function`* |The component constructor.|
|`config` |*`Object`* |Optional component configuration.|

























**Source:**

> [src/lib/registry.js](src_lib_registry.js), [line 28](src_lib_registry.js#line28)

---




#### *(static)* get(name, full) *&rarr; {function|Object}*



Retrieve a component constructor by id.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*`String`* |The component id.|
|`full` |*`Boolean`* |Get the full component descriptor.|








**Returns**:


**Type**: *`function`*, *`Object`*
The component constructor or a component descriptor.

















**Source:**

> [src/lib/registry.js](src_lib_registry.js), [line 47](src_lib_registry.js#line47)

---





**Source:**

> [src/lib/registry.js](src_lib_registry.js), [line 4](src_lib_registry.js#line4)