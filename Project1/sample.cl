(*
	(*
		주석은 (*과 *)의 쌍으로 이뤄져야 하며,
		열리 개수와 닫힌 개수가 동일해야 한다.
	*)
			*)
(* 이거ㅏ 주석으로 먹니? *)
123.23
.23
12.
123.1

(*근데 이거는 왜되지?*)
--
-- "(*흐힣 히헿ㅎ\"ㅎㅎㅎ\
-- ㅎㅎㅎ --  헤헿ㅇㅎ잏잉ㅎ ㅇㅎ오\"호홍ㅎ*)\n"
-- "응응\n흐힣ㅎ" -- "주석주석"
-- 한줄 주석은 코드의 마지막 라인에 있어도 올바르게 처리되어야 한다.
Class Complex{
	x : Int;
	y : Int;

	init(a : Int, b : Int) : Complex {
		{
			x <- a;
			y <- b;
			self;
		}
	};

	reflect_X() : Complex {
		(new Complex).init(x, y)
	};

	reflect_Y() : Complex {
		(new Complex).init(y, x)
	};

	reflect_0() : Complex {
		(new Complex).init(1, 1)
	};

	equal(a : Complex) : Bool {
		if (x = 1) then
			if (y = 1) then
				tRUE
			else
				false
			fi
		else
			false
		fi
	};

};

Class Complex_situ{

};

Class Main inheritS IO {
    main() : SELF_TYPE {
	(let c : Complex <- (new Complex).init(1, 1) in
	    {
	        -- trivially equal (see CoolAid)
	        If c.reflect_X() = c.reflect_0()
	        then out_string("passed\n")
	        ELSE {out_string("fail\ed\n"); (new Complex_situ);}
	        fi;
		-- equal
	        if c.reflect_X().reflect_Y().equal(c.reflect_0())
	        then out_string("passed\n")
	        else out_string("스트링 출력은 \"와 같은 탈출문자를 올바르게 처리해야 한다.")
	        fi;
	    }
	)
    };
};
-- 한줄 주석은 코드의 마지막 라인에 있어도 올바르게 처리되어야 한다.