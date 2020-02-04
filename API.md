# API Reference







**Methods**

<a href="#upgrade">upgrade</a>, <a href="#iscustomelement">isCustomElement</a>, <a href="#get">get</a>, <a href="#define">define</a>, <a href="#whendefined">whenDefined</a>, <a href="#render">render</a>, <a href="#h">h</a>, <a href="#html">html</a>, <a href="#css">css</a>, <a href="#compile">compile</a>, <a href="#property">property</a>, <a href="#mixin">mixin</a>


**Constants**

<a href="#dom">DOM</a>, <a href="#fragment">Fragment</a>, <a href="#component">Component</a>






<hr />

<strong id="upgrade"><code>method</code>  upgrade</strong>



<p>

It upgrades all custom elements in a subtree even before they are connected to the main document.

</p>

<details>
<summary>
<code>(root: HTMLElement): <a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;[]</code>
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

<strong>Returns</strong>: <code><a href="#customelement">CustomElement</a>&lt;HTMLElement&gt;[]</code> 

<br />
</details>






<hr />

<strong id="iscustomelement"><code>method</code>  isCustomElement</strong>



<p>

Check if a node is a DNA Custom Element instance.

</p>

<details>
<summary>
<code>(node: any): node is <a href="#customelement">CustomElement</a></code>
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
            <td>node</td>
            <td><code>any</code></td>
            <td align="center"></td>
            <td>The node to check.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code>node is <a href="#customelement">CustomElement</a></code> The node is a Custom Element instance.

<br />
</details>






<hr />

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






<hr />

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






<hr />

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






<hr />

<strong id="render"><code>method</code>  render</strong>



<p>

Render a set of Nodes into another, with some checks for Nodes in order to avoid
useless changes in the tree and to mantain or update the state of compatible Nodes.

</p>

<details>
<summary>
<code>(node: Element, input: <a href="#template">Template</a>, context?: <a href="#rendercontext">RenderContext</a>): <a href="#template">Template</a>|<a href="#template">Template</a>[]|void</code>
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
            <td>node</td>
            <td><code>Element</code></td>
            <td align="center"></td>
            <td>The root Node for the render.</td></tr>
<tr>
            <td>input</td>
            <td><code><a href="#template">Template</a></code></td>
            <td align="center"></td>
            <td>The child (or the children) to render in Virtual DOM format or already generated.</td></tr>
<tr>
            <td>context</td>
            <td><code><a href="#rendercontext">RenderContext</a></code></td>
            <td align="center">✓</td>
            <td></td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code><a href="#template">Template</a>|<a href="#template">Template</a>[]|void</code> The resulting child Nodes.

<br />
</details>






<hr />

<strong id="h"><code>method</code>  h</strong>



<p>

HyperFunction factory to use as JSX pragma.

</p>

<details>
<summary>
<code>(tag: string|Element, properties: <a href="#hyperproperties">HyperProperties</a>|null, children: <a href="#templateitems">TemplateItems</a>): <a href="#hyperfunction">HyperFunction</a></code>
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
            <td>tag</td>
            <td><code>string|Element</code></td>
            <td align="center"></td>
            <td></td></tr>
<tr>
            <td>properties</td>
            <td><code><a href="#hyperproperties">HyperProperties</a>|null</code></td>
            <td align="center"></td>
            <td>The set of properties of the Node</td></tr>
<tr>
            <td>children</td>
            <td><code><a href="#templateitems">TemplateItems</a></code></td>
            <td align="center"></td>
            <td>The children of the Node</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code><a href="#hyperfunction">HyperFunction</a></code> 

<br />
</details>






<hr />

<strong id="html"><code>method</code>  html</strong>



<p>

Compile a template element or a template string into virtual DOM template.

</p>

<details>
<summary>
<code>(template: string|HTMLTemplateElement): <a href="#template">Template</a></code>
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
            <td>template</td>
            <td><code>string|HTMLTemplateElement</code></td>
            <td align="center"></td>
            <td>The template to parse.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code><a href="#template">Template</a></code> The virtual DOM template function.

<br />
</details>






<hr />

<strong id="css"><code>method</code>  css</strong>



<p>

Scope a CSS string, adding a compnent-specific trailing selector to all rules.
It also converts `:host` selectors for cross browser compatibility.

</p>

<details>
<summary>
<code>(name: string, cssText: string): string</code>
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
            <td>The component definition name.</td></tr>
<tr>
            <td>cssText</td>
            <td><code>string</code></td>
            <td align="center"></td>
            <td>The CSS string.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code>string</code> A scoped CSS string.

<br />
</details>






<hr />

<strong id="compile"><code>method</code>  compile</strong>



<p>

Create an InterpolationFunction.

</p>

<details>
<summary>
<code>(expression: string): <a href="#interpolationfunction">InterpolationFunction</a></code>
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
            <td>expression</td>
            <td><code>string</code></td>
            <td align="center"></td>
            <td>The expression to compile.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code><a href="#interpolationfunction">InterpolationFunction</a></code> A simple string if the expression does not need interpolation, or an InterpolationFunction for content generation.

<br />
</details>






<hr />

<strong id="property"><code>method</code>  property</strong>



<p>

A decorator for class fields definition.

</p>

<details>
<summary>
<code>(descriptor?: <a href="#classfielddescriptor">ClassFieldDescriptor</a>): (targetOrClassElement: Object|<a href="#classelement">ClassElement</a>, propertyKey: string|number|Symbol, originalDescriptor: PropertyDescriptor): <a href="#classelement">ClassElement</a>|undefined</code>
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
            <td>descriptor</td>
            <td><code><a href="#classfielddescriptor">ClassFieldDescriptor</a></code></td>
            <td align="center">✓</td>
            <td>The class field description.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code>(targetOrClassElement: Object|<a href="#classelement">ClassElement</a>, propertyKey: string|number|Symbol, originalDescriptor: PropertyDescriptor): <a href="#classelement">ClassElement</a>|undefined</code> The decorator initializer.

<br />
</details>






<hr />

<strong id="mixin"><code>method</code>  mixin</strong>



<p>

Create a base Component class which extends a native constructor.

</p>

<details>
<summary>
<code>&lt;T extends HTMLElement&gt;(constructor: {
    constructor(): T;
    prototype: T;
}): {
    constructor(): <a href="#customelement">CustomElement</a>&lt;T&gt;;
    prototype: <a href="#customelement">CustomElement</a>&lt;T&gt;;
}</code>
</summary><br />

<strong>Type params</strong>

<table>
    <thead>
        <th align="left">Name</th>
        <th align="left">Type</th>
    </thead>
    <tbody>
        <tr>
            <td>T</td>
            <td><code>extends HTMLElement</code></td>
        </tr>
    </tbody>
</table>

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
            <td>constructor</td>
            <td><code>{
    constructor(): T;
    prototype: T;
}</code></td>
            <td align="center"></td>
            <td>The base HTMLElement constructor to extend.</td>
        </tr>
    </tbody>
</table>

<strong>Returns</strong>: <code>{     constructor(): <a href="#customelement">CustomElement</a>&lt;T&gt;;     prototype: <a href="#customelement">CustomElement</a>&lt;T&gt;; }</code> The extend class.

<br />
</details>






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
    isDocument(node: any): node is Document;
    isNode(node: any): node is Node;
    isText(node: any): node is Text;
    isElement(node: any): node is Element;
    isEvent(event: any): event is Event;
    parse(source: string): NodeList;
    createElement(tagName: string, options?: ElementCreationOptions|undefined): Element;
    createElementNS(namespaceURI: string, tagName: string): Element;
    createTextNode(data: string): Text;
    createEvent(typeArg: string, eventInitDict?: CustomEventInit&lt;any&gt;): CustomEvent&lt;any&gt;;
    appendChild&lt;T extends Node&gt;(parent: Element, newChild: T): T;
    removeChild&lt;T_1 extends Node&gt;(parent: Element, oldChild: T_1): T_1;
    insertBefore&lt;T_2 extends Node&gt;(parent: Element, newChild: T_2, refChild: Node|null): T_2;
    replaceChild&lt;T_3 extends Node&gt;(parent: Element, newChild: Node, oldChild: T_3): T_3;
    getAttribute(element: Element, qualifiedName: string): string|null;
    hasAttribute(element: Element, qualifiedName: string): boolean;
    setAttribute(element: Element, qualifiedName: string, value: string): void;
    removeAttribute(element: Element, qualifiedName: string): void;
    getChildNodes(node: Node): readonly Node[];
    matches(element: Element, selectorString: string): boolean;
    isConnected(target: Node|null): boolean;
    connect(node: Node): void;
    disconnect(node: Node): void;
    get(name: string): {
        constructor(): HTMLElement;
        prototype: HTMLElement;
    };
    define&lt;T_4 extends {
        constructor(): HTMLElement;
        prototype: HTMLElement;
    }&gt;(name: string, constructor: T_4): T_4;
    delegateEventListener(element: Node, eventName: string, selector: string|null, callback: <a href="#delegatedeventcallback">DelegatedEventCallback</a>, options?: AddEventListenerOptions|undefined): void;
    undelegateEventListener(element: Node, eventName: string, selector: string|null, callback: <a href="#delegatedeventcallback">DelegatedEventCallback</a>): void;
    undelegateAllEventListeners(element: Node): void;
    dispatchEvent(element: Node, event: string|Event, detail?: CustomEventInit&lt;any&gt;|undefined, bubbles?: boolean, cancelable?: boolean, composed?: boolean|undefined): boolean;
}</pre>




<hr />

<strong id="ce_symbol"><code>constant</code>  CE_SYMBOL</strong>



<p>

A symbol which identify a DNA custom element.

</p>



<strong>Type:</strong>

<pre>unique Symbol</pre>




<hr />

<strong id="fragment"><code>constant</code>  Fragment</strong>







<strong>Type:</strong>

<pre>{
    constructor(): Element;
    prototype: Element;
}</pre>




<hr />

<strong id="component"><code>constant</code>  Component</strong>



<p>

The DNA base Component constructor, a Custom Element constructor with
declarative properties and event delegations, custom template and
a complete life cycle implementation.
All DNA components **must** extends this class.

</p>

<strong>Examples</strong>

```ts
import { Component, property, define, render } from '@chialab/dna';

class HelloWorld extends Component {
  // define an observable property
  @property()
  name: string;

  // define a list of delegated events
  get events {
    return {
      'input [name="name"]': (event, target) => {
        this.name = target.value;
      },
    };
  };

  // define the template
  render() {
     return html`&lt;div>${this.name}&lt;/div>`;
  }
}

// link the Component class to a tag
define('hello-world', HelloWorld);
```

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
    properties?: {
        [key: string]: <a href="#classfielddescriptor">ClassFieldDescriptor</a>;
    };
    events?: {
        [key: string]: <a href="#delegatedeventcallback">DelegatedEventCallback</a>;
    };
    template?: HTMLTemplateElement;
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
    unobserve(propertyName: string, callback?: <a href="#classfieldobserver">ClassFieldObserver</a>): void;
    dispatchEvent(event: Event): boolean;
    dispatchEvent(event: string, detail?: CustomEventInit, bubbles?: boolean, cancelable?: boolean, composed?: boolean): boolean;
    delegate(event: string, selector: string, callback: <a href="#delegatedeventcallback">DelegatedEventCallback</a>): void;
    undelegate(event?: string, selector?: string, callback?: <a href="#delegatedeventcallback">DelegatedEventCallback</a>): void;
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
    attribute?: string|boolean;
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

The Scope object set up a chain of scopes for templates in a render context.
It is possibile to assign properties only to a Component's scope,
or create a child scope which inherits properties from the current scope.

</p>



<pre>Element & {
    [key: string]: any;
    $assign(values: {
        [key: string]: any;
    }): void;
    $child(): <a href="#scope">Scope</a>;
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



<pre>(this: <a href="#scope">Scope</a>): string</pre>




<hr />

<strong id="delegatedeventcallback"><code>type</code>  DelegatedEventCallback</strong>

<p>

Describe the signature of a delegated event callback.

</p>



<pre>(event: Event, target?: Node): any</pre>




<hr />

<strong id="rendercontext"><code>type</code>  RenderContext</strong>

<p>

This represent the state of a render context.

</p>



<pre>{
    running?: true;
    scope: <a href="#scope">Scope</a>;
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

<strong id="classelement"><code>type</code>  ClassElement</strong>

<p>

Decorator class element descriptor.

</p>



<pre></pre>


