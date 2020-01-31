# Adapters

DNA is a component library based on DOM, but it is abstract enough to work in other environments or with different configurations.

## Node.js

The Node.js adapter is distribuited along with the core library and it uses [`jsdom`](https://github.com/jsdom/jsdom) to create a fake DOM environment.

```sh
$ npm i @chialab/dna jsdom
```

**Sample:**

```js
// get the module namespace
const { Component, DOM, html, define, render } = require('@chialab/dna/dist/adapters/node/dna');

class HelloWorld extends Component {
    render() {
        return html`<h1>Hello world!</h1>`;
    }
}

define('hello-world', HelloWorld);

const card = new HelloWorld();
render(DOM.document, card);

console.log(card.outerHTML);
// -> "<hello-world><h1>Hello world!</h1></hello-world>"
```

<aside class="tip">

The `card` reference in the example above is full DOM Node instance, so you can use any `Element.prototype` methods or update a property and get the re-render result with `.outerHTML`.

</aside>

## Creating an adapter

An adapter is a compatibility layer between DNA and the environment where it runs. Since DNA is completely based on the DOM, in order to create an adapter we need to replace the methods of the `DOM` namespace:

```ts
import { DOM } from '@chialab/dna';

Object.assign(DOM, {
    isDocument(node: any): node is Document { ... },
    isNode(node: any): node is Node { ... },
    isText(node: any): node is Text { ... },
    isElement(node: any): node is Element { ... },
    isEvent(event: any): event is Event { ... },
    createElement(tagName: string, options?: ElementCreationOptions): Element { ... },
    createElementNS(namespaceURI: string, tagName: string): Element { ... },
    createTextNode(data: string): Text { ... },
    createEvent(typeArg: string, eventInitDict?: CustomEventInit): CustomEvent { ... },
    appendChild(parent: Element, newChild: Node): Node { ... },
    removeChild(parent: Element, oldChild: Node): Node { ... },
    insertBefore(parent: Element, newChild: Node, refChild: Node | null): Node { ... },
    replaceChild(parent: Element, newChild: Node, oldChild: Node): Node { ... },
    getAttribute(element: Element, qualifiedName: string): string | null { ... },
    hasAttribute(element: Element, qualifiedName: string): boolean { ... },
    setAttribute(element: Element, qualifiedName: string, value: string): void { ... },
    removeAttribute(element: Element, qualifiedName: string) { ... },
    matches(element: Element, selectorString: string): boolean { ... },
    dispatchEvent(element: Node, event: Event | string, detail?: CustomEventInit, bubbles?: boolean, cancelable?: boolean, composed?: boolean): boolean { ... },
});
})
```
