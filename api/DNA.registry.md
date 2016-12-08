## [DNA](DNA.md).registry
A custom components registry.
It replicates the [CustomElementRegistry interface](https://www.w3.org/TR/custom-elements/#custom-elements-api).
    















**Source:**

> [dna-core/src/lib/registry.js](dna-core_src_lib_registry.js.md), [line 4](dna-core_src_lib_registry.js.md#line4)




### Methods



#### *(static)* define(name, Ctr, config)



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

> [dna-core/src/lib/registry.js](dna-core_src_lib_registry.js.md), [line 28](dna-core_src_lib_registry.js.md#line28)


---





#### *(static)* get(name, full) *&rarr; {function|Object}*



Retrieve a component constructor by id.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*`String`*
 |The component id.|
|`full` |*`Boolean`*
 |Get the full component descriptor.|








**Returns**:


**Type**: *`function`*, *`Object`*

The component constructor or a component descriptor.

















**Source:**

> [dna-core/src/lib/registry.js](dna-core_src_lib_registry.js.md), [line 47](dna-core_src_lib_registry.js.md#line47)


---