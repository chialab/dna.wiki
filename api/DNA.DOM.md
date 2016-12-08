## [DNA](DNA.md).DOM
A set of DOM helpers for callbacks trigger when Custom Elements
are not supported by the browser.
    















**Source:**

> [dna-core/src/core.js](dna-core_src_core.js.md), [line 8](dna-core_src_core.js.md#line8)




### Methods



#### *(static)* getComponentNode(elem) *&rarr; {HTMLElement}*



Retrieve a HTMLElement instance from a component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`elem` |*`Object`*
 |The component instance.|








**Returns**:


**Type**: *`HTMLElement`*

The node for the component instance.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 5](dna-core_src_lib_dom.js.md#line5)


---





#### *(static)* getNodeComponent(elem) *&rarr; {Object}*



Retrieve a component instance from a HTMLElement instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`elem` |*`HTMLElement`*
 |The node instance.|








**Returns**:


**Type**: *`Object`*

The component for the node instance.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 16](dna-core_src_lib_dom.js.md#line16)


---





#### *(static)* connect(element) *&rarr; {Boolean}*



An helper for dynamically trigger the `connectedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`*
 |The attached node.|








**Returns**:


**Type**: *`Boolean`*

The callback has been triggered.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 51](dna-core_src_lib_dom.js.md#line51)


---





#### *(static)* disconnect(element) *&rarr; {Boolean}*



An helper for dynamically trigger the `disconnectedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`*
 |The detached node.|








**Returns**:


**Type**: *`Boolean`*

The callback has been triggered.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 67](dna-core_src_lib_dom.js.md#line67)


---





#### *(static)* update(element) *&rarr; {Boolean}*



An helper for dynamically trigger the `attributeChangedCallback` reaction on components.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`*
 |The updated element.|








**Returns**:


**Type**: *`Boolean`*

The callback has been triggered.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 83](dna-core_src_lib_dom.js.md#line83)


---





#### *(static)* createElement(Ctr) *&rarr; {HTMLElement}*



Create a component instance.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`Ctr` |*`function`*, *`String`*
 |The component constructor or tag name.|








**Returns**:


**Type**: *`HTMLElement`*

The component instance.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 102](dna-core_src_lib_dom.js.md#line102)


---





#### *(static)* appendChild(parent, element) *&rarr; {Boolean}*



Dynamically append a node and call the `connectedCallback`.
- disconnect the node if already in the tree
- connect the node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`*
 |The parent element.|
|`element` |*`HTMLElement`*
 |The element to append.|








**Returns**:


**Type**: *`Boolean`*

The node has been appended.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 119](dna-core_src_lib_dom.js.md#line119)


---





#### *(static)* removeChild(parent, element) *&rarr; {Boolean}*



Dynamically remove a node and call the `disconnectedCallback`.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`*
 |The parent element.|
|`element` |*`HTMLElement`*
 |The element to remove.|








**Returns**:


**Type**: *`Boolean`*

The node has been removed.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 143](dna-core_src_lib_dom.js.md#line143)


---





#### *(static)* insertBefore(parent, element, refNode) *&rarr; {Boolean}*



Dynamically insert a node before another and call all the reactions.
- disconnect the node if already in the tree
- connect the node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`*
 |The parent element.|
|`element` |*`HTMLElement`*
 |The element to insert.|
|`refNode` |*`HTMLElement`*
 |The node for positioning.|








**Returns**:


**Type**: *`Boolean`*

The node has been appended.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 159](dna-core_src_lib_dom.js.md#line159)


---





#### *(static)* replaceChild(parent, element, refNode) *&rarr; {Boolean}*



Dynamically replace a node with another and call all the reactions.
- disconnect the node if already in the tree
- disconnect the replaced node
- connect the first node after the insertion





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`parent` |*`HTMLElement`*
 |The parent element.|
|`element` |*`HTMLElement`*
 |The element to insert.|
|`refNode` |*`HTMLElement`*
 |The node to replace.|








**Returns**:


**Type**: *`Boolean`*

The node has been appended.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 184](dna-core_src_lib_dom.js.md#line184)


---





#### *(static)* setAttribute(element, name, value) *&rarr; {Boolean}*



Dynamically update a node attribute and call all the reactions.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`*
 |The element to update.|
|`name` |*`String`*
 |The attribute name.|
|`value` |*`String`*
 |The attribute value.|








**Returns**:


**Type**: *`Boolean`*

The node has been updated.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 208](dna-core_src_lib_dom.js.md#line208)


---





#### *(static)* removeAttribute(element, name) *&rarr; {Boolean}*



Dynamically remove a node attribute and call all the reactions.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`element` |*`HTMLElement`*
 |The element to update.|
|`name` |*`String`*
 |The attribute name.|








**Returns**:


**Type**: *`Boolean`*

The node has been updated.

















**Source:**

> [dna-core/src/lib/dom.js](dna-core_src_lib_dom.js.md), [line 225](dna-core_src_lib_dom.js.md#line225)


---





#### *(static)* bind(node, Ctr) *&rarr; {Boolean}*



Attach a component prototype to an already instantiated HTMLElement.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`node` |*`HTMLElement`*
 |The node to update.|
|`Ctr` |*`function`*
 |The component class to use (leave empty for auto detect).|








**Returns**:


**Type**: *`Boolean`*

The prototype has been attached.

















**Source:**

> [dna-custom-elements-v0/src/lib/bind.js](dna-custom-elements-v0_src_lib_bind.js.md), [line 4](dna-custom-elements-v0_src_lib_bind.js.md#line4)


---