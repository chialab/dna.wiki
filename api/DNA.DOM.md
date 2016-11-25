## [DNA](DNA.md).DOM

A set of DOM helpers for callbacks trigger when Custom Elements
are not supported by the browser.
    













**Source:**

> [src/core.js](src_core.js.md), [line 8](src_core.js.md#line8)




  
  


### Methods



#### *(static) *appendChild(parent, node)* &rarr; {Boolean}*



Dynamically append a node and call the `connectedCallback`.
- disconnect the node if already in the tree
- connect the node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*HTMLElement* |The parent element.|
|`node` |*HTMLElement* |The node to append.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 143](src_lib_dom.js.md#line143)










**Returns**:


**Type**: *Boolean*
The node has been appended.

---




#### *(static) *bind(node, Ctr)* &rarr; {Boolean}*



Attach a component prototype to an already instantiated HTMLElement.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The node to update.|
|`Ctr` |*function* |The component class to use (leave empty for auto detect).|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 102](src_lib_dom.js.md#line102)










**Returns**:


**Type**: *Boolean*
The prototype has been attached.

---




#### *(static) *connect(node)* &rarr; {Boolean}*



An helper for dynamically trigger the `connectedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The attached node.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 57](src_lib_dom.js.md#line57)










**Returns**:


**Type**: *Boolean*
The callback has been triggered.

---




#### *(static) *createElement(is)* &rarr; {HTMLElement}*



Create a component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`is` |*String* |The component tag name.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 128](src_lib_dom.js.md#line128)










**Returns**:


**Type**: *HTMLElement*
The component instance.

---




#### *(static) *disconnect(node)* &rarr; {Boolean}*



An helper for dynamically trigger the `disconnectedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The detached node.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 72](src_lib_dom.js.md#line72)










**Returns**:


**Type**: *Boolean*
The callback has been triggered.

---




#### *(static) *getComponent(node, full)* &rarr; {function}*



Retrieve a component constructor from an Element or from a tag name.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement*, *String* |The element or the tag name.|
|`full` |*Boolean* |Retrieve full component information.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 28](src_lib_dom.js.md#line28)










**Returns**:


**Type**: *function*
The component constructor for the given param.

---




#### *(static) *insertBefore(parent, node, refNode)* &rarr; {Boolean}*



Dynamically insert a node before another and call all the reactions.
- disconnect the node if already in the tree
- connect the node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*HTMLElement* |The parent element.|
|`node` |*HTMLElement* |The node to insert.|
|`refNode` |*HTMLElement* |The node for positioning.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 179](src_lib_dom.js.md#line179)










**Returns**:


**Type**: *Boolean*
The node has been appended.

---




#### *(static) *isComponent(node)* &rarr; {Boolean}*



Check if a node is an instance of a component.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The element to check.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 44](src_lib_dom.js.md#line44)










**Returns**:


**Type**: *Boolean*


---




#### *(static) *removeAttribute(node, name)* &rarr; {Boolean}*



Dynamically remove a node attribute and call all the reactions.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The node to update.|
|`name` |*String* |The attribute name.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 242](src_lib_dom.js.md#line242)










**Returns**:


**Type**: *Boolean*
The node has been updated.

---




#### *(static) *removeChild(parent, node)* &rarr; {Boolean}*



Dynamically remove a node and call the `disconnectedCallback`.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*HTMLElement* |The parent element.|
|`node` |*HTMLElement* |The node to remove.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 165](src_lib_dom.js.md#line165)










**Returns**:


**Type**: *Boolean*
The node has been removed.

---




#### *(static) *replaceChild(parent, node, refNode)* &rarr; {Boolean}*



Dynamically replace a node with another and call all the reactions.
- disconnect the node if already in the tree
- disconnect the replaced node
- connect the first node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*HTMLElement* |The parent element.|
|`node` |*HTMLElement* |The node to insert.|
|`refNode` |*HTMLElement* |The node to replace.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 201](src_lib_dom.js.md#line201)










**Returns**:


**Type**: *Boolean*
The node has been appended.

---




#### *(static) *setAttribute(node, name, value)* &rarr; {Boolean}*



Dynamically update a node attribute and call all the reactions.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The node to update.|
|`name` |*String* |The attribute name.|
|`value` |*String* |The attribute value.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 223](src_lib_dom.js.md#line223)










**Returns**:


**Type**: *Boolean*
The node has been updated.

---




#### *(static) *update(node)* &rarr; {Boolean}*



An helper for dynamically trigger the `attributeChangedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*HTMLElement* |The updated node.|
















**Source:**

> [src/lib/dom.js](src_lib_dom.js.md), [line 87](src_lib_dom.js.md#line87)










**Returns**:


**Type**: *Boolean*
The callback has been triggered.

---