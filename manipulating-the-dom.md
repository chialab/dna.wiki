# Manipulating the DOM

## Why and how

Since DNA does not require any Custom Elements polyfill, the [life cycle](./life-cycle) is delegated to the render cycle which uses the `DOM` helper under the hood. This helper invokes the life cycle methods for each DOM operation like `appendChild`, `removeChild` etc.
If you want to manipulate the DOM tree outside of a render cycle, always use `DOM` methods instead of the `Element` prototype:

```ts
import { ChildComponent } from './child-component';

const child = new ChildComponent();

// ✘ DON'T
document.body.appendChild(child);
// ✔︎ DO!
DOM.appendChild(document.body, child);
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
| `dispatchEvent(event)` | `dispatchEvent(element, event)` or `dispatchEvent(element, eventName, detail, bubbles, cancelable, composed)` |
| `matches(selector)` | `matches(element, selector)` |

<aside class="note">

Please note that all DNA Components already wrap those methods with the `DOM` helper, so if you are appending or removing children from a component you can directly use the prototyped `appendChild` and `removeChild` methods:

```ts
import { DOM } from '@chialab/dna';
import { ParentComponent } from './parent-component';
import { ChildComponent } from './child-component';

const parent = new ParentComponent();
const child = new ChildComponent();

// ✔︎ OK!
parent.appendChild(child);

```

</aside>

## Working with events

[TO DO]

## Integration with a third party library

[TO DO]

## Environment

The `DOM` namespace exposes all necessary method to update the DOM tree of a Document. Some environments (like Node.js or NativeScript) does not have a global DOM implementation, so we need to [modify the namespace](./adapters) in order to make DNA working.

### Native elements

[TO DO]