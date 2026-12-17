Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521268;
	b=JspWRTBFK8+IQ33Utw9Ofm0QHjiziYt0QPiIMLFVrml8G+2Oot+BMXCE3R1U7gUQ1crj
	 dKX/Tmu42U9Znj9MctvZh4S9fpXy2MZ/+eQnMZEU+BRLXg7BVesyhXU/Tjf3f0LE6WWXG
	 shGyJrfJPWcKRkfZRWOolopaQJpTRXsltIgJCiR6LYiNx++zEfl0+t9dKuNJx+5gwwkfQ
	 8PIef/k0baExjEcIZBu+0jdvNQ7GMpyUs7RsCmgTfht0raXrll3mGPvC3BocBEqqJy/4X
	 z7hhkiXzAPZqyZB4FffLjcJoZl2YIZU7ClC0gzN8I961mOVp5Vo5acoAM8jElk6RO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521268;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=flgrzObLD/61CezWHdax5/ZwAdBBjbLEqFNXu0cI+EQ=;
	b=lPYkv4U8Uoi92uBkkggXttkk036nXUDCsazYaZ/eHLJkG4qcxtOq27CB3J1BizqxOMHb
	 JyzokHtcEmP+nBFWp33jT57FXyoMexQkLABBeDxXJAiX7jlnhC1bgvWw6GDyXbf3wRnSu
	 i5w4SN7rVmOXDNxLhUAJyRlC6G6VWRnwiDR8HH6TcB9Py+v6KP1pYLXLrQbMCrtMX7fwQ
	 9A3U7s03lfD/ZufXivOyyn7YNslvPpHEdhTO6FvD3E6K6QJoaAB8/c7tSzzDo5Du0bezo
	 004cnh8kR7R9e88AoLLlsbhkac8QI8lJ5F5Oys64b4VYe0+FbGbKY6cVTLwzNtfxevg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=cNTt94hI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PPJMMQnK;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D26B606A329
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 15:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D26B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=cNTt94hI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PPJMMQnK
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 85740130048B
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 10:27:47 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:27:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797521266;
	 x=1797524866; bh=flgrzObLD/61CezWHdax5/ZwAdBBjbLEqFNXu0cI+EQ=; b=
	cNTt94hIIBg6lnC+/rsIfjqBhvQSG1xXNng7+ydeRYDDc61HuTlFMJnmXuq3WyV7
	BRP8uUFKuxyfTkkcIu7AOhSSqAdjBToaiwfNJ1F21K9aaLuq0/xw4QteA/v+0Kg7
	pahv+BAGiBpCmVI1T/Jfj2Ktna1g3uu9kGli+H3LAQA0jvq00Tsd9ZFteBLXqyVI
	izGXw+siBbIf9OG21DgKL4piCd8L9U60M8j3z+bV5tgPgNKhALXsz64nrcBUNEA+
	jEI0J8XhLVQogex2x44vmFPPOXfQd5iH4E46D0JeDV8+Y36amB70KYubVovuyf80
	Zfa5380kcezF6YwtlmjrjQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797521266; x=
	1797524866; bh=flgrzObLD/61CezWHdax5/ZwAdBBjbLEqFNXu0cI+EQ=; b=P
	PJMMQnK9+PySL5d9KiNf+/r1NbO57Tyn8r+YEW0Ym+Fu/tbfcEDhbHYJ9puevDL+
	pvKE4m7Fp/jfO1DYML5uX0+Ln26UbRDkf6y01gIrBrymA4Se0RDGTvlj1zBYKE1S
	7t9Ekfyb7EoFeENq7Jl4f8zFpKDH0VYB7oANCAD27RacUtEpFrGsLYlbCY4ZaDNJ
	L8jH/fgixFR3R/sDG95Df1xVX/5CcnoQX0wUyFpT8jfYJNON1Lzhmq04tOGtVC7q
	dlvkOPpPPd6cxlnG6JTCEIYtJzIJFN8U1Rn0ePb2bFALWUadxLSC4Vtsp4hy8L/W
	VGYKrYDGjaqvax/MModQw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521266; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iK/8u7fUK80+JWh3i5PungXD3ZiFX+lhl8IIrul+qef5SKj
	TGGHw9b80+iDdJXQVqC2T9JAZ4nP4OXwqQEPph7ktZ+2W3tsr46PHxLtT2bt8fld
	S2U5LSw29aOJ4CW3YL8L3vkRGVz6KJYzey01RT9BK3Sm/nkkNu5pbBtihZeKmSda
	ae6Ykio5hl8l7PAa1Az+78zv4/ldL2PM3E0VpcMHpZfWB3/2A5DWboSJP/Q+FVaH
	Tb3rHoUufxE8Ua4xnKP7Eaj/lbHJ0kJfIyX4Gg5K90bnlKO32aiWBs8HBRGPP1ny
	Ds0lFSWpcjka3C15r340UB9aQKzmgb2QGPPeZCw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MtlzCJp1e8fPLsoZ5zgQ9n2wmmFn/50M4/6HuZRz+JI=:V1U/u2cbQgzSLQa+XAACeC2oYoxry1l0I0JUE5+cxug=;
X-ME-Sender: <xms:cv8ja4UjlnpFc9jKGnjrhhCBi7CHpNa5PDIvlp4k5K8DeHiU2zYO8Q>
    <xme:cv8ja3ZxAQZaN1WIeuMG2vrNpk7km3Fz7C-FHCbT4B0Tu3mJLT7NPicBJQuh7T3JJ
    RkjQYm-Z8Bz1ykdqw9rbtTQf7ou-OK9Me9FnHvfl4lbpuqqAE3RAR3Z>
X-ME-Proxy-Cause: dmFkZTEHN+GvA0nKCfkwpv4fllDAikR+eGmQHJHZw6sSWldYr3I8WN6dlAbcUX+z16A8W0
    N0oYVGWNb52tmfKXkzu7QDSBrsb4LcvRUqjs8goRnpqtHM+rRpbp/RRW1GEYR+abmHJd4K
    kYBmvxuPF9B2l35LI1XSCRLI02lv7AvCe+G+hytD48M7+uN+jCJToa26vgAokkzdMqq469
    /DVobjYa3AA52UYOtWYxb6tfQP36ybxrEEGsiNyPHujtSkdDMMG1kt34gJ0qVMLlDN/Vf8
    liAY1GLN488aDw0VhGAWAF/1uYADCQqq1/rvl/opaJfFbIyYTplC/UX7eMu8cHv7Mhr1Ht
    5mGWZpB1bsGOpSFHYk1brF3DvDUNfiTadhZCUh0Oxu1+0+QFnJe7I1NtyTzWDm9NgDUuaL
    xn6tvmsUcDIi0bFq2SHjvGkIfp4fxjro1pvoulLsWTCdy30wn4ZP/DQKjjWLdxgvbSzH2i
    9FLj5jlyEpWuKoJR1CAPypSEdEVmTnWMdI6QDvHee1dk+AN9/YhaVmCmzpNsYQbBvy84V1
    71y5nU7Nmla3+o75wotQteec2M2o2hHn2evYafoaB8XTTEvS+u2VTxExZvEMufb4S2BgqE
    J9rSzDo15dL5xsLQKHAsP7S8KEtmzjqmt+W8B4VZ0jaXPxYPObktAY1Xpl1g
X-ME-Proxy: <xmx:cv8jaw1y6gcXgltlzGyvRZ5UwSxkctp11FmBGAUxTnudGF2hWk11vw>
    <xmx:cv8ja2Bcdvq3cRFHf5WdqrtfPzk7k4svijsm9YU8rGvAVB-dNPWxrw>
    <xmx:cv8ja34L7HGQdpWKw5PV86LrGSNJ8FED4RivyHDOSlkTlFMzIaoGcw>
    <xmx:cv8ja_Icym6MEslIXSVqBpmG64T56GG2BmszssYCwzUj6oF2zbFJRg>
    <xmx:cv8ja5YI4RnnVt2W1qyQIwlFgjdxaNNaoUELEXBjfZSmsr6Me23uIImj>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DDAEAB6006E; Thu, 17 Dec 2026 10:27:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJGi-k0JECuJ
Date: Thu, 17 Dec 2026 10:27:25 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: "Micah Morton" <mortonm@chromium.org>, "Paul Moore" <paul@paul-moore.com>,
 "Alexander Mikhalitsyn" <alex@amutable.com>,
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <1797520657.2b5adf290519e3b8@bacik.io>
In-Reply-To: <ayMG6nruT+JAv70w@hallyn.com>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
 <ayMGEE8umU+y4T4s@hallyn.com> <ayMG6nruT+JAv70w@hallyn.com>
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026 at 03:47:22PM -0600, Serge E. Hallyn wrote:
> Actually is there an actual change in behavior here?  You are
> always converting to a uid in the init_user_ns, which should always
> be the same as __kuid_val().

No, it's the same today.  I should have said what it's for.

We have these helpers so that we don't have to audit all the users when we
change something about kuid_t.  And this prepares such a change: with isolated
user namespaces a container gets all the uids for itself, and doesn't need a
range of the host's.  kuid_t gets 64 bits for that, and the upper half says
which user namespace the uid is from.  So __kuid_val() doesn't fit in a %u
anymore, but from_kuid() still gives you the uid in the init_user_ns, if there
is one.

> In fact isn't there a patchset which special cases from_kuid(ns, x)
> to skip the map_id_up() and just return kuid_val when
> ns == &init_user_ns?

Yeah, [1].  With 64 bits that one needs a check of the upper half, but that's
only in from_kuid(), and not in everybody who prints a uid.

I can send a v2 with the reason in the commit message, if you want.

[1] https://lore.kernel.org/all/20261205095025.185272-1-liqiang01@kylinos.cn/

Thanks,

Josef
