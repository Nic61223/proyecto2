module verilang::AST


data Program = program(str identifier,list[ImportModule] imports, list[Component] components);
data ImportModule = importmodule( str identifier);
data Component = componentSpace(SpaceDef space)|componentVar(VarDef vardef)|componentOp(OperatorDef op)|componentExp(ExpressionDef expdef)|componentRule(RuleDef ruledef);
data SpaceDef = spacedef(str identifier, str identifier2)|spacedefsimple(str identifier);
data VarDef = vardef(list[Var] var);
data Var = var(str identifier, str identifier2);
data OperatorDef = operatordef(str identifier, Dominio dom, AttrItems atteritems)|operatordefsimple(str identifier,Dominio dom);
data Dominio = dominio(list[str] identifiers);
data ExpressionDef = expressiondef(QuantifierExp cuant, AttrItems atteritems)|expressiondefsimple(QuantifierExp exp);
data QuantifierExp = quantifierexp(Quantifier quantifier, str identifier,str identifier2, QuantifierExp cuantexp)|quantifierexpsimple(Expr exp);
data Quantifier = forall()|exists();
data Expr = exprBin(Expr left, BinOp op, Expr right)|exprUnary(UnOp op, Expr expr)|exprParen(Expr expr)|exprQuant(QuantifierExp qexp)|exprAtomic(AtomicExp aexp);
data AtomicExp = atomicexp(list[str] identifiers)|atomicexpsimple(Literal lit);
data RuleDef = ruledef(Rule rule,Rule rule2);
data Rule = rule(str identifier, list[Expr] exprns);
data AttrItems = atteritems(list[AttrItem] items);
data AttrItem = attritem(str identifier, Ex ex)|attritemsimple(str identifier);
data Ex = ex(Expr expr)|exident(str identifier);
data BinOp = add()|sub()|mul()|div()|pow()|mo()|lt()|gt()|gte()|lte()|nrq()|eq()|and()|or()|arrow()|equiv()|imp()|i();
data UnOp = neg();
data Literal = intliteral(str digits)|floatliteral(str digits)|charliteral(str char);