Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527758;
	b=IqTpjVze6TtEu90e7gc3MnfCVsNaVn4xHjhsz0M4g7AC4cWiF8iar03Kr6gxTZfodwZK
	 uEYzFpKlzocZp/F9w2y0p90kP30oD5u8E2H73F5Qv7LySYVoV2RMarrHNEpWa0mE2fBNY
	 dGvffxues7HiUaZx2KX/rSyRPaWe/1LON4GosudGRvGho+JVVfeTpJAK8tx4t1tjhb1hh
	 OHQiP7JI0b2wu/OMvb6tPnLBirgjRDwfF7V4JQJtPLvRVYAkfkNj4Y29eKwEF+j+9Fj7H
	 XdLjz+RU44rcOhZcBFGl9i0KFDrgOtV7+O7x30xu25UsZgOdy7UIzIktYXvPGy8v2Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527758;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nnKxztRlAJJA+P30uFyBgn/QI7sj7pFHklZ/4767oLY=;
	b=i6Gx4i11sibJvmZ1M3XmMsvL39tn/6N1XvcRa5GQR3FcizLb67W6BK/8GiCgtwsW70/+
	 w25aAH1rQg4C0+ly78HfzlBLMxMzdlxzEOJcfKXRIuuD95A3EeknD9KnuuXwLnYIqBibF
	 rMKbmEfKmXhc172rVDwtE8+fs3xBztQ1oGtWztwBJFW+shnTpAvKUqlNy1R8sYc6AeSXF
	 CgG4fU3K9KC3v+XorkPiNE9CL5F7sweQy/S34AbiWm2yJn6fftHFM/lW09xcL56chhsY9
	 +BbI6+MX82XlkgqHkzYAAmBYLZBOzW/l57rP1U7QRq/abkbnVL4SkFoCGHqhP1mY/YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=hZeDyTNr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PQ+R6LDe;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE38D606A339
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE38D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=hZeDyTNr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PQ+R6LDe
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailflow.stl.internal (Postfix) with ESMTP id 4217E130027E
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 12:15:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Thu, 17 Dec 2026 12:15:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797527756; x=1797531356; bh=nnKxztRlAJ
	JA+P30uFyBgn/QI7sj7pFHklZ/4767oLY=; b=hZeDyTNrGsFjfLmdXuckOYBXsC
	O5VHRR2JfFIyF/KAsvfl/nrDcRBIbZVquWV4ton2NQclmsoDhaUN0hcXlWISaGYE
	EjINyrCkgLQR+zp7E337BI+gAQ3UyyMMNnPUoFaaNcCnoNVTYG58AobyUHw69p18
	VqGErvUfQKXIqHm3T1ysc1ImmHROrCOdePJkug8rOlE5y6W+4pQWGNV13oBZjqVd
	lLRP+YwiNGXk/+tu0IZtSK8oa+eBxosJ9ba+Rq/lde49uXY1jInm9oSui3EPJa+4
	Kgtq2pXX/c0iTmSbrekB/lT4WOJQPPkcbWKnx1y1MslAyoHl8s/+5nfNJnFg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797527756; x=1797531356; bh=nnKxztRlAJJA+P30uFyBgn/QI7sj7pFHklZ
	/4767oLY=; b=PQ+R6LDejnWYMkAMnFCJ4ZexXeq+wlMjGYNeYAOGrhurcYYAT7Y
	ONWNFMmaL5a4YynkQuhErTundVDj7hj5en8ASAJ+GPpfiNP7L64ns0CZzpki5br4
	dRIEdcLLYisTwgWWtCH/fReJH72NihKtWXiKna8ynLfeCsdIKyhMIgVH8KwCWkaG
	yc4o9ce+40nyWIgxePgJAPUnR7HuKzgZOw+Pepnh9/Rz8e97DYm2pfPuuHPuGriV
	oda5tRWQs7388Mz8cE1Tsaoeq6ob4okvfGW+HRg7iXEG0jZ1IwPdF2GGmn6UUag/
	KkSQDsbN4w1fAruDb2CSA2BMNBgd97V+/UA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797527756; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:heqng16OLVUzwOsbrhuqfZ03sI/ZKicMg0fM9iftx4sqgB3
	bXln4A9DdT3076A7+vCKe4QNBvGXdK639ZzavyhCJWB0JlQMx04N1iQracV0wwG3
	lFfs19l1WDBzK4sMwVdRpkh1mDKGTmcaHQWbsbDBrWmm3ux78o5L6oW6P42Z4cUS
	CDPRPeE/Ona+GHNRFMHjXd+qWACSQMMaZSfxkLWIelURN2kfYgrpINGzIASg9tcl
	ztKRxZQqa4QLh/9Z2aHsEUawmGxhdjmEvE6fPtY9QtBZTIEIl3P0jzf6uV/Lafk+
	yNOzza+w7koaCb4zonax2E4E9YuffC/rN9XJaBw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mBU2uI9exAwqeRYtoUIfdG/sOHgV1kYcUUtRR76i9dU=:nnKxztRlAJJA+P30uFyBgn/QI7sj7pFHklZ/4767oLY=;
X-ME-Sender: <xms:yxgkawULIw1tYOdjtwH4yH4SEYX4MdtyxWgueqOmAZcaobJXu3GOlQ>
    <xme:yxgkawktJnOa_qic16bwDwoyjg6OtC8nZMZD32EquC6Tdo3gV4UtPz2P0TOj5WYrh
    1sWCAlv_bRRxVrx4U3zq-ljTr0gEIihZXToKyxB4i9BCQ4bk_lphgU5>
X-ME-Received: <xmr:yxgka2mTxig4B69ukYFdWqVc17FqZ7jG5uerSVyzp2UrBExqzIby6kosU3KUis4hVIrqeFm8>
X-ME-Proxy-Cause: dmFkZTFYaYxB+479RCzMVed0xBCrG75+tiAfPve+tOBOuKrU59xSOmF8OWKMOuYVeukwd8
    kWeNFWhMzlej3pPrdrYPWe1REa+YfOyYTKJfIdbRVPuL+fF1OqE7vt2yE/AG+XCNa9IlLu
    Gb2lhMwtFtJ6Z70eAtQpBPIPDP2eWwU92DPQMDHNpYvuarIcKefrABYxV+9ugwo5aQcNpZ
    PphwSO+dMJhxUDGLMXHDQJnElybde8G8OBFmBgM3PakcleNUcSh49A8tKH6NcYb8B5x589
    4vUVlIMiC+WoVLKJOmk9Kmt5kcheXrQ4E0HhXdsmWlpQaBbWm6BaoeUwoq6oUKUEL8l8n9
    ik8BRDsZAArR+B8p2EosydQ3ac5h8dhDNidet1qmnkEgg1XTX/zPkUquP54yNvUHWigFRi
    ax1seRoHPSwNCsTLvFlsys7df3hBnSDMvvpI6YEcFOOdIJvEZ6eTSUNUIN3/ceNz0iUXu0
    yubJ1OF7Sn70aPMpu/mpN0agIMadYIaNirW0kPgEiwr57SEtrtCb52+/NQRed43VOx6zc0
    AYqCqgjb8DZvXT+pdVZOourC9Ua1cgGwlnjUD+p7ewQkxVmMM9pTD/unprByopsraZ0ynT
    ncSWLCmqeyCbFbRz69Y2j6rKdLZOJisBDboEV9iEt5ON5BgK2hd8xyzabowQ
X-ME-Proxy: <xmx:yxgkawb6fOpYThoOEL0CrxsHrpcL0UpwD0Q3YPE0DfePngpkesBkEg>
    <xmx:yxgka4StfVgE0lzENkj3B6jfqsSRhsIuHMcCbb6pBmMkS2J40WTr6g>
    <xmx:yxgka6supBKVOnYVUJy1m8ARv58FJqU0yDgljVFcRM3mWZaE2f8ikA>
    <xmx:yxgka6Gw-UIm94Bsj_J-pSaVuxlO5ND3imVgoEJeJLIIJhfHpqCN8A>
    <xmx:zBgka7amzLyzR-_cSudelhXHlNkEBNhKA521Y2tQXDZw--OC3n6kTf8o>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 12:15:54 -0500 (EST)
Date: Thu, 17 Dec 2026 12:15:54 -0500
From: Josef Bacik <josef@bacik.io>
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Micah Morton <mortonm@chromium.org>, Paul Moore <paul@paul-moore.com>, 
	Alexander Mikhalitsyn <alex@amutable.com>, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mimi Zohar <zohar@linux.ibm.com>, 
	Christian Brauner <christian@brauner.io>
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Message-ID: <1797527289.bdf261c5d0c570de@bacik.io>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
 <ayMGEE8umU+y4T4s@hallyn.com>
 <ayMG6nruT+JAv70w@hallyn.com>
 <1797520657.2b5adf290519e3b8@bacik.io>
 <ayQO+N8BCxSszTEG@hallyn.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayQO+N8BCxSszTEG@hallyn.com>

On Thu, Dec 17, 2026 at 10:34:00AM -0600, Serge E. Hallyn wrote:
> Is there a mailing list or git tree where the changes for 'isolated user
> namespaces' have been posted for review?

Not yet, Alex is still working on them, they're a required pre-requisite
to the cells work. You'll for sure be cc'ed on it when he sends it out.
We were hoping to get it out before the holidays but there's weird
corner cases that we need to get nailed down, so it may not be until
after the holidays. Getting these random silly fixes out first helps
keep that series limited to just the feature and not all this prep work
+ the feature. Thanks,

Josef
