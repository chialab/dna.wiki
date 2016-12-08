## [DNA](DNA.md).notifications
Notifications handler for DNA components.
    















**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 3](dna-core_src_lib_notifications.js.md#line3)



### Properties


##### *(static)* created : *Array*


A list of callbacks for component creation.


**Type:** *`Array`*


















**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 14](dna-core_src_lib_notifications.js.md#line14)






##### *(static)* connected : *Array*


A list of callbacks for component connection.


**Type:** *`Array`*


















**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 20](dna-core_src_lib_notifications.js.md#line20)






##### *(static)* disconnected : *Array*


A list of callbacks for component disconnection.


**Type:** *`Array`*


















**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 26](dna-core_src_lib_notifications.js.md#line26)






##### *(static)* updated : *Array*


A list of callbacks for component update.


**Type:** *`Array`*


















**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 32](dna-core_src_lib_notifications.js.md#line32)





### Methods



#### *(static)* on(notification, callback)



Attach a callback for a notifications.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`notification` |*`String`*
 |The notification name.|
|`callback` |*`function`*
 |The callback to trigger.|

























**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 33](dna-core_src_lib_notifications.js.md#line33)


---





#### *(static)* off(notification, callback)



Remove a callback for a notifications.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`notification` |*`String`*
 |The notification name.|
|`callback` |*`function`*
 |The callback to remove.|

























**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 46](dna-core_src_lib_notifications.js.md#line46)


---





#### *(static)* trigger(notification, elem)



Trigger a list of callbacks.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`notification` |*`String`*
 |The notification name to trigger.|
|`elem` |*`Object`*
 |The component scope.|
|`...args` |*`*`*
 |All the arguments to pass to the callback.|

























**Source:**

> [dna-core/src/lib/notifications.js](dna-core_src_lib_notifications.js.md), [line 62](dna-core_src_lib_notifications.js.md#line62)


---