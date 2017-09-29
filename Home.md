In a world rich of technological challenges, frameworks wars and complex UX, we just needed a simple tool for fast evolutions.

That's why we developed DNA.

The DNA core includes a set of mixins for components definitions and a lot of utilities for building interoperable custom implementations.

## Principles

### 🚀 Standards first
Components are built using the same syntax of W3C Custom Elements specifications.

### 🍔 Modular system
Thanks to ES2015 classes and a [smart mixins implementation](https://github.com/justinfagnani/mixwith.js), it is easy to combine features and reuse code.

### 🍻 Interoperability
Moving away DOM strategies and focusing on the pattern, components can work with different implementations like Custom Elements, React, Incremental DOM and, ideally, any other javascript library.

[**Get started!**](Getting-started-with-DNA)

## How it works

DNA is an abstraction of Web Components and aims to separate the components instances from the DOM, so it can be more flexible in many environments. It also means that is a good practice to not rely on DOM until the component is in a tree.

By the way, in order to simplify the usage, DNA core also exports a [`BaseComponent`](DNA.BaseComponent) class which can handle properties, attributes, rendering, styling and event delegation with a "declarative-over-imperative" strategy right out of the box.

For more [complex DOM operation](Working-with-DOM), the components's `node` property refers to the bound DOM node.