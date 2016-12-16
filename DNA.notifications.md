## [DNA](DNA).notifications
Notifications handler for DNA components.
    















### Properties


#### *(static)* created : *Array*


A list of callbacks for component creation.


**Type:** *`Array`*



















**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 14](src_lib_notifications.js#line14)



#### *(static)* connected : *Array*


A list of callbacks for component connection.


**Type:** *`Array`*



















**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 20](src_lib_notifications.js#line20)



#### *(static)* disconnected : *Array*


A list of callbacks for component disconnection.


**Type:** *`Array`*



















**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 26](src_lib_notifications.js#line26)



#### *(static)* updated : *Array*


A list of callbacks for component update.


**Type:** *`Array`*



















**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 32](src_lib_notifications.js#line32)


### Methods



#### *(static)* on(notification, callback)



Attach a callback for a notifications.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`notification` |*`String`* |The notification name.|
|`callback` |*`function`* |The callback to trigger.|

























**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 33](src_lib_notifications.js#line33)

---




#### *(static)* off(notification, callback)



Remove a callback for a notifications.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`notification` |*`String`* |The notification name.|
|`callback` |*`function`* |The callback to remove.|

























**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 46](src_lib_notifications.js#line46)

---




#### *(static)* trigger(notification, elem)



Trigger a list of callbacks.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`notification` |*`String`* |The notification name to trigger.|
|`elem` |*`Object`* |The component scope.|
|`...args` |*`any`* |All the arguments to pass to the callback.|

























**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 62](src_lib_notifications.js#line62)

---





**Source:**

> [src/lib/notifications.js](src_lib_notifications.js), [line 3](src_lib_notifications.js#line3)