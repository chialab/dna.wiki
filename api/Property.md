## Property
Power to the component's properties.
Type checking, validation, callbacks, events and attribute syncing.
#### Constructor
#### new Property()






























**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 8](dna-core_src_lib_property.js.md#line8)

---

  


### Methods



#### observe(callback) *&rarr; {[Property](Property.md)}*



Add a callback when the property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to trigger.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 46](dna-core_src_lib_property.js.md#line46)

---




#### unobserve(callback) *&rarr; {[Property](Property.md)}*



Remove a callback on property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to remove.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 57](dna-core_src_lib_property.js.md#line57)

---




#### accepts(Ctr) *&rarr; {Boolean}*



Check if a property accepts a given type as value.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`Ctr` |*`function`* |The constructor for the given type.|








**Returns**:


**Type**: *`Boolean`*


















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 85](dna-core_src_lib_property.js.md#line85)

---




#### named(name) *&rarr; {[Property](Property.md)}*



Set the property name.
It also set the attrName if `.attribute` method as been previously
invoked without arguments.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*`String`* |The property name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 95](dna-core_src_lib_property.js.md#line95)

---




#### default(initValue) *&rarr; {[Property](Property.md)}*



Set the property initial value.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`initValue` |*`any`* |The property initial value.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 107](dna-core_src_lib_property.js.md#line107)

---




#### attribute(attrName) *&rarr; {[Property](Property.md)}*



Set the attribute name to sync.
Invoked without arguments, it retrieve the name of the property.





**Parameters:**

| Name |Type | Default | Description |
|---|---|---|---|
|`attrName` |*`String`* |true |The attribute name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 119](dna-core_src_lib_property.js.md#line119)

---




#### dispatch(evName) *&rarr; {[Property](Property.md)}*



Add a DOM event name to dispatch on changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`* |The event name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 134](dna-core_src_lib_property.js.md#line134)

---




#### getter(callback) *&rarr; {[Property](Property.md)}*



Set a getter function for the property.
By default, the property value will be return.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The property getter.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 144](dna-core_src_lib_property.js.md#line144)

---




#### setter(callback) *&rarr; {[Property](Property.md)}*



Set a setter function for the property.
By default, the property value will be updated with given value
without any modification.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The property setter.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 157](dna-core_src_lib_property.js.md#line157)

---




#### validate(callback) *&rarr; {[Property](Property.md)}*



Set the property validator.
A validator should return `true` if the value is acceptable
or `false` if unaccaptable.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The property validtor.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 170](dna-core_src_lib_property.js.md#line170)

---




#### init(scope)



Attach the property to a scope (a component instance).
Set the default value if provided.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`scope` |*`Object`* |The scope which needs to be bound with the property.|

























**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 203](dna-core_src_lib_property.js.md#line203)

---





**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 8](dna-core_src_lib_property.js.md#line8)

## Property


#### new Property(A) *&rarr; {[Property](Property.md)}*



Create a Property instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`A` |*`function`*, *`Array`* |single or a list of valid constructors for the property value.|








**Returns**:


**Type**: *`Property`*


















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 14](dna-core_src_lib_property.js.md#line14)

---

  


### Methods



#### observe(callback) *&rarr; {[Property](Property.md)}*



Add a callback when the property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to trigger.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 46](dna-core_src_lib_property.js.md#line46)

---




#### unobserve(callback) *&rarr; {[Property](Property.md)}*



Remove a callback on property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to remove.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 57](dna-core_src_lib_property.js.md#line57)

---




#### accepts(Ctr) *&rarr; {Boolean}*



Check if a property accepts a given type as value.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`Ctr` |*`function`* |The constructor for the given type.|








**Returns**:


**Type**: *`Boolean`*


















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 85](dna-core_src_lib_property.js.md#line85)

---




#### named(name) *&rarr; {[Property](Property.md)}*



Set the property name.
It also set the attrName if `.attribute` method as been previously
invoked without arguments.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`name` |*`String`* |The property name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 95](dna-core_src_lib_property.js.md#line95)

---




#### default(initValue) *&rarr; {[Property](Property.md)}*



Set the property initial value.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`initValue` |*`any`* |The property initial value.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 107](dna-core_src_lib_property.js.md#line107)

---




#### attribute(attrName) *&rarr; {[Property](Property.md)}*



Set the attribute name to sync.
Invoked without arguments, it retrieve the name of the property.





**Parameters:**

| Name |Type | Default | Description |
|---|---|---|---|
|`attrName` |*`String`* |true |The attribute name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 119](dna-core_src_lib_property.js.md#line119)

---




#### dispatch(evName) *&rarr; {[Property](Property.md)}*



Add a DOM event name to dispatch on changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`* |The event name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 134](dna-core_src_lib_property.js.md#line134)

---




#### getter(callback) *&rarr; {[Property](Property.md)}*



Set a getter function for the property.
By default, the property value will be return.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The property getter.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 144](dna-core_src_lib_property.js.md#line144)

---




#### setter(callback) *&rarr; {[Property](Property.md)}*



Set a setter function for the property.
By default, the property value will be updated with given value
without any modification.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The property setter.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 157](dna-core_src_lib_property.js.md#line157)

---




#### validate(callback) *&rarr; {[Property](Property.md)}*



Set the property validator.
A validator should return `true` if the value is acceptable
or `false` if unaccaptable.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The property validtor.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 170](dna-core_src_lib_property.js.md#line170)

---




#### init(scope)



Attach the property to a scope (a component instance).
Set the default value if provided.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`scope` |*`Object`* |The scope which needs to be bound with the property.|

























**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 203](dna-core_src_lib_property.js.md#line203)

---





**Source:**

> [dna-core/src/lib/property.js](dna-core_src_lib_property.js.md), [line 14](dna-core_src_lib_property.js.md#line14)