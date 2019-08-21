# Get started

The recommended way to use DNA is to setup an ES7 project with Babel or TypeScript.

DNA can also work without transpilers and bundlers, but a lot of life saver features like modules, decorators and typechecking could not be available in the environment. Anyway, if you know what you are doing, DNA can be used directly in the browser thanks to the [CDN](https://unpkg.com/@chialab/dna) provided by [Unpkg](https://unpkg.com/) project.

## Setup

The DNA environment is pretty simple and common (if you are familiar with other libraries like React, Angular, LitElement etc.):

1. Make sure you have a recent [Node.js](https://nodejs.org/en/) version installed
2. Setup a bundler ([Rollup](https://rollupjs.org) is recommended, but [Webpack](https://webpack.js.org/) and [Parcel](https://parceljs.org/) are just as good choices)
3. Setup Babel ([Rollup](https://github.com/rollup/rollup-plugin-babel), [Webpack](https://github.com/babel/babel-loader), [Parcel](https://parceljs.org/transforms.html#babel)) or TypeScript ([Rollup](https://github.com/rollup/rollup-plugin-typescript), [Webpack](https://webpack.js.org/guides/typescript/), [Parcel](https://parceljs.org/transforms.html#typescript)):
    * if your choice is Babel, please make sure all this plugins are loaded in order to use all DNA features:
        ```sh
        $ npm i -D \
            @babel/plugin-proposal-decorators \
            @babel/plugin-proposal-class-properties
        ```

        **.babelrc**

        ```json
        {
            "plugins": [
                "@babel/plugin-proposal-decorators",
                "@babel/plugin-proposal-class-properties"
            ]
        }
        ```

        If you want to use React JSX instead of template strings, you will also need to install the [`@babel/plugin-transform-react-jsx`](https://www.npmjs.com/package/@babel/plugin-transform-react-jsx) configuring `h` as pragma.
4. Install DNA
    ```sh
    $ npm i @chialab/dna
    ```

## Define a Component

Defining a Component means to link a HTML tag with the element's constructor, as described by the Custom Elements specification.
In this example we are going to use the `define` method to register the Component in the DNA registry:

```ts
import { Component, define } from '@chialab/dna';

// create a Component class
class HelloWorld extends Component {
    get template() {
        return html`<h1>Hello!</h1>`;
    }
}

// link the HTML tag with the class
define('hello-world', HelloWorld);
```

### Extending native elements

In the Custom Element specification it is possible to define an element using the `is` attribute instead of the tag (unfortunately, no browser vendor had implemented it at the moment). This is very useful when you want to extend a HTML tag, preserving its semanthic meaning. An example:

```ts
import { Component, define, render } from '@chialab/dna';

class BlogPost extends Component {
    get template() {
        return html`<h1>${this.title}</h1>`;
    }

    @property
    title: null;
}

// extend the article tag
define('blog-post', BlogPost, {
    extends: 'article'
});
```

In the example above, a new instance of `BlogPost` inherits all class methods and properties, but its `tagName` will be `ARTICLE`.

<aside class="tip">

It also preserve accessibility and usability features: extending the `BUTTON` element will make the component reachable and clickable via keyboard navigation.

</aside>

## Render a Component

The `render` helper is used by DNA components to generate their templates, but it can be used to add a component or a template in a specific point of the DOM tree, for example to instantiate the root component of your application:

```ts
import { render, define, Component } from '@chialab/dna';

class MyApp extends Component { ... }

define('my-app', MyApp);
const element = new MyApp();
render(document.body, element);
```

During the render cycle, DNA execs an in-place DOM diffing to update already existing nodes and remove the unused ones, so you can safely re-render a template.

<aside class="note">

Make sure to render the component in an empty root: at the end of the cycle, DNA will remove any node outside the template, including elements and texts of the original HTML document.

</aside>

This function accepts the render root node as first argument and a node or a template as second one. Another way to instantiate the `MyApp` component is:

```ts
import { render, define, html, Component } from '@chialab/dna';

class MyApp extends Component { ... }

define('my-app', MyApp);
render(document.body, html`<my-app />`);
```

It also work for [native tag extensions](./define-a-component#extending-native-elements):

```ts
define('my-app', MyApp, { extends: 'article' });
render(document.body, html`<article is="my-app" />`);
```

You can use the `render` method to inject more complex templates too:

```ts
import { render, html } from '@chialab/dna';

render(document.body, html`<div class="wrapper">
    <h1>Title</h1>
</div>`);
```

## Manipulating the DOM

Since DNA does not require any Custom Elements polyfill, the [life cycle](./life-cycle) is delegated to the Virtual DOM which uses the `DOM` helper under the hood. This helper invokes the life cycle methods for each DOM operation like `appendChild`, `removeChild` etc.
If you want to manipulate the DOM tree outside of a render cycle, always use `DOM` methods instead of the `Element` prototype:

```ts
// ✘ DON'T
parentElement.appendChild(childElement);
// ✔︎ DO!
DOM.appendChild(parentElement, childElement);
```

All methods inherit the prototype signature with the context node as first argument:

| `Element.prototype` | `DOM` helper |
| :------------------- | :------------ |
| `appendChild(newChild)` | `appendChild(parent, newChild)` |
| `removeChild(newChild)` | `removeChild(parent, newChild)` |
| `insertBefore(newChild, refChild)` | `removeChild(parent, newChild, refChild)` |
| `replaceChild(newChild, oldChild)` | `removeChild(parent, newChild, oldChild)` |
| `getAttribute(qualifiedName)` | `getAttribute(element, qualifiedName)` |
| `hasAttribute(qualifiedName)` | `hasAttribute(element, qualifiedName)` |
| `setAttribute(qualifiedName, value)` | `setAttribute(element, qualifiedName, value)` |
| `removeAttribute(qualifiedName)` | `removeAttribute(element, qualifiedName)` |

<aside class="note">

Please note that all DNA Components already wrap those methods with the `DOM` helper.

</aside>
