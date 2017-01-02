## Property
Power to the component's properties.
Type checking, validation, callbacks, events and attribute syncing.
#### Constructor
#### new Property()






























**Source:**

> [src/lib/property.js](src_lib_property.js), [line 8](src_lib_property.js#line8)

---

  


### Methods



#### observe(callback) *&rarr; {[Property](Property)}*



Add a callback when the property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to trigger.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 48](src_lib_property.js#line48)

---




#### unobserve(callback) *&rarr; {[Property](Property)}*



Remove a callback on property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to remove.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 59](src_lib_property.js#line59)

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

> [src/lib/property.js](src_lib_property.js), [line 87](src_lib_property.js#line87)

---




#### named(name) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 97](src_lib_property.js#line97)

---




#### default(initValue) *&rarr; {[Property](Property)}*



Set the property initial value.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`initValue` |*`any`* |The property initial value.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 109](src_lib_property.js#line109)

---




#### attribute(attrName) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 121](src_lib_property.js#line121)

---




#### dispatch(evName) *&rarr; {[Property](Property)}*



Add a DOM event name to dispatch on changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`* |The event name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 136](src_lib_property.js#line136)

---




#### getter(callback) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 146](src_lib_property.js#line146)

---




#### setter(callback) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 159](src_lib_property.js#line159)

---




#### validate(callback) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 172](src_lib_property.js#line172)

---




#### init(scope)



Attach the property to a scope (a component instance).
Set the default value if provided.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`scope` |*`Object`* |The scope which needs to be bound with the property.|

























**Source:**

> [src/lib/property.js](src_lib_property.js), [line 205](src_lib_property.js#line205)

---





**Source:**

> [src/lib/property.js](src_lib_property.js), [line 8](src_lib_property.js#line8)

## Property


#### new Property(A) *&rarr; {[Property](Property)}*



Create a Property instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`A` |*`function`*, *`Array`* |single or a list of valid constructors for the property value.|








**Returns**:


**Type**: *`Property`*


















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 14](src_lib_property.js#line14)

---

  


### Methods



#### observe(callback) *&rarr; {[Property](Property)}*



Add a callback when the property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to trigger.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 48](src_lib_property.js#line48)

---




#### unobserve(callback) *&rarr; {[Property](Property)}*



Remove a callback on property changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`callback` |*`function`* |The callback to remove.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 59](src_lib_property.js#line59)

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

> [src/lib/property.js](src_lib_property.js), [line 87](src_lib_property.js#line87)

---




#### named(name) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 97](src_lib_property.js#line97)

---




#### default(initValue) *&rarr; {[Property](Property)}*



Set the property initial value.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`initValue` |*`any`* |The property initial value.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 109](src_lib_property.js#line109)

---




#### attribute(attrName) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 121](src_lib_property.js#line121)

---




#### dispatch(evName) *&rarr; {[Property](Property)}*



Add a DOM event name to dispatch on changes.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`* |The event name.|








**Returns**:


**Type**: *`Property`*
The property instance for chaining.

















**Source:**

> [src/lib/property.js](src_lib_property.js), [line 136](src_lib_property.js#line136)

---




#### getter(callback) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 146](src_lib_property.js#line146)

---




#### setter(callback) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 159](src_lib_property.js#line159)

---




#### validate(callback) *&rarr; {[Property](Property)}*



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

> [src/lib/property.js](src_lib_property.js), [line 172](src_lib_property.js#line172)

---




#### init(scope)



Attach the property to a scope (a component instance).
Set the default value if provided.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`scope` |*`Object`* |The scope which needs to be bound with the property.|

























**Source:**

> [src/lib/property.js](src_lib_property.js), [line 205](src_lib_property.js#line205)

---





**Source:**

> [src/lib/property.js](src_lib_property.js), [line 14](src_lib_property.js#line14)