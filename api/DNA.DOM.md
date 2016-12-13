## [DNA](DNA).DOM
A set of DOM helpers for callbacks trigger when Custom Elements
are not supported by the browser.
    
















### Methods



#### *(static)* getComponentNode(elem) *&rarr; {HTMLElement}*



Retrieve a HTMLElement instance from a component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`elem` |*`Object`* |The component instance.|








**Returns**:


**Type**: *`HTMLElement`*
The node for the component instance.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 5](src_lib_dom.js#line5)

---




#### *(static)* getNodeComponent(elem) *&rarr; {Object}*



Retrieve a component instance from a HTMLElement instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`elem` |*`HTMLElement`* |The node instance.|








**Returns**:


**Type**: *`Object`*
The component for the node instance.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 16](src_lib_dom.js#line16)

---




#### *(static)* connect(element) *&rarr; {Boolean}*



An helper for dynamically trigger the `connectedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`* |The attached node.|








**Returns**:


**Type**: *`Boolean`*
The callback has been triggered.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 51](src_lib_dom.js#line51)

---




#### *(static)* disconnect(element) *&rarr; {Boolean}*



An helper for dynamically trigger the `disconnectedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`* |The detached node.|








**Returns**:


**Type**: *`Boolean`*
The callback has been triggered.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 67](src_lib_dom.js#line67)

---




#### *(static)* update(element) *&rarr; {Boolean}*



An helper for dynamically trigger the `attributeChangedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`* |The updated element.|








**Returns**:


**Type**: *`Boolean`*
The callback has been triggered.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 83](src_lib_dom.js#line83)

---




#### *(static)* createElement(Ctr) *&rarr; {HTMLElement}*



Create a component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`Ctr` |*`function`*, *`String`* |The component constructor or tag name.|








**Returns**:


**Type**: *`HTMLElement`*
The component instance.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 102](src_lib_dom.js#line102)

---




#### *(static)* appendChild(parent, element) *&rarr; {Boolean}*



Dynamically append a node and call the `connectedCallback`.
- disconnect the node if already in the tree
- connect the node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`* |The parent element.|
|`element` |*`HTMLElement`* |The element to append.|








**Returns**:


**Type**: *`Boolean`*
The node has been appended.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 119](src_lib_dom.js#line119)

---




#### *(static)* removeChild(parent, element) *&rarr; {Boolean}*



Dynamically remove a node and call the `disconnectedCallback`.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`* |The parent element.|
|`element` |*`HTMLElement`* |The element to remove.|








**Returns**:


**Type**: *`Boolean`*
The node has been removed.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 143](src_lib_dom.js#line143)

---




#### *(static)* insertBefore(parent, element, refNode) *&rarr; {Boolean}*



Dynamically insert a node before another and call all the reactions.
- disconnect the node if already in the tree
- connect the node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`* |The parent element.|
|`element` |*`HTMLElement`* |The element to insert.|
|`refNode` |*`HTMLElement`* |The node for positioning.|








**Returns**:


**Type**: *`Boolean`*
The node has been appended.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 159](src_lib_dom.js#line159)

---




#### *(static)* replaceChild(parent, element, refNode) *&rarr; {Boolean}*



Dynamically replace a node with another and call all the reactions.
- disconnect the node if already in the tree
- disconnect the replaced node
- connect the first node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`* |The parent element.|
|`element` |*`HTMLElement`* |The element to insert.|
|`refNode` |*`HTMLElement`* |The node to replace.|








**Returns**:


**Type**: *`Boolean`*
The node has been appended.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 184](src_lib_dom.js#line184)

---




#### *(static)* setAttribute(element, name, value) *&rarr; {Boolean}*



Dynamically update a node attribute and call all the reactions.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`* |The element to update.|
|`name` |*`String`* |The attribute name.|
|`value` |*`String`* |The attribute value.|








**Returns**:


**Type**: *`Boolean`*
The node has been updated.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 208](src_lib_dom.js#line208)

---




#### *(static)* removeAttribute(element, name) *&rarr; {Boolean}*



Dynamically remove a node attribute and call all the reactions.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`* |The element to update.|
|`name` |*`String`* |The attribute name.|








**Returns**:


**Type**: *`Boolean`*
The node has been updated.

















**Source:**

> [src/lib/dom.js](src_lib_dom.js), [line 225](src_lib_dom.js#line225)

---





**Source:**

> [src/core.js](src_core.js), [line 8](src_core.js#line8)