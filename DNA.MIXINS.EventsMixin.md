## [DNA](DNA)[.MIXINS](DNA.MIXINS).EventsMixin
Simple Custom Component with events delegation,
It also implement a `dispatchEvent` wrapper named `trigger`.
    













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



#### constructor()



Iterate `events` properties.




























**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js), [line 81](src_mixins_events-component.js#line81)

---




#### connectedCallback()



Attach and delegate events to the component.




























**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js), [line 109](src_mixins_events-component.js#line109)

---




#### disconnectedCallback()



Detach and undelegate events from the component.




























**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js), [line 123](src_mixins_events-component.js#line123)

---




#### delegate(evName, selector, callback)



Delegate events to the component descendents.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`* |The name of the event to delegate.|
|`selector` |*`String`* |A CSS selector for descendents.|
|`callback` |*`function`* |The callback to fire.|

























**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js), [line 136](src_mixins_events-component.js#line136)

---




#### trigger(evName, data, bubbles, cancelable) *&rarr; {Boolean}*



`Node.prototype.dispatchEvent` wrapper.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*`String`* |The name of the event to fire.|
|`data` |*`Object`* |A set of custom data to pass to the event.|
|`bubbles` |*`Boolean`* |Should the event bubble throw the DOM tree.|
|`cancelable` |*`Boolean`* |Can be the event cancel by a callback.|








**Returns**:


**Type**: *`Boolean`*
True if event propagation has not be stopped.

















**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js), [line 150](src_mixins_events-component.js#line150)

---





**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js), [line 46](src_mixins_events-component.js#line46)