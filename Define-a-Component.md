DNA provides a base class to extend for components and a `define` method to link an element instance with the HTML markup.

## The `BaseComponent` class

`BaseComponent` defines the component life cycle, as well as its template, properties, events and styles.

```js
import { BaseComponent } from '@dnajs/idom';

class HelloWorldComponent extends BaseComponent {
  get template() {
    return ...
  }
  get css() {
    return ...
  }

  get properties() {
    return { ... }
  }
  get events() {
    return { ... }
  }

  connectedCallback() { ... }
  disconnectedCallback() { ... }
  attributeChangedCallback() { ... }
}
```