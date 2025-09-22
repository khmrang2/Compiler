(*
왜 논리연산자가없어요?왜?
*)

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



class Stack inherits BoolLogic{
    top : Node;
    num : Int;
    -- 디버그용
    inout : IO <- new IO;
    
    init() : Stack{{
        num <- 0;
        self;
    }};

    -- insert : 무지성으로 일단 리스트에 넣음.
    push(n : Node) : SELF_TYPE{{
        if (num=0) then {
            top <- n;
        } else
        if (1<=num) then {
            top.link_back(n);
            n.link_front(top);
            top <- n; -- head 갱신
            -- head.back <- tail; 왜 이게 안되는걸까
        } else {
            self;
        } fi fi;
        num <- num+1;
        self;
        -- debug_print();
    }};

    top() : Node{
        top
    };

    pop() : Node{{
        if(num = 0) then {abort(); (new Node);} else num<-num-1 fi;
        let returnNode : Node in{
            returnNode <- top;
            top <- top.get_front();
            returnNode;
        };
    }};

    empty() : Bool{
        if(num=0) then true else false fi
    };

    get_num() : Int{
        num
    };
    -- 디버그용으로 리스트 출력하는 메소드
};


class Node{
    -- 런타임시 직접적으로 읽기/쓰기가 안되더람..
    value : Int;
    front : Node;
    back : Node;

    init(i : Int): Node{{
        value <- i;
        self;
    }};
    -- 노드의 값을 Int형태로 return.
    get_value() : Int {value};
    -- 노드 값 설정
    set_value(i:Int): SELF_TYPE{{value <- i; self;}};

    -- 노드 앞를 return
    get_front() : Node {front};
    -- 노드 뒤를 return
    get_back() : Node {back};

    -- 노드의 앞을 n으로 변경.
    link_front(n : Node) : SELF_TYPE{{
        front <- n; self;
    }};

    -- 노드의 뒤를 n으로 변경.
    link_back(n : Node) : SELF_TYPE{{
        back <- n; self;
    }};
};

class LinkedList inherits BoolLogic{
    head : Node;
    tail : Node;
    num : Int;
    -- 디버그용
    inout : IO <- new IO;
    
    init() : LinkedList{{
        num <- 0;
        self;
    }};

    -- insert : 무지성으로 일단 리스트에 넣음.

    -- issue#1 : .value하면 syntax에러가 남.. 왜지?
    -- -> get_value로 변경.. 클래스내부에서만 수정/읽기가 가능한감..
    -- issue#3 : 이거는 return이 따로 없어서 어떠한 expr이 끝나면 그걸 바로 return 해버림
    -- -> 그래서 여러 평문(시퀀스)로 이루어진 표현식(혹은 다수의 표현식)은 {}로 묶어버리셈
    -- issue#4 : 그래서 let in{}의 이 {}가 그 여러 시퀀스의 표현식의 시작느낌
    insert(n : Node) : SELF_TYPE{
        (let loc : Node <- head in{
            if (num=0) then {
                head <- n;
                tail <- n;
            } else
            if (num=1) then {
                tail <- n;
                -- head.back <- tail; 왜 이게 안되는걸까
                head.link_back(tail);
                tail.link_front(head);
            } else {
                tail.link_back(n);
                n.link_front(tail);
                tail <- n;
            } fi fi;
            num <- num+1;
            self;
            -- debug_print();
        })
    };

    sort() : SELF_TYPE{{
        bubblesort(true);
    }};

    reverse() : SELF_TYPE{{
        bubblesort(false);
    }};

    -- 버블정렬 : 링크건드리기귀찮으니까! 값만 바꿔주자.
    bubblesort(b : Bool) : SELF_TYPE{
        let i : Int <- 0,
            j : Int <- 0,
            temp : Int <- 0,
            cur : Node <- head 
        in{
            if (num < 2) then self else {  -- 조기 종료
                while(i < num-1) loop{
                    j <- 0;
                    cur <- head;

                    if b then{
                        while (j < num - 1 - i) loop{
                            if((cur.get_back()).get_value() < cur.get_value()) then{
                                temp <- cur.get_back().get_value();
                                cur.get_back().set_value(cur.get_value());
                                cur.set_value(temp);
                            }else {
                                0; -- 너는 대체[ 어떻게 처리를 해야할까 궁금하다 self는 뭔가 뭔가 뭔가인데.. else를 안써도  으아악
                            }fi;
                            cur <- cur.get_back(); -- 뒤로 함 옮겨주시고
                            j <- j+1;
                        } pool;
                        i <- i+1;
                    }else{
                        while (j < num - 1 - i) loop{
                            if(cur.get_value() < (cur.get_back()).get_value()) then{
                                temp <- cur.get_back().get_value();
                                cur.get_back().set_value(cur.get_value());
                                cur.set_value(temp);
                            }else {
                                0; -- 너는 대체[ 어떻게 처리를 해야할까 궁금하다 self는 뭔가 뭔가 뭔가인데.. else를 안써도으아악
                            }fi;
                            cur <- cur.get_back(); -- 뒤로 함 옮겨주시고
                            j <- j+1;
                        } pool;
                        i <- i+1;
                    }fi;
                    
                }pool;
                self;
            } fi;
        }
    };

    -- 디버그용으로 리스트 출력하는 메소드
    print(b: Bool) : SELF_TYPE{
        let cur : Node <- head in
        let i : Int <- 0 in
        {
            if(b) then inout.out_string("정방향 : ") else inout.out_string("역방향 : ") fi;
            -- inout.out_string(if (i<num) then "true" else "false" fi)
            while(and((i<num), (not isvoid cur))) loop{
                i <- i+1;
                inout.out_string(i2a(cur.get_value()).concat(" "));
                cur <- cur.get_back();
            }pool;
            inout.out_string("\n");
            self;
        }
    };

    -- at : 그냥 at 몇번째ㅔ 있는지 주는거
    at(i : Int) : Node{{
        if(and((i < num), (not i=0))) then { --  정상적인 리스트 요소를 넘지않는 요청
            let cur : Node <- head in
            let idx : Int <- 0 in{
                while(not idx = i) loop{
                    cur <- cur.get_back();
                    idx <- idx+1;
                }pool;
                cur;
            };
        } else {abort(); (new Node);} fi;
    }};
};

class Main inherits A2I{
    inout : IO <- new IO;
    nil : Node;
    dll : LinkedList;
    workingStack : Stack;

    main() : SELF_TYPE {{
        -- 0. 리스트 dll 객체 생성.
        dll <- (new LinkedList).init();
        workingStack <- (new Stack).init();

        -- 1. 양수 입력부 : 리스트에 입력할 노드 생성
        inout.out_string("양수를 입력하세요. (그 외의 경우 입력 종료)\n");
        let b : Bool <- true in
        let string: String in
        {
            -- 1-1. workingStack에 사용자 입력받은 노드들을 모두 생성.
            while b loop{
                string <- case inout.in_string() of
                        s : String => {let i : Int <- a2i(s) in {if(i <= 0) then b <- false else workingStack.push((new Node).init(i)) fi; "";};}; 
                        o : Object => {abort(); "";};
                    esac;
            }pool;
            -- 1-2. 노드들을 list에 삽입.
            while not workingStack.empty() loop{
                dll.insert(workingStack.pop());
            } pool;

            -- 1-3. 리스트 출력부
            inout.out_string("y:오름차순, n:내림차순 : ");
            string <- "";--버퍼?초기화
            string <- inout.in_string();

            if(string="y") then {
                dll.sort(); 
                dll.print(true);
                dll.reverse();
                dll.print(false);
            } else
            if(string="n") then {
                dll.reverse(); 
                dll.print(false);
                dll.sort();
                dll.print(true);
            } else self
            fi fi;
            self;
        };
    }};
};