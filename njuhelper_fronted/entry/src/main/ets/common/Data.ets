export interface Account {
  username: string;
  password: string;
}

export interface Category {
  id: number;
  name: string;
}

export interface Snack {
  id: number;
  categoryId: number;
  name: string;
  price: number;
  image: string;
  isInCart?: boolean; // 新增：是否在购物车中
}

export interface CartItem extends Snack {
  quantity: number;
}

export interface OrderItem {
  id: number;
  name: string;
  price: number;
  quantity: number;
}

export interface Order {
  id: number;
  time: string;
  total: number;
  items: OrderItem[];
  status?: string;         // 添加字段
  address?: string;        // 添加字段
  payment?: string;        // 添加字段
}

export const accounts: Account[] = [
  { username: 'admin', password: '123' },
  { username: 'user1', password: '123' }
];

export const categories: Category[] = [
  { id: 1, name: '薯片' },
  { id: 2, name: '饼干' },
  { id: 3, name: '糖果' },
  { id: 4, name: '饮料' },
  { id: 5, name: '巧克力' }
];

export const snacks: Snack[] = [
  { id: 1, categoryId: 1, name: '乐事薯片', price: 5.5, image: 'app.media.lssp', isInCart: false },
  { id: 2, categoryId: 1, name: '品客薯片', price: 7.0, image: 'app.media.pksp', isInCart: false },
  { id: 3, categoryId: 2, name: '奥利奥饼干', price: 6.0, image: 'app.media.ala', isInCart: false },
  { id: 4, categoryId: 2, name: '趣多多饼干', price: 5.0, image: 'app.media.qdd', isInCart: false },
  { id: 5, categoryId: 3, name: '大白兔奶糖', price: 4.5, image: 'app.media.dbt', isInCart: false },
  { id: 6, categoryId: 3, name: '阿尔卑斯糖', price: 8.0, image: 'app.media.aebs', isInCart: false },
  { id: 7, categoryId: 4, name: '可口可乐', price: 3.0, image: 'app.media.kl', isInCart: false },
  { id: 8, categoryId: 4, name: '雪碧', price: 3.0, image: 'app.media.xb', isInCart: false },
  { id: 9, categoryId: 5, name: '德芙巧克力', price: 12.0, image: 'app.media.df', isInCart: false },
  { id: 10, categoryId: 5, name: '费列巧克力', price: 25.0, image: 'app.media.fll', isInCart: false }
];

export let cartItems: CartItem[] = [];

export let orders: Order[] = [];


