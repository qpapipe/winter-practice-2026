import javax.swing.*;
import javax.swing.border.*;
import javax.swing.event.*;
import javax.swing.undo.UndoManager;
import java.awt.*;
import java.awt.event.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.List;
import java.util.jar.*;
import javax.imageio.ImageIO;

// Мастерская, Java 21. Редактирует исходники и собирает локальный Fabric-мод.
public class Studio extends JPanel {
 static Path root;
 static List<String> plan;
 static final String[] titles={"Ковёр","Молот","Хранитель","Артефакт"}, icons={"carpet","hammer","guardian","artifact"}, hints={"Посадка и полёт","Бросок и возврат","Две фазы боя","Печать ветра"};
 static void init(Path p)throws Exception{
    root=p.toRealPath();
    plan=Files.readAllLines(root.resolve("plan.tsv"));
    for(String line:plan)if(!line.matches("[1-4]\\t[a-z]+/[a-z_]+"))throw new IOException("Проверьте plan.tsv");
 }
 static Path disk(String f){return root.resolve("src/data/storm/function/"+f+".mcfunction");}
 static String ref(String f)throws IOException{return Files.readString(root.resolve("reference/"+f+".mcfunction"));}
 static String[] lines(String s){return s.replace("\r","").strip().split("\n");}
 static int diff(String a,String b){
    String[] x=lines(a),y=lines(b);
    for(int i=0;i<Math.min(x.length,y.length);i++) if(!x[i].strip().equals(y[i].strip())) return i+1;
    return x.length==y.length?0:Math.min(x.length,y.length)+1;
 }
 static String check(String s){
    if(s.contains("# TODO")||s.isBlank()) return "добавьте код из практикума";
    int n=0,c=0;
    for(String a:lines(s)){
        n++;a=a.strip();if(a.isBlank()||a.startsWith("#"))continue;c++;
        if(a.startsWith("/"))return "строка "+n+" — уберите / в начале";
        if(a.contains("~~~ ")||a.contains("«")||a.contains("»"))return "строка "+n+" — проверьте вставку и кавычки";
        if(!a.matches("[a-z_]+( .*)?"))return "строка "+n+" — нужна команда";
        if(a.chars().filter(x->x=='{').count()!=a.chars().filter(x->x=='}').count()||a.chars().filter(x->x=='[').count()!=a.chars().filter(x->x==']').count())return "строка "+n+" — проверьте скобки";
    }
    return c==0?"нет команд":"";
 }
 static int build(int n)throws Exception{
    if(n<1||n>4)throw new IOException("Нужен номер пары от 1 до 4");
    for(String row:plan){
        if(row.charAt(0)-'0'>n)continue;
        String name=row.substring(2);
        String err=check(Files.readString(disk(name)));
        if(!err.isEmpty())throw new IOException(name+" — "+err);
    }
    Path src=root.resolve("src"), over=root.resolve("stages/"+n), out=root.resolve("build");
    Files.createDirectories(out);
    Path tmp=Files.createTempFile(out,".storm-",".tmp");
    int count=0;
    try{
        try(JarOutputStream jar=new JarOutputStream(Files.newOutputStream(tmp))){
            for(String row:Files.readAllLines(root.resolve("files.tsv"))){
                if(row.charAt(0)-'0'>n)continue;
                String name=row.substring(2);
                if(!name.matches("[a-z0-9._/-]+\\.(json|png|mcfunction)")||name.contains("..")||name.startsWith("/"))throw new IOException("Недопустимое имя файла");
                Path p=over.resolve(name);
                if(!Files.isRegularFile(p))p=src.resolve(name);
                if(!p.toRealPath().startsWith(root))throw new IOException("Внешний файл");
                if(name.endsWith(".png")){
                    var image=ImageIO.read(p.toFile());int side=name.contains("world_")?32:16;
                    if(image==null||image.getWidth()!=side||image.getHeight()!=side)throw new IOException("Нужна текстура "+side+" × "+side+" — "+p.getFileName());
                }
                JarEntry e=new JarEntry(name);e.setTime(1704067200000L);
                jar.putNextEntry(e);Files.copy(p,jar);jar.closeEntry();count++;
            }
        }
        Files.move(tmp,out.resolve("Storm.jar"),StandardCopyOption.REPLACE_EXISTING);
    }finally{Files.deleteIfExists(tmp);}
    return count;
 }
 static Color col(String s){return Color.decode("#"+s);}
 static final Color BG=col("F5F3EF"), INK=col("1B243B"), MUT=col("515D73"), TEAL=col("006858"), EDIT=col("18243B");
 static Font font(int s,boolean b){return new Font("SansSerif",b?Font.BOLD:Font.PLAIN,s);}
 static Font mono=new Font("Monospaced",Font.PLAIN,15);
 JTextArea box=new JTextArea();
 JPanel nav=new JPanel(new FlowLayout(FlowLayout.LEFT,5,0)),list=new JPanel(null);
 JButton[] tabs=new JButton[4],files=new JButton[5];
 JLabel brand=label("STORM  /  Мастерская",18,INK,true),path=label("",15,INK,true),cap=label("ФАЙЛЫ ПАРЫ",12,MUT,true),result=label("",16,TEAL,true),hint=label("",14,MUT,false),art=new JLabel(), stage=label("",17,INK,true),format=label("Java Edition 1.21.4   /   Fabric",13,MUT,false);
 JButton insert=button("Вставить код"),save=button("Сохранить"),verify=button("Сверить"),pack=button("Собрать JAR"),folder=button("Папка build"),textures=button("Текстуры");
 JScrollPane editor=new JScrollPane(box);
 int part=1;String selected="",saved="";
 boolean loading=false;UndoManager history=new UndoManager();
 static JLabel label(String s,int size,Color fg,boolean bold){
    JLabel l=new JLabel(s);l.setFont(font(size,bold));l.setForeground(fg);return l;
 }
 static void skin(JButton b,boolean on){
    b.setBackground(on?TEAL:Color.WHITE);b.setForeground(on?Color.WHITE:INK);
    b.setBorder(new CompoundBorder(new LineBorder(on?TEAL:col("CDD3D7"),1),new EmptyBorder(8,11,8,11)));
 }
 static JButton button(String s){
    JButton b=new JButton(s);b.setFont(font(15,true));
    b.setOpaque(true);b.setContentAreaFilled(true);b.setFocusPainted(false);b.setCursor(Cursor.getPredefinedCursor(Cursor.HAND_CURSOR));skin(b,false);return b;
 }
 void say(String text,String sub,boolean ok){result.setForeground(ok?TEAL:col("A13519"));result.setText(text);hint.setText(sub);hint.setToolTipText(sub);}
 void problem(Exception e){say("Проверьте проект",e.getMessage(),false);}
 static void action(JComponent c,int key,String name,Runnable r){
    for(int mask:new int[]{InputEvent.CTRL_DOWN_MASK,InputEvent.META_DOWN_MASK})c.getInputMap().put(KeyStroke.getKeyStroke(key,mask),name);
    c.getActionMap().put(name,new AbstractAction(){public void actionPerformed(ActionEvent e){r.run();}});
 }
 Studio(int n)throws Exception{
    setLayout(null);setBackground(BG);setPreferredSize(new Dimension(1120,650));
    nav.setOpaque(false);list.setOpaque(false);
    for(JComponent j:new JComponent[]{brand,path,cap,result,hint,nav,list,editor,insert,save,verify,pack,folder,textures,format,stage,art})add(j);
    for(int i=0;i<4;i++){int idx=i+1;tabs[i]=button(idx+" "+titles[i]);tabs[i].addActionListener(e->change(idx));nav.add(tabs[i]);}
    box.setLineWrap(true);box.setWrapStyleWord(true);box.setTabSize(4);box.setFont(mono);
    box.setMargin(new Insets(16,18,16,18));box.setBackground(EDIT);box.setForeground(col("EBF8FC"));box.setCaretColor(Color.WHITE);
    box.setSelectionColor(col("276E80"));box.setSelectedTextColor(Color.WHITE);
    editor.setBorder(null);editor.getViewport().setBackground(EDIT);
    box.getDocument().addUndoableEditListener(history);
    box.getDocument().addDocumentListener(new DocumentListener(){
        public void changedUpdate(DocumentEvent e){mark();}public void removeUpdate(DocumentEvent e){mark();}public void insertUpdate(DocumentEvent e){mark();}
        void mark(){if(!loading)say("Есть несохранённые изменения","Нажмите «Сохранить» или Ctrl+S. Длинные команды переносятся только на экране.",true);}
    });
    action(box,KeyEvent.VK_S,"save",()->save());action(box,KeyEvent.VK_Z,"undo",()->{if(history.canUndo())history.undo();});
    action(box,KeyEvent.VK_Y,"redo",()->{if(history.canRedo())history.redo();});
    insert.setToolTipText("Заменить весь текст кодом из буфера обмена");
    insert.addActionListener(e->pasteCode(true));
    JPopupMenu menu=new JPopupMenu();
    menu.add("Вставить").addActionListener(e->pasteCode(false));
    menu.add("Выделить всё").addActionListener(e->box.selectAll());
    menu.add("Копировать").addActionListener(e->box.copy());
    menu.add("Вырезать").addActionListener(e->box.cut());
    box.setComponentPopupMenu(menu);
    action(box,KeyEvent.VK_V,"paste",()->pasteCode(false));action(box,KeyEvent.VK_A,"all",box::selectAll);
    action(box,KeyEvent.VK_C,"copy",box::copy);action(box,KeyEvent.VK_X,"cut",box::cut);
    save.addActionListener(e->save());verify.addActionListener(e->verify());pack.addActionListener(e->pack());
    folder.addActionListener(e->open("build"));textures.addActionListener(e->open("src/assets/storm/textures/item"));
    skin(pack,true);change(n);
 }
 String clipboardText() throws Exception {
    return (String)Toolkit.getDefaultToolkit().getSystemClipboard().getData(java.awt.datatransfer.DataFlavor.stringFlavor);
 }
 void pasteCode(boolean whole){
    box.requestFocusInWindow();
    String t;
    try{t=clipboardText();}
    catch(IllegalStateException e){say("Буфер обмена занят","Повторите вставку через секунду.",false);return;}
    catch(Exception e){say("Не удалось получить текст","Скопируйте код со страницы и повторите вставку.",false);return;}
    if(t==null||t.isBlank()){say("В буфере нет текста","Скопируйте код со страницы и повторите вставку.",false);return;}
    t=t.replace("\r\n","\n").replace('\r','\n');
    if(whole){
       String old=box.getText();
       if(!old.isBlank()&&!old.equals(t)&&!(old.equals(saved)&&old.startsWith("# TODO"))&&
          JOptionPane.showConfirmDialog(this,"Заменить весь текст в "+selected+".mcfunction?","Вставить код",JOptionPane.YES_NO_OPTION)!=JOptionPane.YES_OPTION)return;
       box.selectAll();
    }
    box.replaceSelection(t);
    if(whole)box.setCaretPosition(0);
    say("Код вставлен","Нажмите «Сохранить», затем «Сверить».",true);
 }
 void open(String p){
    try{var dir=root.resolve(p);Files.createDirectories(dir);Desktop.getDesktop().open(dir.toFile());}catch(Exception e){say("Откройте папку вручную",root.resolve(p).toString(),false);}
 }
 void change(int n){
    if(!safe())return;
    part=n;for(int i=0;i<4;i++)skin(tabs[i],i+1==n);
    list.removeAll();Arrays.fill(files,null);int k=0;
    for(String s:plan)if(s.startsWith(n+"\t")){
        String key=s.substring(2);JButton b=button(key.split("/")[1]+".mcfunction");b.setName(key);
        b.setFont(mono.deriveFont(14f));b.setHorizontalAlignment(SwingConstants.LEFT);
        b.addActionListener(e->{if(safe())select(key);});list.add(b);b.setBounds(0,k*45,207,40);files[k++]=b;
    }
    stage.setText(hints[n-1]);
    try{
        var im=ImageIO.read(root.resolve("src/assets/storm/textures/item/"+icons[n-1]+".png").toFile());
        art.setIcon(new ImageIcon(im.getScaledInstance(80,80,Image.SCALE_REPLICATE)));
    }catch(Exception e){art.setText("PNG ?");}
    select(files[0].getName());list.revalidate();repaint();
 }
 void select(String key){
    try{
        saved=Files.readString(disk(key)).replace("\r","");selected=key;loading=true;
        box.setText(saved);box.setCaretPosition(0);history.discardAllEdits();loading=false;
        path.setText("src / data / storm / function / "+key+".mcfunction");
        for(JButton b:files)if(b!=null)skin(b,key.equals(b.getName()));
        SwingUtilities.invokeLater(()->box.requestFocusInWindow()); say("Открыт "+key+".mcfunction",saved.contains("# TODO")?"Скопируйте код из шага и нажмите «Вставить код».":"Можно изменить файл или сверить его с образцом.",true);
    }catch(Exception e){problem(e);}
 }
 boolean safe(){
    if(selected.isEmpty()||box.getText().equals(saved))return true;
    int n=JOptionPane.showConfirmDialog(this,"Сохранить правки в "+selected+"?","Смена файла",JOptionPane.YES_NO_CANCEL_OPTION);
    return n==JOptionPane.NO_OPTION || n==JOptionPane.YES_OPTION&&save();
 }
 boolean save(){
    try{
        String s=box.getText();
        Files.writeString(disk(selected),s);saved=s;
        say("Сохранено   /   "+selected+".mcfunction","Нажмите «Сверить», чтобы найти первое отличие от примера.",true);return true;
    }catch(Exception e){problem(e);return false;}
 }
 void verify(){
    try{
        String s=box.getText(),r=ref(selected);int n=diff(s,r);String error=check(s);
        if(!error.isEmpty()){say("Нужна правка",error,false);return;}
        if(n==0){say("Файл совпадает с образцом",s.equals(saved)?"Можно перейти к следующему файлу.":"Сохраните файл перед переходом.",true);return;}
        say("Отличие от образца   /   строка "+n,"Свои изменения можно оставить. Это сравнение текста, а не проверка в игре.",false);
        if(n<=box.getLineCount()){box.setCaretPosition(box.getLineStartOffset(n-1));box.moveCaretPosition(box.getLineEndOffset(n-1));}
    }catch(Exception e){problem(e);}
 }
 void pack(){
    if(!box.getText().equals(saved)&&!save())return;
    try{int count=build(part);say("Готово   /   build/Storm.jar","Пара "+part+"    ·    файлов в моде: "+count+"    ·    Откройте «Папка build» и скопируйте Storm.jar в mods.",true);}
    catch(Exception e){problem(e);}
 }
 public void doLayout(){
    int w=getWidth(),h=getHeight(),x=252;
    brand.setBounds(22,15,222,42);nav.setBounds(247,17,w-254,48);
    cap.setBounds(23,86,202,26);list.setBounds(22,126,207,228);
    path.setBounds(x,81,w-x-188,35);path.setToolTipText(path.getText());insert.setBounds(w-176,79,153,38);editor.setBounds(x,125,w-x-23,h-288);
    save.setBounds(x,h-148,135,40);verify.setBounds(x+143,h-148,113,40);
    folder.setBounds(w-314,h-148,130,40);pack.setBounds(w-174,h-148,151,40);
    textures.setBounds(22,h-148,207,40);format.setBounds(23,h-69,218,25);
    stage.setBounds(23,363,224,36);art.setBounds(26,398,96,80);art.setVisible(h>=637);
    result.setBounds(x,h-93,w-x-11,32);hint.setBounds(x,h-60,w-x-13,30);
 }
 public static void main(String[] args)throws Exception{
    UIManager.setLookAndFeel(UIManager.getCrossPlatformLookAndFeelClassName());
    Path install=Path.of(Studio.class.getProtectionDomain().getCodeSource().getLocation().toURI());
    try{init(Files.isRegularFile(install)?install.getParent():Path.of("."));}
    catch(Exception ex){if(!GraphicsEnvironment.isHeadless())JOptionPane.showMessageDialog(null,"Распакуйте архив целиком. Рядом с Studio.jar должны быть plan.tsv и src.");throw ex;}
    if(args.length==2&&args[0].equals("--build")){System.out.println("Storm.jar: "+build(Integer.parseInt(args[1])));return;}
    SwingUtilities.invokeLater(()->{try{
        int n=Files.exists(root.resolve("open.txt"))?Integer.parseInt(Files.readString(root.resolve("open.txt")).trim()):1;
        Studio app=new Studio(n);
        JFrame frame=new JFrame("Легенды забытого мира   /   Storm");
        frame.setDefaultCloseOperation(JFrame.DO_NOTHING_ON_CLOSE);
        frame.addWindowListener(new WindowAdapter(){public void windowClosing(WindowEvent e){if(app.safe())frame.dispose();}});
        frame.setContentPane(app);frame.pack();frame.setMinimumSize(new Dimension(910,600));frame.setLocationRelativeTo(null);frame.setVisible(true);app.box.requestFocusInWindow();
    }catch(Exception e){JOptionPane.showMessageDialog(null,e.toString());}});
 }
}
