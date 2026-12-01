export type Comparator<T> = (a: T, b: T) => number

export class Heap<T> {
  data: T[] = [];
  comp: Comparator<T>;

  constructor(comp: Comparator<T>) {
    this.comp = comp;
  }

  _parent(i: number): number {
    return Math.floor((i - 1) / 2);
  }

  _lchild(i: number): number {
    return 2*i + 1;
  }

  _rchild(i: number): number {
    return 2*i + 2;
  }

  _bubbleup(i: number): void {
    const parentIdx: number = this._parent(i);

    if (i == 0 || this.comp(this.data[parentIdx], this.data[i]) == 1) return;
    
    [this.data[i], this.data[parentIdx]] = [this.data[parentIdx], this.data[i]];
    this._bubbleup(parentIdx);
  }

  _bubbledown(i: number): void {
    const left = this._lchild(i);
    const right = this._rchild(i);
    let max = i;

    if (left < this.data.length && this.comp(this.data[left], this.data[max]) == 1) {
      max = left;
    }

    if (right < this.data.length && this.comp(this.data[right], this.data[max]) == 1) {
      max = right;
    }

    if (max != i) {
      const temp = this.data[i];
      this.data[i] = this.data[max];
      this.data[max] = temp;

      this._bubbledown(max);
    }

  }

  push(key: T): void {
    const length = this.data.push(key);
    this._bubbleup(length - 1);
  }

  pop(): T | undefined {
    if (this.data.length == 0) return undefined;

    const key = this.data[0];
    const last = this.data.length - 1;

    this.data[0] = this.data[last];
    this.data.pop();
    this._bubbledown(0);

    return key
  }

  peek(): T | undefined {
    return this.data[0];
  }

  fromArray(arr: Array<T>): void {
    this.data = [...arr]
    for (let i = this._parent(this.data.length - 1); i >= 0; i--) {
      this._bubbledown(i);
    }
  }
}
