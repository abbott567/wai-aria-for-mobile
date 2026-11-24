// The attributes the guide covers so far, in the order of the home list. Each has a file of its own in attributes/.
// An entry's name is the attribute's name, the same as its folder in the guide.

import React from 'react';
import {AriaChecked} from './attributes/AriaChecked';
import {AriaExpanded} from './attributes/AriaExpanded';
import {AriaHidden} from './attributes/AriaHidden';
import {AriaLabel} from './attributes/AriaLabel';
import {AriaLabelledby} from './attributes/AriaLabelledby';

export type Entry = {name: string; screen: React.ComponentType};

export const entries: Entry[] = [
  {name: 'aria-label', screen: AriaLabel},
  {name: 'aria-labelledby', screen: AriaLabelledby},
  {name: 'aria-hidden', screen: AriaHidden},
  {name: 'aria-checked', screen: AriaChecked},
  {name: 'aria-expanded', screen: AriaExpanded},
];
