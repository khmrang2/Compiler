(*
	(*
		주석은 (*과 *)의 쌍으로 이뤄져야 하며,
		열리 개수와 닫힌 개수가 동일해야 한다.
	*)
*)
--
Class Main inheritS IO {
    main(a : Int, b : Int) : SELF_TYPE {
	(let c, a, b : Int <- 0 in
		IO.out_string(c, a, b)
	)
    };
};
-- 한줄 주석은 코드의 마지막 라인에 있어도 올바르게 처리되어야 한다.
