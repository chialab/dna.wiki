# API Reference





**Classes**

<a href="#customelementregistry">CustomElementRegistry</a>




**Constants**

<a href="#get">get</a>, <a href="#iscustomelement">isCustomElement</a>, <a href="#define">define</a>, <a href="#upgrade">upgrade</a>, <a href="#whendefined">whenDefined</a>, <a href="#dom">DOM</a>, <a href="#render">render</a>, <a href="#compile">compile</a>, <a href="#fragment">Fragment</a>, <a href="#h">h</a>, <a href="#html">html</a>, <a href="#template">template</a>, <a href="#css">css</a>, <a href="#listener">listener</a>, <a href="#delegateeventlistener">delegateEventListener</a>, <a href="#undelegateeventlistener">undelegateEventListener</a>, <a href="#dispatchevent">dispatchEvent</a>, <a href="#dispatchasyncevent">dispatchAsyncEvent</a>, <a href="#property">property</a>, <a href="#mixin">mixin</a>, <a href="#component">Component</a>




**Types**

<a href="#asyncevent">AsyncEvent</a>


<hr />

<strong id="customelementregistry"><code>class</code>  CustomElementRegistry</strong>
    




<p>

The CustomElementRegistry interface provides methods for registering custom elements and querying registered elements.

</p>





<strong>Methods</strong>

<strong id="get"><code>method</code>  get</strong>



<p>

Get the Custom Element definition for a tag.

</p>

<details>
<summary>
<code>(name: string): <a href="#customelement">CustomElement</a></code>
</summary><br />



<strong>Params</strong>

<table>
    <thead>
        <th align="left">Name</th>
        <th align="left">Type</th>
        <th align="center">Optional</th>
        <th align="left">Description</th>
    </thead>
    <tbody>
        <tr>
            <td>name</td>
            <td><code>string</code></td>
            <td align="center"></td>
            <td>The name of the tag.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code><a href="#customelement">CustomElement</a></code> The definition for the given tag.

<br />
</details>





<br />

<strong id="define"><code>method</code>  define</strong>



<p>

Define a new Custom Element.

</p>

<details>
<summary>
<code>(name: string, constructor: <a href="#customelement">CustomElement</a>, options?: {
    extends?: string;
}): void</code>
</summary><br />



<strong>Params</strong>

<table>
    <thead>
        <th align="left">Name</th>
        <th align="left">Type</th>
        <th align="center">Optional</th>
        <th align="left">Description</th>
    </thead>
    <tbody>
        <tr>
            <td>name</td>
            <td><code>string</code></td>
            <td align="center"></td>
            <td>The tag name for the element.</td></tr>
<tr>
            <td>constructor</td>
            <td><code><a href="#customelement">CustomElement</a></code></td>
            <td align="center"></td>
            <td>The Custom Element constructor.</td></tr>
<tr>
            <td>options</td>
            <td><code>{
    extends?: string;
}</code></td>
            <td align="center">✓</td>
            <td>A set of definition options, like `extends` for native tag extension.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code>void</code> 

<br />
</details>





<br />

<strong id="whendefined"><code>method</code>  whenDefined</strong>



<p>

It returns a Promise that resolves when the named element is defined.

</p>

<details>
<summary>
<code>(name: string): Promise&lt;void&gt;</code>
</summary><br />



<strong>Params</strong>

<table>
    <thead>
        <th align="left">Name</th>
        <th align="left">Type</th>
        <th align="center">Optional</th>
        <th align="left">Description</th>
    </thead>
    <tbody>
        <tr>
            <td>name</td>
            <td><code>string</code></td>
            <td align="center"></td>
            <td>The Custom Element name.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code>Promise&lt;void&gt;</code> A Promise that resolves when the named element is defined.

<br />
</details>





<br />

<strong id="upgrade"><code>method</code>  upgrade</strong>



<p>

It upgrades all custom elements in a subtree even before they are connected to the main document.

</p>

<details>
<summary>
<code>(root: HTMLElement): void|<a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;[]</code>
</summary><br />



<strong>Params</strong>

<table>
    <thead>
        <th align="left">Name</th>
        <th align="left">Type</th>
        <th align="center">Optional</th>
        <th align="left">Description</th>
    </thead>
    <tbody>
        <tr>
            <td>root</td>
            <td><code>HTMLElement</code></td>
            <td align="center"></td>
            <td>A Node instance with descendant elements that are to be upgraded.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code>void|<a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;[]</code> 

<br />
</details>














<hr />

<strong id="createinterpolationfunction"><code>constant</code>  createInterpolationFunction</strong>



<p>

Flag a function as InterpolationFunction.

</p>



<strong>Type:</strong>

<pre>(fn: Function): <a href="#interpolationfunction">InterpolationFunction</a></pre>




<hr />

<strong id="get"><code>constant</code>  get</strong>







<strong>Type:</strong>

<pre>(name: string): <a href="#customelement">CustomElement</a></pre>




<hr />

<strong id="iscustomelement"><code>constant</code>  isCustomElement</strong>



<p>

Check if a node is a DNA Custom Element instance.

</p>



<strong>Type:</strong>

<pre>(node: any): node is <a href="#customelement">CustomElement</a></pre>




<hr />

<strong id="checknativesupport"><code>constant</code>  checkNativeSupport</strong>



<p>

Check if the environment supports Custom Elements.

</p>



<strong>Type:</strong>

<pre>(): boolean</pre>




<hr />

<strong id="define"><code>constant</code>  define</strong>







<strong>Type:</strong>

<pre>(name: string, constructor: <a href="#customelement">CustomElement</a>, options?: {
    extends?: string|undefined;
}): void</pre>




<hr />

<strong id="upgrade"><code>constant</code>  upgrade</strong>







<strong>Type:</strong>

<pre>(root: HTMLElement): void|<a href="#customelement">CustomElement</a>[]</pre>




<hr />

<strong id="whendefined"><code>constant</code>  whenDefined</strong>







<strong>Type:</strong>

<pre>(name: string): Promise&lt;void&gt;</pre>




<hr />

<strong id="dom"><code>constant</code>  DOM</strong>



<p>

DOM is a singleton that components uses to access DOM methods.
By default, it uses browsers' DOM implementation, but it can be set to use a different one.
For example, in a Node context it is possibile to use DNA via the `jsdom` package and updating `this.Text` and `this.Element` references.
It also handle element life cycle for custom elements unless otherwise specified.

</p>



<strong>Type:</strong>

<pre>{
    window: Window & globalThis;
    document: Document;
    Document: {
        constructor(): Document;
        prototype: Document;
    };
    Node: {
        constructor(): Node;
        prototype: Node;
        ATTRIBUTE_NODE: number;
        CDATA_SECTION_NODE: number;
        COMMENT_NODE: number;
        DOCUMENT_FRAGMENT_NODE: number;
        DOCUMENT_NODE: number;
        DOCUMENT_POSITION_CONTAINED_BY: number;
        DOCUMENT_POSITION_CONTAINS: number;
        DOCUMENT_POSITION_DISCONNECTED: number;
        DOCUMENT_POSITION_FOLLOWING: number;
        DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC: number;
        DOCUMENT_POSITION_PRECEDING: number;
        DOCUMENT_TYPE_NODE: number;
        ELEMENT_NODE: number;
        ENTITY_NODE: number;
        ENTITY_REFERENCE_NODE: number;
        NOTATION_NODE: number;
        PROCESSING_INSTRUCTION_NODE: number;
        TEXT_NODE: number;
    };
    Text: {
        constructor(data?: string|undefined): Text;
        prototype: Text;
    };
    HTMLElement: {
        constructor(): HTMLElement;
        prototype: HTMLElement;
    };
    Event: {
        constructor(type: string, eventInitDict?: EventInit|undefined): Event;
        prototype: Event;
        AT_TARGET: number;
        BUBBLING_PHASE: number;
        CAPTURING_PHASE: number;
        NONE: number;
    };
    CustomEvent: {
        constructor(typeArg: string, eventInitDict?: CustomEventInit&lt;T&gt;|undefined): CustomEvent&lt;T&gt;;
        prototype: CustomEvent&lt;any&gt;;
    };
    isDocument(node: any): node is Document;
    isNode(node: any): node is Node;
    isText(node: any): node is Text;
    isElement(node: any): node is HTMLElement;
    isEvent(event: any): event is Event;
    createElement(tagName: string, options?: ElementCreationOptions|undefined): Element;
    createElementNS(namespaceURI: string, tagName: string): Element;
    createTextNode(data: string): Text;
    createEvent(typeArg: string, eventInitDict?: CustomEventInit&lt;any&gt;): CustomEvent&lt;any&gt;;
    appendChild&lt;T_1 extends Node&gt;(parent: Element, newChild: T_1): T_1;
    removeChild&lt;T_2 extends Node&gt;(parent: Element, oldChild: T_2): T_2;
    insertBefore&lt;T_3 extends Node&gt;(parent: Element, newChild: T_3, refChild: Node|null): T_3;
    replaceChild&lt;T_4 extends Node&gt;(parent: Element, newChild: Node, oldChild: T_4): T_4;
    getAttribute(element: Element, qualifiedName: string): string|null;
    hasAttribute(element: Element, qualifiedName: string): boolean;
    setAttribute(element: Element, qualifiedName: string, value: string): void;
    removeAttribute(element: Element, qualifiedName: string): void;
    matches(element: Element, selectorString: string): boolean;
    isConnected(target: Node|null): boolean;
    connect(node: Node): void;
    disconnect(node: Node): void;
    get(name: "HTMLElement"): {
        constructor(): HTMLElement;
        prototype: HTMLElement;
    };
}</pre>




<hr />

<strong id="render"><code>constant</code>  render</strong>



<p>

Render a set of Nodes into another, with some checks for Nodes in order to avoid
useless changes in the tree and to mantain or update the state of compatible Nodes.

</p>



<strong>Type:</strong>

<pre>(node: HTMLElement, input: <a href="#template">Template</a>, scope?: <a href="#scope">Scope</a>|undefined, context?: <a href="#rendercontext">RenderContext</a>|undefined): string|number|boolean|void|Element|Text|<a href="#interpolationfunction">InterpolationFunction</a>|<a href="#hyperfunction">HyperFunction</a>|<a href="#templateitems">TemplateItems</a>|<a href="#template">Template</a>[]|null|undefined</pre>




<hr />

<strong id="ce_symbol"><code>constant</code>  CE_SYMBOL</strong>



<p>

A symbol which identify a DNA custom element.

</p>



<strong>Type:</strong>

<pre>unique Symbol</pre>




<hr />

<strong id="isinterpolationfunction"><code>constant</code>  isInterpolationFunction</strong>



<p>

Check if the reference is an InterpolationFunction.

</p>



<strong>Type:</strong>

<pre>(target: any): target is <a href="#interpolationfunction">InterpolationFunction</a></pre>




<hr />

<strong id="compile"><code>constant</code>  compile</strong>



<p>

Create an InterpolationFunction.

</p>



<strong>Type:</strong>

<pre>(expression: string): <a href="#interpolationfunction">InterpolationFunction</a></pre>




<hr />

<strong id="ishyperfunction"><code>constant</code>  isHyperFunction</strong>



<p>

Check if the reference is a HyperFunction.

</p>



<strong>Type:</strong>

<pre>(target: any): target is <a href="#hyperfunction">HyperFunction</a></pre>




<hr />

<strong id="createhyperfunction"><code>constant</code>  createHyperFunction</strong>



<p>

Flag a function as HyperFunction.

</p>



<strong>Type:</strong>

<pre>(fn: Function): <a href="#hyperfunction">HyperFunction</a></pre>




<hr />

<strong id="createfilterabletemplateitems"><code>constant</code>  createFilterableTemplateItems</strong>



<p>

Create a new list of items with a filter.

</p>



<strong>Type:</strong>

<pre>(template: <a href="#templateitems">TemplateItems</a>, filter: <a href="#templatefilter">TemplateFilter</a>): <a href="#templateitems">TemplateItems</a></pre>




<hr />

<strong id="gettemplateitemsfilter"><code>constant</code>  getTemplateItemsFilter</strong>



<p>

Get the filter function for a template.

</p>



<strong>Type:</strong>

<pre>(template: <a href="#template">Template</a>): <a href="#templatefilter">TemplateFilter</a>|undefined</pre>




<hr />

<strong id="fragment"><code>constant</code>  Fragment</strong>







<strong>Type:</strong>

<pre>{
    constructor(): Element;
    prototype: Element;
}</pre>




<hr />

<strong id="h"><code>constant</code>  h</strong>



<p>

HyperFunction factory to use as JSX pragma.

</p>



<strong>Type:</strong>

<pre>(tag: string|{
    constructor(): Element;
    prototype: Element;
}, properties: <a href="#hyperproperties">HyperProperties</a>|null, children: <a href="#templateitems">TemplateItems</a>): <a href="#hyperfunction">HyperFunction</a></pre>




<hr />

<strong id="html"><code>constant</code>  html</strong>



<p>

Compile a template string into virtual DOM template.

</p>



<strong>Type:</strong>

<pre>(string: string|TemplateStringsArray, values: any[]): <a href="#template">Template</a></pre>




<hr />

<strong id="template"><code>constant</code>  template</strong>



<p>

Compile a template element into virtual DOM template.

</p>



<strong>Type:</strong>

<pre>(template: HTMLTemplateElement): <a href="#template">Template</a></pre>




<hr />

<strong id="css"><code>constant</code>  css</strong>



<p>

Scope a CSS string, adding a compnent-specific trailing selector to all rules.
It also converts `:host` selectors for cross browser compatibility.

</p>



<strong>Type:</strong>

<pre>(name: string, cssText: string): string</pre>




<hr />

<strong id="listener"><code>constant</code>  listener</strong>



<p>

Bind a method to an event listener.

</p>



<strong>Type:</strong>

<pre>(descriptor: <a href="#delegatedeventdescriptor">DelegatedEventDescriptor</a>): (targetOrClassElement: <a href="#classelement">ClassElement</a>|<a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;, methodKey: string, originalDescriptor: PropertyDescriptor): <a href="#classelement">ClassElement</a>|undefined</pre>




<hr />

<strong id="delegateeventlistener"><code>constant</code>  delegateEventListener</strong>



<p>

Delegate an Event listener.

</p>



<strong>Type:</strong>

<pre>(element: Element, eventName: string, selector: string|null, callback: <a href="#delegatedeventcallback">DelegatedEventCallback</a>, options?: AddEventListenerOptions|undefined): void</pre>

<strong>See also</strong>

* [MDN][https://developer.mozilla.org/en-US/docs/Web/API/EventTarget/addEventListener](https://developer.mozilla.org/en-US/docs/Web/API/EventTarget/addEventListener)


<hr />

<strong id="undelegateeventlistener"><code>constant</code>  undelegateEventListener</strong>



<p>

Remove an Event delegation.

</p>



<strong>Type:</strong>

<pre>(element: Element, eventName: string, selector: string|null, callback: <a href="#delegatedeventcallback">DelegatedEventCallback</a>): void</pre>




<hr />

<strong id="dispatchevent"><code>constant</code>  dispatchEvent</strong>



<p>

Dispatch a custom Event.

</p>



<strong>Type:</strong>

<pre>(element: Element, event: string|Event, detail?: CustomEventInit&lt;any&gt;|undefined, bubbles?: boolean, cancelable?: boolean, composed?: boolean): boolean</pre>




<hr />

<strong id="dispatchasyncevent"><code>constant</code>  dispatchAsyncEvent</strong>



<p>

Dispatch an async custom Event.

</p>



<strong>Type:</strong>

<pre>(element: Element, event: string|Event, detail?: CustomEventInit&lt;any&gt;|undefined, bubbles?: boolean, cancelable?: boolean, composed?: boolean): Promise&lt;any[]&gt;</pre>




<hr />

<strong id="property"><code>constant</code>  property</strong>



<p>

A decorator for class fields definition.

</p>



<strong>Type:</strong>

<pre>(descriptor?: <a href="#classfielddescriptor">ClassFieldDescriptor</a>): (targetOrClassElement: <a href="#classelement">ClassElement</a>|<a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;, propertyKey: string, originalDescriptor: PropertyDescriptor): <a href="#classelement">ClassElement</a>|undefined</pre>




<hr />

<strong id="mixin"><code>constant</code>  mixin</strong>



<p>

Create a base Component class which extends a native constructor.

</p>



<strong>Type:</strong>

<pre>&lt;T extends HTMLElement&gt;(constructor: {
    constructor(): T;
    prototype: T;
}): {
    constructor(): <a href="#customelement">CustomElement</a>&lt;T&gt;;
    prototype: <a href="#customelement">CustomElement</a>&lt;T&gt;;
}</pre>




<hr />

<strong id="component"><code>constant</code>  Component</strong>



<p>

The DNA base Component constructor, a Custom Element constructor with
declarative properties and event delegations, custom template and
a complete life cycle implementation.
All DNA components **must** extends this class.

</p>



<strong>Type:</strong>

<pre>{
    constructor(): <a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;;
    prototype: <a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;;
}</pre>




<hr />

<strong id="customelement"><code>type</code>  CustomElement</strong>

<p>

The basic Custom Element interface.
It's a Custom Element, but with some extra useful method.

</p>



<pre>T & {
    [CE_SYMBOL]: true;
    is: string|undefined;
    extends: string|undefined;
    properties?: {
        [key: string]: <a href="#classfielddescriptor">ClassFieldDescriptor</a>;
    };
    listeners?: {
        [key: string]: <a href="#delegatedeventcallback">DelegatedEventCallback</a>;
    };
    template?: HTMLTemplateElement;
    adoptedStyleSheets?: CSSStyleSheet[];
    constructor(node?: T, properties?: {
        [key: string]: any;
    }): <a href="#customelement">CustomElement</a>&lt;T&gt;;
    constructor(properties?: {
        [key: string]: any;
    }): <a href="#customelement">CustomElement</a>&lt;T&gt;;
    connectedCallback(): void;
    disconnectedCallback(): void;
    attributeChangedCallback(attributeName: string, oldValue: null|string, newValue: null|string): void;
    propertyChangedCallback(propertyName: string, oldValue: any, newValue: any): void;
    render(): <a href="#template">Template</a>;
    forceUpdate(): void;
    observe(propertyName: string, callback: <a href="#classfieldobserver">ClassFieldObserver</a>): void;
    unobserve(propertyName: string, callback: <a href="#classfieldobserver">ClassFieldObserver</a>): void;
    dispatchEvent(event: Event): boolean;
    dispatchEvent(event: string, detail?: CustomEventInit, bubbles?: boolean, cancelable?: boolean, composed?: boolean): boolean;
    delegateEventListener(event: string, selector: string|null, callback: <a href="#delegatedeventcallback">DelegatedEventCallback</a>): void;
    undelegateEventListener(event?: string, selector?: string|null, callback?: <a href="#delegatedeventcallback">DelegatedEventCallback</a>): void;
}</pre>

<strong>See also</strong>

* [W3C specification][https://w3c.github.io/webcomponents/spec/custom/](https://w3c.github.io/webcomponents/spec/custom/).


<hr />

<strong id="classfielddescriptor"><code>type</code>  ClassFieldDescriptor</strong>

<p>

A list of properties for an class field description.

</p>



<pre>PropertyDescriptor & {
    name?: PropertyKey;
    attribute?: string;
    defaultValue?: any;
    types?: Function|Function[];
    observe?: <a href="#classfieldobserver">ClassFieldObserver</a>;
    observers?: <a href="#classfieldobserver">ClassFieldObserver</a>[];
    validate?: (value: any): boolean;
    getter?: (this: Element, value?: any): any;
    setter?: (this: Element, newValue?: any): any;
    symbol?: Symbol;
}</pre>




<hr />

<strong id="classfieldobserver"><code>type</code>  ClassFieldObserver</strong>

<p>

The observer signature for class fields.

</p>



<pre>(oldValue: any, newValue: any): any</pre>




<hr />

<strong id="delegatedeventcallback"><code>type</code>  DelegatedEventCallback</strong>

<p>

Describe the signature of a delegated event callback.

</p>



<pre>(event: Event, target?: Node): any</pre>




<hr />

<strong id="template"><code>type</code>  Template</strong>

<p>

A generic template. Can be a single atomic item or a list of items.

</p>



<pre><a href="#templateitem">TemplateItem</a>|<a href="#templateitems">TemplateItems</a></pre>




<hr />

<strong id="templateitem"><code>type</code>  TemplateItem</strong>

<p>

The atomic template item.
It can be a node, a Hyper or Interpolate function or a primitive value.

</p>



<pre>Element|Text|<a href="#hyperfunction">HyperFunction</a>|<a href="#interpolationfunction">InterpolationFunction</a>|string|number|boolean|undefined|null</pre>




<hr />

<strong id="hyperfunction"><code>type</code>  HyperFunction</strong>

<p>

A HyperFunction (built by the `h` method with a tag name, a list of properties and children)
returns a Template result for a given previous node at the current position in a render context.

</p>



<pre>(this: <a href="#scope">Scope</a>, previousElement?: Element): <a href="#template">Template</a>|<a href="#templateitems">TemplateItems</a></pre>




<hr />

<strong id="scope"><code>type</code>  Scope</strong>

<p>

A scope interface.

</p>



<pre>HTMLElement & <a href="#scopevalues">ScopeValues</a></pre>




<hr />

<strong id="scopevalues"><code>type</code>  ScopeValues</strong>





<pre>{
    [key: string]: any;
}</pre>




<hr />

<strong id="templateitems"><code>type</code>  TemplateItems</strong>

<p>

A list of template items.

</p>



<pre><a href="#templateitem">TemplateItem</a>[]</pre>




<hr />

<strong id="interpolationfunction"><code>type</code>  InterpolationFunction</strong>

<p>

A function that interpolates content in a string using a render Scope.

</p>



<pre>(this: Object): string</pre>




<hr />

<strong id="rendercontext"><code>type</code>  RenderContext</strong>

<p>

This represent the state of a render context.

</p>



<pre>{
    running?: true;
    iterating: {
        node: Node;
    };
    result: <a href="#template">Template</a>[];
    filter?: <a href="#templatefilter">TemplateFilter</a>;
}</pre>




<hr />

<strong id="templatefilter"><code>type</code>  TemplateFilter</strong>

<p>

A filter function signature for template items.

</p>



<pre>(item: <a href="#templateitem">TemplateItem</a>): boolean</pre>




<hr />

<strong id="hyperproperties"><code>type</code>  HyperProperties</strong>





<pre>{
    is?: string;
    slot?: string;
    key?: any;
    namespaceURI?: string;
    [key: string]: any;
}</pre>




<hr />

<strong id="asyncevent"><code>type</code>  AsyncEvent</strong>





<pre>Event & {
    respondWith(callback: (): Promise&lt;any&gt;): void;
}</pre>




<hr />

<strong id="delegatedeventdescriptor"><code>type</code>  DelegatedEventDescriptor</strong>

<p>

A descriptor for an event delegation.

</p>



<pre>{
    event: string;
    selector: string|null;
    callback?: <a href="#delegatedeventcallback">DelegatedEventCallback</a>;
}</pre>




<hr />

<strong id="classelement"><code>type</code>  ClassElement</strong>

<p>

Decorator class element descriptor.

</p>



<pre></pre>


