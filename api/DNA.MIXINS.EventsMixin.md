## [DNA](DNA.md)[..MIXINS](DNA.MIXINS.md)EventsMixin

Simple Custom Component with events delegation,
It also implement a `dispatchEvent` wrapper named `trigger`.
    













**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js.md), [line 7](src_mixins_events-component.js.md#line7)




  ### Examples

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

// app.js
import { define } from '@dnajs/core';
import { MyComponent } from './my-component.js';
define('my-component', MyComponent);
var element = new MyComponent();
var button = document.createElement('button');
button.innerText = 'Click me';
element.appendChild(button);
button.click(); // logs "button clicked"

    
  


### Methods



#### constructor()



Attach and delegate events to the component.



















**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js.md), [line 39](src_mixins_events-component.js.md#line39)











---




#### delegate(evName, selector, callback)



Delegate events to the component descendents.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*String* |The name of the event to delegate.|
|`selector` |*String* |A CSS selector for descendents.|
|`callback` |*function* |The callback to fire when the event fires.|
















**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js.md), [line 69](src_mixins_events-component.js.md#line69)











---




#### trigger(evName, data, bubbles, cancelable)* &rarr; {Boolean}*



`Node.prototype.dispatchEvent` wrapper.





**Parameters:**

| Name |Type | Description |
|---|---|---|
|`evName` |*String* |The name of the event to fire.|
|`data` |*Object* |A set of custom data to pass to the event.|
|`bubbles` |*Boolean* |Should the event bubble throw the DOM tree.|
|`cancelable` |*Boolean* |Can be the event cancel by a callback.|
















**Source:**

> [src/mixins/events-component.js](src_mixins_events-component.js.md), [line 90](src_mixins_events-component.js.md#line90)










**Returns**:


**Type**: *Boolean*
True if event propagation has not be stopped.

---