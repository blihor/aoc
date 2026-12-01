export type Comparator<T> = (a: T, b: T) => number

export class Heap<T> {
  data: T[] = [];
  maxSize: number;
  comp: Comparator<T>;

  constructor(maxSize: number, comp: Comparator<T>) {
    this.maxSize = maxSize;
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
    if (this.maxSize > this._rchild(i)) {
      if (this.comp(this.data[this._lchild(i)], this.data[this._rchild(i)]) == -1) {
        const temp: T = this.data[this._lchild(i)]
        this.data[this._lchild(i)] = this.data[this._rchild(i)]
        this.data[this._rchild(i)] = temp
      }
    }
    if (this.maxSize > this._lchild(i) &&
        this.comp(this.data[i], this.data[this._lchild(i)]) == -1) {
        const temp: T = this.data[i]
        this.data[i] = this.data[this._lchild(i)]
        this.data[this._lchild(i)] = temp

        this._bubbledown(this._lchild(i))
    }
  }

  push(key: T): void {
    const newSize: number = this.data.push(key);
    this._bubbleup(newSize - 1);

    if (newSize > this.maxSize) this.data.pop();
  }

  pop(): T {
    const key = this.data[0];
    const last = Math.min(this.data.length, this.maxSize) - 1;

    this.data[0] = this.data[last];
    this._bubbledown(0);

    return key
  }

  peek(): T {
    return this.data[0];
  }

  fromArray(arr: Array<T>): void {
    const last = Math.min(this.maxSize, arr.length) - 1;
    this.data = arr.slice(0, last);
    for (let i = this.data.length - 3; i >= 0; i--) {
      this._bubbledown(i);
    }
  }
}
