class BoolLogic inherits A2I{
    and(a : Bool, b: Bool) : Bool{
        if(a) then{
            if(b) then true else false fi;
        }else false fi
    };

    or(a: Bool, b: Bool) : Bool{{
        if(a) then if(b) then true else true fi else 
        if(b) then true else false
        fi fi;
    }};
};
(*
   The class A2I provides integer-to-string and string-to-integer
conversion routines.  To use these routines, either inherit them
in the class where needed, have a dummy variable bound to
something of type A2I, or simpl write (new A2I).method(argument).
*)


(*
   c2i   Converts a 1-character string to an integer.  Aborts
         if the string is not "0" through "9"
*)
class A2I {

    c2i(char : String) : Int {
        if char = "0" then 0 else
        if char = "1" then 1 else
        if char = "2" then 2 else
        if char = "3" then 3 else
        if char = "4" then 4 else
        if char = "5" then 5 else
        if char = "6" then 6 else
        if char = "7" then 7 else
        if char = "8" then 8 else
        if char = "9" then 9 else
        { abort(); 0; }  -- the 0 is needed to satisfy the typchecker
        fi fi fi fi fi fi fi fi fi fi
    };

   -- i2c is the inverse of c2i.
    i2c(i : Int) : String {
        if i = 0 then "0" else
        if i = 1 then "1" else
        if i = 2 then "2" else
        if i = 3 then "3" else
        if i = 4 then "4" else
        if i = 5 then "5" else
        if i = 6 then "6" else
        if i = 7 then "7" else
        if i = 8 then "8" else
        if i = 9 then "9" else
        { abort(); ""; }  -- the "" is needed to satisfy the typchecker
            fi fi fi fi fi fi fi fi fi fi
    };


   (*a2i converts an ASCII string into an integer.  The empty string
is converted to 0.  Signed and unsigned strings are handled.  The
method aborts if the string does not represent an integer.  Very
long strings of digits produce strange answers because of arithmetic 
overflow. *)


    a2i(s : String) : Int {
        if s.length() = 0 then 0 else
	    if s.substr(0,1) = "-" then ~a2i_aux(s.substr(1,s.length()-1)) else
        if s.substr(0,1) = "+" then a2i_aux(s.substr(1,s.length()-1)) else
           a2i_aux(s)
        fi fi fi
    };

(*
  a2i_aux converts the usigned portion of the string.  As a programming
example, this method is written iteratively.
*)
    a2i_aux(s : String) : Int {
	    (let int : Int <- 0 in	
           {	
               (let j : Int <- s.length() in
	          (let i : Int <- 0 in
		    while i < j loop
			{
			    int <- int * 10 + c2i(s.substr(i,1));
			    i <- i + 1;
			}
		    pool
		  )
	       );
              int;
	    }
        )
    };

(*
    i2a converts an integer to a string.  Positive and negative 
numbers are handled correctly.  
*)
    i2a(i : Int) : String {
	    if i = 0 then "0" else 
        if 0 < i then i2a_aux(i) else
          "-".concat(i2a_aux(i * ~1)) 
        fi fi
    };
	
(*
    i2a_aux is an example using recursion.
*)		
    i2a_aux(i : Int) : String {
        if i = 0 then "" else 
	    (let next : Int <- i / 10 in
		i2a_aux(next).concat(i2c(i - next * 10))
	    )
        fi
    };
};

class Node inherits BoolLogic{
    value : Int <- 0;
    
    left : Node;
    right : Node;
    
    init(i : Int) : Node{{
        value <- i; 
        self;
    }};

    get_value():Int{
        value
    };
    get_left():Node{
        left
    };
    get_right():Node{
        right
    };

    isLeaf() : Bool{
        if(and((isvoid left), (isvoid right))) then true else false fi
    };
    setLeft(n : Node) : Node{{
        left <- n;
    }};
    setRight(n : Node) : Node{{
        right <- n;
    }};

};

class BinaryTree inherits BoolLogic{
    root : Node;
    num : Int;
    inout : IO <- new IO;


    init() : BinaryTree{{
        num <- 0;
        self;
    }};

    (* insert
    값을 넣으면 알아서 노드 만들고,
    값비교 -> 자식여부 -> set or 더욱 탐색의 과정을 거친다.
    *)
    insert(i : Int): Node{{
        let cur : Node <- root,
            n : Node,
            flag : Bool <- true 
        in{
            n <- (new Node).init(i);
            if(num=0) then{
                flag <- false;
                root <- n;
            } else{
                while(flag) loop{
                    -- 값비교 -> 자식있음? -> 더탐색 or set.
                    if(cur.get_value() <= n.get_value()) then{
                        if(isvoid cur.get_right()) then{
                            cur.setRight(n);
                            flag <- false;
                        }else{cur <- cur.get_right();}fi;
                    }else{
                        if(isvoid cur.get_left()) then{
                            cur.setLeft(n);
                            flag <- false;
                        }else{cur <- cur.get_left();}fi;
                    }fi;
                }pool;
            }fi;
            num <- num+1;
            n;
        };
    }};

    delete(): SELF_TYPE{{
        self;
    }};

    root(): Node{
        root
    };

    getNum(): Int{
        num
    };

    search(i: Int): Bool {{
        let cur: Node <- root,
            found: Bool <- false
        in {
            while(and(not found, not isvoid cur)) loop{
                if (i = cur.get_value()) then{
                    found <- true;
                }else
                if (i < cur.get_value()) then{
                    cur <- cur.get_left();
                }
                else{
                    cur <- cur.get_right();
                }fi fi ;
            }pool;
            found;
        };
    }};
    
    -- 그냥 트리 잘 있는지 확인하는 용도.
    print(): SELF_TYPE{{
        inorder_print(root);
        inout.out_string("\n");
        self;
    }};

    -- 이방식이 나을듯. inorder print이다.
    inorder_print(n: Node): SELF_TYPE{{
        if(not isvoid n.get_left()) then{
            inorder_print(n.get_left());
        } else{
            self;
        }fi;

        inout.out_string(i2a(n.get_value()).concat(" - "));
        
        if(not isvoid n.get_right()) then{
            -- inout.out_string("have right son\n");
            inorder_print(n.get_right());
        } else{
            -- inout.out_string("no more right.\n");
            self;
        }fi;
        self;
    }};
};

-- 1. 삽입할때 균형(노드 자체의 개수/2 < left개수)면 흐음
-- 근데 이러면 노드 자체의 left가몇개인지는 그건 뭐 childofSon하면 될듯.
-- 노드가 내 자식이 몇명인진 알아야지.
-- 암튼 삽입할때 균형이 "만ㅇ히(2)" 어긋나있으면
-- 이진트리를 재구성하는 eval함수가 있어야함. : pivot값 재구성
(* 방식을 하나의 값을 저장하는 리스트를 두자.
거기서 리스트에서 뭐 sort가 된다. 그 후 중간노드를 가져와서 -> at도 필요하겠구먼
재구성하자..
*)



class Main inherits BoolLogic{
    bt : BinaryTree;
    inout : IO <- new IO;

    main() : SELF_TYPE {{
        -- 0. 리스트 dll 객체 생성.
        bt <- (new BinaryTree).init();

        -- 1. 양수 입력부 : 입력할 노드 생성
        inout.out_string("양수를 입력하세요. (그 외의 경우 입력 종료)\n");
        let b : Bool <- true in
        let string: String in
        {
            -- 1-1. 사용자 입력받은 노드들을 모두 생성.
            while b loop{
                string <- case inout.in_string() of
                        s : String => {let i : Int <- a2i(s) in {if(i <= 0) then b <- false else bt.insert(i) fi; "";};}; 
                        o : Object => {abort(); "";};
                    esac;
            }pool;

            -- bt.print();

            -- 1-2. 검색하자.
            inout.out_string("검색할 숫자를 입력하세요.\n-> ");
            inout.out_string(if(bt.search(a2i(inout.in_string()))) then "발견하였습니다!" else "해당 숫자가 없습니다." fi);
            self;
        };
    }};
};
