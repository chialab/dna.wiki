## [DNA](DNA.md)BaseComponent


#### new BaseComponent()



Simple Custom Component with some behaviors.



















**Source:**

> [index.js](index.js.md), [line 51](index.js.md#line51)











#### Example

```js
// my-component.js
import { BaseComponent } from '@dnajs/core';
export class MyComponent extends BaseComponent {
  static get observedAttributes() {
    return ['...', '...'];
  }
  get css() {
    return '...';
  }
  get events() {
    return {
      '...': '...'
    };
  }
  get template() {
    return '...';
  }
  get properties() {
    return { ... };
  }
}
```


---

  ### Extends
* HTMLElement