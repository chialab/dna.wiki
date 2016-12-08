## [DNA](DNA.md)[.MIXINS](DNA.MIXINS.md).EventsMixin
Simple Custom Component with events delegation,
It also implement a `dispatchEvent` wrapper named `trigger`.
    















**Source:**

> [dna-core/src/mixins/events-component.js](dna-core_src_mixins_events-component.js.md), [line 46](dna-core_src_mixins_events-component.js.md#line46)

### Example

```js
// my-component.js
import { BaseComponent } from '@dnajs/core';
export class MyComponent extends BaseComponent {
  get events() {
    return {
      'click button': 'onButtonClick'
    }
  }
  onButtonClick() {
    console.log('button clicked');
  }
}
```
```js
// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var element = new MyComponent();
var button = document.createElement('button');
button.innerText = 'Click me';
element.appendChild(button);
button.click(); // logs "button clicked"
```



### Methods



#### connectedCallback()



Attach and delegate events to the component.




























**Source:**

> [dna-core/src/mixins/events-component.js](dna-core_src_mixins_events-component.js.md), [line 97](dna-core_src_mixins_events-component.js.md#line97)


---





#### disconnectedCallback()



Detach and undelegate events from the component.




























**Source:**

> [dna-core/src/mixins/events-component.js](dna-core_src_mixins_events-component.js.md), [line 112](dna-core_src_mixins_events-component.js.md#line112)


---





#### delegate(evName, selector, callback)



Delegate events to the component descendents.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`*
 |The name of the event to delegate.|
|`selector` |*`String`*
 |A CSS selector for descendents.|
|`callback` |*`function`*
 |The callback to fire.|

























**Source:**

> [dna-core/src/mixins/events-component.js](dna-core_src_mixins_events-component.js.md), [line 126](dna-core_src_mixins_events-component.js.md#line126)


---





#### trigger(evName, data, bubbles, cancelable) *&rarr; {Boolean}*



`Node.prototype.dispatchEvent` wrapper.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`*
 |The name of the event to fire.|
|`data` |*`Object`*
 |A set of custom data to pass to the event.|
|`bubbles` |*`Boolean`*
 |Should the event bubble throw the DOM tree.|
|`cancelable` |*`Boolean`*
 |Can be the event cancel by a callback.|








**Returns**:


**Type**: *`Boolean`*

True if event propagation has not be stopped.

















**Source:**

> [dna-core/src/mixins/events-component.js](dna-core_src_mixins_events-component.js.md), [line 140](dna-core_src_mixins_events-component.js.md#line140)


---