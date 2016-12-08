## [DNA](DNA.md).BaseComponent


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

> [dna-core/index.js](dna-core_index.js.md), [line 51](dna-core_index.js.md#line51)

---

  






**Source:**

> [dna-core/index.js](dna-core_index.js.md), [line 51](dna-core_index.js.md#line51)