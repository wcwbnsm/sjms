设计模式
一、简单工厂 & 工厂方法
简单工厂
// 产品接口
interface Phone { void make(); }
// 具体产品
class APhone implements Phone {
    public void make() { System.out.println("生产A"); }
}
class BPhone implements Phone {
    public void make() { System.out.println("生产B"); }
}
// 简单工厂
class PhoneFactory {
    public static Phone create(String type) {
        if ("A".equals(type)) return new APhone();
        if ("B".equals(type)) return new BPhone();
        return null;
    }
}
// 测试
public class Test {
    public static void main(String[] args) {
        Phone p = PhoneFactory.create("xiaomi");
        p.make();
    }
}
工厂方法
// 工厂接口
interface Factory { Phone createPhone(); }
// 具体工厂
class AFactory implements Factory {
    public Phone createPhone() { return new APhone(); }
}
class BFactory implements Factory {
    public Phone createPhone() { return new BPhone(); }
}
// 测试
public class Test {
    public static void main(String[] args) {
        Factory f = new AFactory();
        Phone p = f.createPhone();
        p.make();
    }
}
二、建造者模式
class Phone {
    private String cpu, screen;
    private int camera, battery;
    private Phone(Builder b) {
        cpu = b.cpu; screen = b.screen;
        camera = b.camera; battery = b.battery;
    }
    public static class Builder {
        String cpu, screen;
        int camera, battery;
        public Builder(String cpu, String screen) {
            this.cpu = cpu; this.screen = screen;
        }
        public Builder camera(int c) { camera = c; return this; }
        public Builder battery(int b) { battery = b; return this; }
        public Phone build() { return new Phone(this); }
    }
}
// 测试
public class Test {
    public static void main(String[] args) {
        Phone p = new Phone.Builder("骁龙8", "2K")
                .camera(5000).battery(5000).build();
    }
}
三、单例 & 原型
单例（懒汉+线程安全）
class Singleton {
    private static Singleton instance;
    private Singleton() {}
    public static synchronized Singleton getInstance() {
        if (instance == null) instance = new Singleton();
        return instance;
    }
}
原型
class Student implements Cloneable {
    String name; int age;
    public Student(String name, int age) {
        this.name = name; this.age = age;
    }
    protected Object clone() throws CloneNotSupportedException {
        return super.clone();
    }
}
// 测试
public class Test {
    public static void main(String[] args) throws Exception {
        Student s1 = new Student("张三",20);
        Student s2 = (Student)s1.clone();
    }
}
四、适配器 & 桥接
适配器（对象适配器）
// 适配者
class Adaptee { public void specificReq() {} }
// 目标接口
interface Target { void request(); }
// 适配器
class Adapter implements Target {
    private Adaptee adaptee;
    public Adapter(Adaptee a) { adaptee = a; }
    public void request() { adaptee.specificReq(); }
}
桥接
interface Color { void paint(); }
class Red implements Color { public void paint() {} }
abstract class Shape {
    protected Color color;
    public Shape(Color c) { color = c; }
    abstract void draw();
}
class Circle extends Shape {
    public Circle(Color c) { super(c); }
    void draw() { color.paint(); }
}
五、组合 & 装饰
组合
abstract class Component {
    void add(Component c) {}
    void remove(Component c) {}
    abstract void operation();
}
class Leaf extends Component {
    void operation() {}
}
class Composite extends Component {
    List<Component> list = new ArrayList<>();
    void add(Component c) { list.add(c); }
    void operation() {
        for (Component c : list) c.operation();
    }
}
装饰
abstract class Component { abstract void oper(); }
class ConcreteComp extends Component {
    void oper() {}
}
abstract class Decorator extends Component {
    protected Component c;
    public Decorator(Component c) { this.c = c; }
    void oper() { c.oper(); }
}
class MyDecorator extends Decorator {
    public MyDecorator(Component c) { super(c); }
    void oper() {
        super.oper();
        add(); // 增强
    }
    void add() {}
}
六、外观 & 享元
外观
class Sys1 { void m1() {} }
class Sys2 { void m2() {} }
class Facade {
    Sys1 s1 = new Sys1();
    Sys2 s2 = new Sys2();
    void all() { s1.m1(); s2.m2(); }
}
享元
abstract class Flyweight { abstract void op(String out); }
class ConcreteFly extends Flyweight {
    void op(String out) {}
}
class FlyFactory {
    Map<String,Flyweight> pool = new HashMap<>();
    Flyweight get(String key) {
        if (!pool.containsKey(key))
            pool.put(key, new ConcreteFly());
        return pool.get(key);
    }
}
七、代理（静态+动态）
静态代理
interface Subject { void req(); }
class Real implements Subject { public void req() {} }
class Proxy implements Subject {
    Real r = new Real();
    public void req() { r.req(); }
}
动态代理
class Handler implements InvocationHandler {
    private Object target;
    public Handler(Object t) { target = t; }
    public Object invoke(...) throws Throwable {
        return method.invoke(target, args);
    }
}
class ProxyFactory {
    public static Object get(Object t) {
        return Proxy.newProxyInstance(
            t.getClass().getClassLoader(),
            t.getClass().getInterfaces(),
            new Handler(t)
        );
    }
}
八、责任链 & 命令
责任链
abstract class Handler {
    protected Handler next;
    void setNext(Handler h) { next = h; }
    abstract void handle(int level);
}
class A extends Handler {
    void handle(int level) {
        if (level<=3) System.out.println("A处理");
        else if (next!=null) next.handle(level);
    }
}
命令
interface Command { void exec(); }
class Receiver { void work() {} }
class ConcreteCmd implements Command {
    Receiver r;
    public ConcreteCmd(Receiver r) { this.r = r; }
    public void exec() { r.work(); }
}
class Invoker {
    Command c;
    void set(Command c) { this.c = c; }
    void action() { c.exec(); }
}
九、状态 & 观察者
状态
abstract class State { abstract void handle(Context c); }
class Context {
    private State s;
    public Context() { s = new StateA(); }
    void setState(State s) { this.s = s; }
    void req() { s.handle(this); }
}
观察者
interface Observer { void update(); }
abstract class Subject {
    List<Observer> list = new ArrayList<>();
    void add(Observer o) { list.add(o); }
    abstract void notifyOb();
}
class ConcreteSub extends Subject {
    void notifyOb() {
        for (Observer o : list) o.update();
    }
}
十、解释器
abstract class Exp { abstract int interpret(); }
class NumExp extends Exp {
    int n;
    public NumExp(int n) { this.n = n; }
    int interpret() { return n; }
}
class AddExp extends Exp {
    Exp l,r;
    public AddExp(Exp l, Exp r) { this.l=l; this.r=r; }
    int interpret() { return l.interpret()+r.interpret(); }
}
十一、备忘录 & 中介者
备忘录
class Memento { String state; }
class Originator {
    String state;
    Memento create() { return new Memento(state); }
    void restore(Memento m) { state = m.state; }
}
class Caretaker { Memento m; }
中介者
abstract class Mediator {
    abstract void contact(String msg, Colleague c);
}
abstract class Colleague {
    Mediator m;
    public Colleague(Mediator m) { this.m = m; }
}
十二、策略、模板、迭代器、访问者
策略
interface Strategy { void doS(); }
class Context {
    Strategy s;
    public Context(Strategy s) { this.s = s; }
    void exec() { s.doS(); }
}
模板方法
abstract class Template {
    final void template() { step1(); step2(); }
    abstract void step1();
    abstract void step2();
}
迭代器
interface Iterator { boolean hasNext(); Object next(); }
class Aggregate {
    Object[] arr;
    Iterator iterator() { return new Iter(arr); }
}
访问者
interface Visitor { void visit(ElementA a); }
abstract class Element {
    abstract void accept(Visitor v);
}
