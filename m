Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374361;
	b=w/bYMjig0AFkFGjmOft1kSB5UlceX0j6QnaALiGHpOYA2+roiWKfXpPzT2KHnDek0Kty
	 ejSk+m9GwoJiV3fWeJQ+DT4+dmOXD6Kv7p5pULpxLYCYodhqdXXfjRYpSDmT1HQS72IzA
	 FHe4BwBEcKkhuW00LDAmMhbsakblSTLxHpy4VYyipbH4ihCOLtOTvTXVtvSe5l9ganKL5
	 I4PYrpc+prLQZBIAXwnEeMm+/jxmQCHck4UmCtrFDzdbtaUNlNMKQRXXNFKgacMJWhqTm
	 jPeHSgFlli4LdNFLHN0bjZS+H67otC7gw0dcHg1lZgRaoelRjlKVxZ0HSRqjEBpOfxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374361;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+530cR98HAsLdTsL5d+K5KHDMAtcr8+RbBPVedbAodU=;
	b=ox49D3XDHJ4FD0HyypLjY+9H+H2HYrcjJGRdbgifc54iemFySpLKAY1qAu5sW0oEZg93
	 PzJS9cZZaMWqlZ4MtocFPUteSdJWBN3E+yU1ZOO1kwJyDbZS32btAyW/sb9yGXFbU/bK3
	 19bkciyrTDyUX1jKHQIvEKVF4YFa90ch94KYeHYnNm/xDH02A5Bsjz6p/rKCvELfY2WAr
	 BMIZnA4uBU6WESy9q9nJQr3f0esORPAtow6n/lASs2e3DXVlRJ6DJgFStWxJ+6/Spa3r3
	 dIuvjonj0P5rMLV9DaRc8WV3d/tBnWy036jqbmGVoeCweD71qS6cGnPMj8XrFasmvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verbum.org;
	spf=pass smtp.mailfrom=verbum.org;
	dkim=pass header.d=verbum.org header.i=@verbum.org header.a=rsa-sha256 header.s=fm1 header.b=ZRSQRtNF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jr0bWmyG;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C4460A261B
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 22:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C4460A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verbum.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verbum.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verbum.org header.i=@verbum.org header.a=rsa-sha256 header.s=fm1 header.b=ZRSQRtNF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Jr0bWmyG
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.stl.internal (Postfix) with ESMTP id C25F81300624
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 17:39:20 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 17:39:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verbum.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797374356;
	 x=1797381556; bh=+530cR98HAsLdTsL5d+K5KHDMAtcr8+RbBPVedbAodU=; b=
	ZRSQRtNFRdJiSTaE+xXYcUZmvlmdUD3a7SpWjOwMUocJktCw40KyqRL1yZtsHtOt
	FU/w3LrtAR0BZ3g+BcknIzDcFTZl+MKgMXNN24kNUK/kTald3VJdTCW3nwPIyv2M
	wDWctWOfa9jOCMUjWQ+eQ0w77RplsNMo2+FJk/RoUCJSZwJiyz8/id4CRrIGBLnZ
	ZTEoY29n1jifV5tFCA6zdne6k2jAwHjHazlaRBtnXIV3XraG7qc8nev3CtstfLc7
	Iz4Mt9BVXf9nhj272CKkaIcCxzD3gHX5Q00vKTjbK2ES0Z0qGjhVxGD1Ktvr/1T3
	7pPIiVWO8AbSHMa1/Fazzg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797374356; x=
	1797381556; bh=+530cR98HAsLdTsL5d+K5KHDMAtcr8+RbBPVedbAodU=; b=J
	r0bWmyGoUEvQAHo2TOhA2NH055thb2Yu2edQpNgJAj0Uzo2GbAzp+z2JxbwqBuqk
	zCohf0d+GDol+UDlmeRycmm8YrQCgASUVabrL8Y1c6W9eDKfdcrPuH5x3s7wRgZf
	9D4gAPwRL5zfwzhseh7CNr6rlyGW+8q3RlcIHCGwEutfHSI/jCZXo7DgjYeaNAJx
	KsA7E2uGnZH8ad4KnXrJ8iUqDMEUaYYQ/lmM/ndOAGyv8entYWeMuWrMbSLYxuew
	QcZRzCKEv69YbicGvP9D5HWhlgZUE8Y81ItlZbb+uP9qm4n41cVPK0YsIvA/8I/c
	YU1Mnew0obe+pJLvXcauw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=verbum.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797374356; d=verbum.org;
	mf=PHdhbHRlcnNAdmVyYnVtLm9yZz4=;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:l2GY8ve703CDxpjK8LoJ3SOXKTHYLl+j8Htp2wScJBFFriN
	HLt5QqOt+MInHPlNMsl+P7rvCQF6DdUUqkF21tHw6spC2v/oITggTiwoi54p1I2L
	L/9K3WDeYR8W9mJfzU4jnKneeszWtMn535HjzE0Q3HyiWGSiqwnEhSCi2GJgNfYg
	dL8fKKhShVlp7XPjfUPOdJedt6QPA9y1ONgRBzHtcDP46DprJIhoIk+9rUJvStpk
	+vEqdu018X72aqnn6F3F2rVjm6+42MZI8GYSwAJ9Z20V60oAsGS5gnjwFsS/FVDy
	QxgtF7TtWn8lI6lJkNBLPk37lw2Yg44c+uoonnA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SzEUFsp3Pf5+Uq8e7coRhaTcUcFTnq0Ee4+X7jao70k=:SqnpQGcZrpINL95WLwNPXFHGnbgwesdz7h617gZPbLE=;
X-ME-Sender: <xms:k8Eha4_B0GhzuLlapYKlewWwLS7pw7m_YxJeFeqENV7Rv-CauLbs0A>
    <xme:k8Eha7i3K3zqZBJT0IB5O7Jh-NuVda5GlyhzS87NvaCfPCZwftQmR1hRzRn2K2fCf
    Uol3RDz8ndfmcdBYC_5_KnnxdOMG3lVXyAn8nDry6nb7m97euGh9Q>
X-ME-Proxy-Cause: dmFkZTE7aljwx1BjqsAS0liR/OnF+XSlEZAOVeoJ5V4tWfhnj/BWLtQWSBbZogGlKEaY7X
    zyRU2ahADeMNHCZ4Dy67kr0gcF4DGcyUq8PZ+dvDTim5BmCgzlOJiS1cybyGWVhUow5TxJ
    wRNc98nj30ub20RSWIgQK47/IUMIjvkEMoKHzWvFuQQyoVSquz/NjktJsdX/hGiKgmDSuF
    VJcJLch4lSoU7hM2uwSYTx1u95u931gMUq41nyTS4p0P0oqFrmY+6qdssBKG6aRJUc9jRi
    fVz+Q+zz5Gob+9YFkRuCyRZY0vtzS49OqhRGgvzyo6h17r9PL+SGk+ZnUv+k6u3ZzwaXjr
    g5/VzAc+17Fh1kMdkR64h8wBtNEYP5t3qW4ILo70aYHGPsBUx3gHWlqJ6BFYW/g/Prtkz+
    CTDL2yELO3We0uXtoa1Kan+bLZx4t02b2I+3hdNG5ec/dUTtJKh82qYsictFXANnlvayMN
    QLiJxm3gMhpP76eVLw6Oa+jhJ9tqPYOLQdbOPwFUeUEbR+F7rpSysLj9x4D+2jpMCPXJ6A
    r8DjjfGwTDwXi2GBDdK8A+wXtdMBlsd5eL8ZPgocOrxYm7t6eN2WUC3BCwCw0fpCH5CLhn
    vWWZI+5btwj+2WFx1IDLWXlpwyHNv72e/JVkVpBVkyZ7b9KwFER4XdGYowaQ
X-ME-Proxy: <xmx:k8Eha_Q1y_rppRUK28Eoz74mCwYYF2TgNYfjGYb5WS38vZTr_XHHtg>
    <xmx:k8EhazHV6EwJQLXCqQDuHSelrrBvlXCI0JjUibg0g5iO1ooUVcPtZg>
    <xmx:k8EhazgprBLLGrPhIfJVh4R_15oDZgv7NVN2_O2Eqg3kGJaefeA9gQ>
    <xmx:k8Eha7_yIqliV5RQO8TQgSIydpN3tz-dMbZ0ei66I7eVZla1WbXcOQ>
    <xmx:lMEha3TAqtk5uxI6NQFRO139gTWogWsV4sTeDX5yCLL91cJOS_kceslp>
Feedback-ID: ibe7c40e9:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 06EB9780070; Tue, 15 Dec 2026 17:39:15 -0500 (EST)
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
X-ThreadId: A5hSfy1xyA4-
Date: Tue, 15 Dec 2026 17:38:54 -0500
From: "Colin Walters" <walters@verbum.org>
To: "Josef Bacik" <josef@bacik.io>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Al Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Jeff Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi" <miklos@szeredi.hu>,
 "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>, "Greg KH" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>,
 "linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>,
 linux-api@vger.kernel.org,
 "LSM List" <linux-security-module@vger.kernel.org>, netdev@vger.kernel.org,
 io-uring@vger.kernel.org,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Message-Id: <71d875d8-029a-4300-901a-3b97e23ef32a@app.fastmail.com>
In-Reply-To: <1797349608.06d0fd44ccfeebdf@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <ayFabYutgXp3UohF@google.com> <1797349608.06d0fd44ccfeebdf@bacik.io>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On Tue, Dec 15, 2026, at 10:56 AM, Josef Bacik wrote:
> On Tue, Dec 15, 2026 at 04:19:09PM +0100, G=C3=BCnther Noack wrote:
>> I assume that "mode" is considered part of flags here?  (Might be wor=
th
>> mentioning)
>
> You can only change that by opening the file again, and that's what
> F_OFD_SEAL_REOPEN is for.
>
>> (a) Aspirationally, I wish it was possible for the child to seal the =
file even
>>     further for its own use case, without that affecting the parent's=
 use.
>>     (Dropping the things that you can do yourself feels generally lik=
e a good
>>     thing for sandboxing.)
>>
>> (b) How about programs that already do file descriptor sharing across=
 processes
>>     today?  Does that mean that they would now have a spooky sealing =
interaction
>>     that they would need to fix by adding SEAL_SEAL?
>
> Yeah, good point.  How about only letting the process that opened the =
file
> seal it, instead of everybody with the same uid?  Then a child can't b=
reak its
> parent's files anymore, and I can drop F_OFD_SEAL_SEAL.  For (a), it c=
an open
> the file again and seal that, unless it's a socket.
>
> I'd put an id for the process into struct cred, so f_cred says who ope=
ned the
> file, and struct file doesn't have to grow again.

How about "transferring ownership" during this operation of the fd to th=
e Linux kernel instead? The kernel verifies that it has the sole referen=
ce before applying the seals, returning -EBUSY otherwise. During the ope=
ration the fd would be temporarily invalid, but the number would remain =
reserved.

I can't imagine a use case where we need to support concurrent
operations on the fd while sealing is in progress. This avoids pid/owner=
 checks entirely right?

