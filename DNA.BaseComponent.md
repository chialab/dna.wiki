## [DNA](DNA).BaseComponent


#### new BaseComponent()



Simple Custom Component with some behaviors.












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


















**Source:**

> [index.js](index.js), [line 51](index.js#line51)

---

  






**Source:**

> [index.js](index.js), [line 51](index.js#line51)