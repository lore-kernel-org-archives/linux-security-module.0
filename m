Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.212.36.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697080;
	b=VVDqdHKI+Te56z0myovLBwEB8Wzg/viIr6INBGGzJM/YVkMcQmLxIGzW3etBO2oZmcH/
	 W/lldajCmA2l5lzbcZLoEdBSHKTKEmUbGaQIJzhXRlYLn5RCEg/43iBT35zmpRaqPqs2D
	 y+qV6r+5/ZQi2frGYW+nym53TJg8WZY5EhblkIwL3s+Pa7vpOX7XpYaygS8xfN0m1ksXt
	 z5ZVsR0PR+JOVyPl9PtzzkLeDAAPPsgwc4sPI6C4fuUJewxR9u8tQarmZySwp9cuYYUHK
	 ldeDmONLkU9cJ1ur3E1ng3zYPOHPBI3gYfmLYli+t980J2+nmcc092miwF68WaaRMtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697080;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=O4ZxnyKENWAPGCmx8R2v5Tcw2oXq9NaK2EtJ9B9aDDI=;
	b=FpNJz9yuJzdImTrRDUSweK+n3Tu8fpzmcgPP88IH77rqMAKedC+b30PG7XHg0HM4kfve
	 /GnkvE2gGc8qYI+WPWAtus423OZ03SSu1CJ4reYiPRyf4p7dhhn8j5pNo0PaNweJMe7To
	 1BD+/iiyIn72dgtl3uVSUzz6k6AvqqEFi1YCH0j+RX0CCIGkpU7SKQmMAIIt554scmOMr
	 DGmekpUE6mG1c+2fWJP+IrM0WqWQzL8GsX6jGpFiqdWV82tNUHiTBCnKxDEL3lLdolI4S
	 0oGs01EruZcpROp3hLCmLCFoF/Kwo/JQma+AcpytoI79STqLslLWQVHvkIm5YDOhdrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-pet-hotel.jp;
	spf=pass smtp.mailfrom=blh4s.28078.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=JyeyMNjm;
	arc=none smtp.remote-ip=49.212.36.116
Received: from blh4s.28078.manager.combzmail.jp (blh4s.28078.manager.combzmail.jp [49.212.36.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA02606A31D
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 02:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA02606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-pet-hotel.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.28078.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=JyeyMNjm
Received: by blh4s.28078.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jk2ym2DDfz1P; Tue,  8 Dec 2026 02:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796696597; x=1796725397;
 bh=O4ZxnyKENWAPGCmx8R2v5Tcw2oXq9NaK2EtJ9B9aDDI=;
 b=JyeyMNjmWOv1bEHee3NiqDFfSp3wRqO53oMVIN/cicrnSbK4Ayp6Eb22j6KXLN4PdqCbED5nL
 oFVGpEEbvrotPm07YxZGviELyIY/V0w8iXCLGUBQVbvZaCRvqv9F4mLEfFnNBjopHBbardWnFul
 i6t5sO5F6mQ+r+989pGzi2Wpg3ymBxdKD2Mnl8BqrGm0zjz+OSabPlDUPi2TOIGzE/DG+mgHoaU
 +v9NiYNoBnoy/Vk7ybIiz9OtufZKZ73WKz08y+FbEh4LEl5sQTpPbyZ4dfrRKSnymnBl4Gt2mwg
 gtgk2JQeJllJIM127caSXKZS+NI5DFslrKmiKiRrHLbw==
Content-Transfer-Encoding: base64
X-Listid: Publication-49309f1b3b704ad3915eddd928cd8b34
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 51fu89334n7dc6254897c7fc823a2913a13xe47cee05c5cai998dcadl-07642c0836de
From: =?UTF-8?B?5pel5pys44Oa44OD44OI44Ob44OG44Or5Y2U5Lya?=
 <info@j-pet-hotel.jp>
To: linux-security-module@vger.kernel.org
Subject: =?UTF-8?B?44Oa44OD44OI44Ob44OG44Or44Gu5paw6KaP44Kq?=
 =?UTF-8?B?44O844OK44O85Yuf6ZuG?=
Message-ID: <QIjefnSJ5OubbIO4lL1i5-1796696540251@j-pet-hotel.jp>
Date: Tue, 08 Dec 2026 02:22:20 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgArjgIDlnLDln5/jgafmhJvniqzjgpLlronlv4PjgZfjgabpoJDjgZHjgonjgozjgosK
44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw5LqL5qWt44KS5aeL44KB44G+
44Gb44KT44GL44CCCuOAgArjgIAK44CA4pag44CA44OV44Op44Oz44OB44Oj44Kk44K644K344K5
44OG44Og6Kqs5piO5Lya44CA4pagCuOAgArjgIDjgIDjgIDmhJvniqzlrrbjga7jgqrjg7zjg4rj
g7zlpJrmlbDvvIEK44CA44CA44CA44Oa44OD44OI44Ob44OG44Or44O744OI44Oq44Of44Oz44Kw
44K144Ot44OzIOKAnE9ORSBMVUtF4oCdCuOAgOOAgOOAgOKAu+e1jOmok+OChOizh+agvOOBjOeE
oeOBj+OBpuOCguWni+OCgeOCieOCjOOBvuOBmQrjgIAK44CA4pag44CA6ZaL5YKs5pa55byPCuOA
gOOAgOOAgOOCquODs+ODqeOCpOODs++8iOeUs+i+vOW+jOOBq+WPguWKoOaWueazleOCkuOBlOah
iOWGhe+8iQrjgIAK44CA4pag44CA5pel56iLCuOAgOOAgOOAgDEy5pyINOaXpe+8iOmHke+8iTEx
OjAwLTEyOjAwCuOAgOOAgOOAgDEy5pyIOeaXpe+8iOawtO+8iTExOjAwLTEyOjAwCuOAgOOAgOOA
gDEy5pyIOeaXpe+8iOawtO+8iTEzOjAwLTE0OjAwCgrjgIDilqDjgIDlrprlk6EK44CA44CA44CA
5ZCE5ZueIOmZkOWumjXlkI0K44CACuOAgOKWoOOAgOOBlOimluiBtOODu+ips+e0sOOBr+OBk+OB
oeOCiQrjgIDjgIDjgIBodHRwczovL29uZWx1a2UtZmMtd2ViaW5hci5qcC9scC8K44CACuOAgArj
gIDjgYrkuJboqbHjgavjgarjgorjgb7jgZnjgIIK44CACuOAgOODmuODg+ODiOODm+ODhuODq+OD
u+ODiOODquODn+ODs+OCsOOCteODreODs+OBrgrjgIDjg5Xjg6njg4Hjg6PjgqTjgrroqqzmmI7k
vJrjga7jgZTmoYjlhoXjgafjgZTjgZbjgYTjgb7jgZnjgIIKCuOAgOODmuODg+ODiOODm+ODhuOD
q+OBqOODiOODquODn+ODs+OCsOOCteODvOODk+OCueOCkuaPkOS+m+OBmeOCiwrjgIBPTkUgTFVL
Re+8iOODr+ODs+ODq+ODvOOCr++8iQrjgIAK44CA44Ov44Oz44Gh44KD44KT44GM5aW944GN44GZ
44GO44KL5Ym15qWt6ICF44GMCuOAgOODmuODg+ODiOODm+ODhuODq+OBq+mgkOOBkeOBn+OBqOOB
jeOBq+aEn+OBmOOBnwrjgIDkuI3lronjgoTmgJ3jgaPjgZ/jgZPjgajjgpLmlr3oqK3jgaXjgY/j
gorjgavmtLvjgYvjgZfjgabjgYTjgb7jgZnjgIIK44CACuOAgArjgIDkvovjgYjjgbDjg6/jg7Pj
gaHjgoPjgpPjgYzms4rjgb7jgovjgajjgY3jgavjgIHlsJHjgZfjgafjgoIK44CA5bqD44GP44CB
5b+D5Zyw44KI44GP6YGO44GU44GX44Gm5qyy44GX44GE44Go44GE44GG5oCd44GE44GL44KJCuOA
gOmJhOOBruOCsuODvOOCuOOBp+OBr+OBquOBj+OCquODvOODgOODvOOBp+iBt+S6uuOBleOCk+OB
qwrjgIDjgIzjgYrpg6jlsYvjgI3jgpLkvZzjgaPjgabjgYTjgZ/jgaDjgYTjgabjgYTjgb7jgZnj
gIIK44CACuOAgOOBneOBhuOBl+OBn+aEm+eKrOWutuebrue3muOBruOBjeOCgee0sOOBi+OBhOOC
teODvOODk+OCueOBjOaUr+aMgeOBleOCjArjgIDliKnnlKjjgZfjgZ/mlrnjga/pq5jjgYTnorrn
jofjgafjg6rjg5Tjg7zjg4jjgZfjgabjgY/jgozjgb7jgZnjgIIK44CACuOAgArjgIDml6XmnKzj
gafjga/jgYTjgb7jgoTjgIw45LiW5biv44GrMeS4luW4r+OAjeOBjOODmuODg+ODiOOCkumjvOOB
huOBvuOBp+OBqwrjgIDlopfjgYjjgabjgY3jgb7jgZfjgZ/jgYzjgIHjg5rjg4Pjg4jjg5vjg4bj
g6vjga/jgb7jgaDjgb7jgaDlupfoiJfmlbDjgYwK44CA6Laz44KK44Gm44GE44Gq44GE44Gf44KB
44CB5LuK5b6M44KC5oiQ6ZW344GM5pyf5b6F44Gn44GN44G+44GZ44CCCuOAgArjgIAK44CA44GT
44GT44G+44Gn44GT44Gu5paH56ug44KS6Kqt44G+44KM44Gf44Go44GE44GG44GT44Go44Gv44CB
CuOAgOOBguOBquOBn+OCguODr+ODs+OBoeOCg+OCk+OBjOWkp+WlveOBjeOBquOBruOBp+OBr+OB
quOBhOOBp+OBl+OCh+OBhuOBi+OAggrjgIAK44CA44Ov44Oz44Or44O844Kv44GuRkPjgqrjg7zj
g4rjg7zmp5jjgoLmhJvniqzlrrbjgYzlpJrjgY/jgIHkuK3jgavjga8K44CA44GU6Ieq6Lqr44GM
5Yip55So6ICF44Gg44Gj44Gf44CB44Go44GE44GG5pa544KC44GE44KJ44Gj44GX44KD44GE44G+
44GZ44CCCuOAgArjgIDoqqzmmI7kvJrjgavjgaboqbPjgZfjgYTjg5Pjgrjjg43jgrnjg6Ljg4fj
g6vjgpLjgYrkvJ3jgYjjgZfjgb7jgZnjga7jgafjgIEK44CA5paw6KaP5LqL5qWt44KS5o6i44GX
44Gm44GE44KL5oSb54qs5a6244Gu57WM5Za26ICF5qeY44GvCuOAgOOBk+OBruapn+S8muOBq+OB
nOOBsuOBlOWPguWKoOOBj+OBoOOBleOBhOOAggrjgIAK44CA5Zyw5Z+f44Gu44Oa44OD44OI44Op
44Kk44OV44KS6LGK44GL44Gr44GX44CB5oSb54qs44GM5a6J5b+D44GX44GmCuOAgOmBjuOBlOOB
m+OCi+epuumWk+OCkuS4gOe3kuOBq+OBpOOBj+OBo+OBpuOBhOOBjeOBvuOBl+OCh+OBhuOAggrj
gIAK44CACuOAgOKWoOOAgOODleODqeODs+ODgeODo+OCpOOCuuOCt+OCueODhuODoOiqrOaYjuS8
muOAgOKWoArjgIAK44CA44CA44CA5oSb54qs5a6244Gu44Kq44O844OK44O85aSa5pWw77yBCuOA
gOOAgOOAgOODmuODg+ODiOODm+ODhuODq+ODu+ODiOODquODn+ODs+OCsOOCteODreODswrjgIDj
gIDjgIDigJxPTkUgTFVLRe+8iOODr+ODs+ODq+ODvOOCr++8ieKAnQrjgIAK44CA4pag44CA44GU
6KaW6IG044Gv44GT44Gh44KJCuOAgOOAgOOAgGh0dHBzOi8vb25lbHVrZS1mYy13ZWJpbmFyLmpw
L2xwLwrjgIAKKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioK5pys44Oh44O844Or44Gu44GU5LiN6KaB44Gq5pa544Gr
44Gv5aSn5aSJ44GU6L+35oOR44KS44GK44GL44GR44GE44Gf44GX44G+44GX44Gf44CCCuOBiuaJ
i+aVsOOBiuaOm+OBkeOBl+OBvuOBmeOBjOOAgeODoeODvOODq+S4jeimgeOBruOBiuaJi+e2muOB
jeOBrwrkuIvoqJhVUkzjgojjgorjgYrpoZjjgYTjgYTjgZ/jgZfjgb7jgZnjgIIKPOODoeODvOOD
q+WBnOatouODleOCqeODvOODoD4K44CAaHR0cHM6Ly9vbmVsdWtlLWZjLXdlYmluYXIuanAvbWFp
bC8KKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioK5pel5pys44Oa44OD44OI44Ob44OG44Or5Y2U5Lya5qCq5byP5Lya
56S+CuaEm+efpeecjOWQjeWPpOWxi+W4guWNg+eoruWMuuWGheWxsTPkuIHnm645LTIzIDNGClRF
TDowNTItNzg0LTg0MTYKKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioK
