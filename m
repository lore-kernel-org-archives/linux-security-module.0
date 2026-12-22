Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974796;
	b=y6nYXe6XoDpS22GWQZe+DvUjF4asWSH320aHxy/lQoefjIeXQPwA1RbsOTIlrFN74s7T
	 565MQ/ipH2H6lnj1kAkqDQysvjmbvylqVOBpY+OHnqlRCBktkwkiFoSYSUlpADWP/eMfz
	 FDtpbS/zrUcKESzUmCSF4zk4GoxcLTx3sipPnRyszeuygnHnfOYcbG7+V86ZOC07auvcN
	 RZh0t65iDK5GAwxqYWcXOzF53RvgiL/NNERam5rUke2Y/YPfnK8FREC4p/heQQy71J0yP
	 M517KdRpVgxzi3hjmaypF5xCntRy9ZK1QM8ywO4by426z9lEdPehGmNpTHmcHrRqDYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974796;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rhM1CSmcV9LjMwhHPskgPVcWCAjuip1HoY64u0MG/g4=;
	b=Jn1XANtIthh0nB7Fku0Yh3PL2Ii4ZOnp19XQWQuN4oK5IQ79lHw32U2EmcvYNDFfAbuk
	 5Ooa9DZTVxG6k0gXlBlXKI5Hot0f7tBbkF8d5vPy78g6L/HtMfl9RvzblfFqUZ2UFCkWy
	 VfWBsjzp4lEGOCV6EXLrmJB/oQ6DGO2zjD0r7ShIoUIMo7IWofp16XyCbHe0L3tNK+wZr
	 js/5OQuKnczlPjuHtx6eGwC7nfNfqK/P/GCo1ZrmN3Bn9UuZqW5VIdIAky3qz9R/l5UgJ
	 nBUrrMN2btYfIhLPmifUEBkoNvsGuCs2dgyAlRpv9baKfWZPsTDcL2YT6BWiQeylAPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b="X/FKUqKk";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Iw6CzYfs;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7008E606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 21:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7008E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=X/FKUqKk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Iw6CzYfs
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 9E164EC02F8
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 16:26:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 16:26:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797974794;
	 x=1798061194; bh=rhM1CSmcV9LjMwhHPskgPVcWCAjuip1HoY64u0MG/g4=; b=
	X/FKUqKkQmGwcnBKrIah7IDQGKofDG3KJxTB+afax+0MjREIGcOQbiLit91mNGsA
	8zpBifigAJO0/ILulHk3D0iHfk21nkLet/RJLRE3d/lyHLqzrFUMkBJMJst+h9ov
	IprfM6QYuuL8m4wsuTFKcUE9jdVRMeU895gV1QuXKuzD1B9ZXXNOxULkan6J3o6Z
	6B9ICbuQ54YhJmXXjjwzarpk/4hoCelITYbeN0GSFdRD1S1AsWlemLrGkPko/UaK
	XJQMWKEE+eQ/6uyeb74tKFLguKEm0YpaTpG8V+/UUrvTg9TtqgeaT5XdxDsTwVqR
	ZhoibEut5DUaIKufLnwhDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797974794; x=
	1798061194; bh=rhM1CSmcV9LjMwhHPskgPVcWCAjuip1HoY64u0MG/g4=; b=I
	w6CzYfsAmyNCOHYHgEg8MvnFKiTzgNIhktR+vODsU5olCBP/m6O9C/e7m7F/fKum
	4/O1/5+A7Wh4WIdCbTvVcZiFk6yySjl1FlYB07/Rga6TWSuLvdfhnAhI7zDsMDwE
	9HMLDcRYkcelbeFN2xGlz0fElsg6ntQDnUnAXtYkWRXKODiy/DoAy1S8on5dAh7w
	EpgA3x9R96s5tEI+v/i2CglAc3ehRcYy3GNOAGo71x5LI7/SVkhgN1wZE6FkvyUN
	8cLAdj3vLYNJy7iubgPhmURiHD3ocMF4Og4ZdWj/J873irYESq515MLKQb87h3b9
	RIB9p2xihbHz8ZrtQlldA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797974794; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:YsfyDvsiq7pgUOenDvO/zrKIL2Lc71UCeiR7nsYpPnfd5My
	NMlQ+mAWVl4edz2UHI0L69xsEeinPDq1kE0Et2ebAqQ0vMzaMBQzzVManXa7zMVp
	upZl+LvUKehMtmVvsCJUDRb6kYfScm0sgblPdniyN8i6ti6bsUDPJwQYGFYcD8t5
	LnwRMSlahYC9dQETG+RZLI80s9CyYcCK/FK77RbXbM9YxxQEUjZfSgSeLRRtdYec
	MSvuI9zOMHfVYTEEVinRSwfPOel5SU52fr7arypAOYKTeluChJxZb6Y8QyMcA77W
	Etgqpadzf7ezi4vd+fxb5LG5DASv+pPDnX/4mig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ezAo3wS+qSummlr2SgesDUGZuFDCvz2BNqMWG2KWNBg=:S0oxPK9ThXojqX6jjH5TwFiR60Lll7cwk5ZBVG+uNh8=;
X-ME-Sender: <xms:CusqayTzuZnL8m7o0szjM5Dgo2oNQQcWngfvWKoFL0mZXi-bx1GZlQ>
    <xme:Cusqa-ye_USb8dY-3sMiRpjTFWnHGwFLYqXCh4sNKW61-jQ2z2LnjASkEqsVBwFgx
    ousAyQ-Vd8Q4BgdQsMQATybBy8VUp5Eq98Btme94eoTt_tAktrU7Ck>
X-ME-Received: <xmr:Cusqa03APtQtl_4GgTze6OkCR2yV8kFNPiV-uwtyxdBcpmhqAQu-7IELQHuRptlbFGEsMIZrkhge20WDIw>
X-ME-Proxy-Cause: dmFkZTEPZosm9wkZrhERMwOcmIL6DlyxY+Ul4T82noDY8DZe5tL9C3c4z2iXFcOdHtt12v
    J3ThShe/i1TXfOV7GHM8DZYKP/oA6HRljqG7MjEj/8t1lH1RhWyqQ7bxTq/3IDNh3iFIZy
    IZ1wME/j4A+fIoEI6QAuBCV8hLAdD2Ehuxn5/zkn7d8I04s/b2nOGyW2orvRRW7M1dVPTx
    QZlF3nNk+EMpP8dz6QIk6mU924frADnWisB9jMD4547pYJK3z63ZgDTTxp3/KTwBMYkImG
    avFIcifGu2ADOKtJhPSrkVKkc0VwGzzT87s+dM9ymOe7PrxEnM65Ub3gco2a4lrImPKdWQ
    JCx65UeRb22s+ozsRLkEqRfi25c/awRFICISkjt5QIrT0FPwcbCEN+k1WTMEclwkOvcZ84
    G5wXz7bGS6Eu9riK7mBK0swWRCTMdNWRYqO/I/Rtwp/HFkYHM1sRh/RNjSMTozJ+kl4QA3
    V4eNH6yGukL/ZruwLVYsEPJU2DNAoT9afH59R8ZFcYDqe/Jn8+nYQR/FVR8JUhDmgjn8XF
    sAvOc5A8V4gmB33qmU/vhiahmtcbIFmf602P15lPpJHqHf8e90xJWcY13vZPDetFt0Wgce
    VakeUX+4hOQZUxXzka/MsuGyw8B4il6RhDezfbjK1I2Z9XyHFLPTHSAp6bOw
X-ME-Proxy: <xmx:Cusqa84cmaVX2kycN1bG04B6dno4nNf4XVVPYD4vwjM9d8M47_sulg>
    <xmx:Cusqa3WNO_GJvW6M2NNImah_Bbz5FEKQwvfe5k25RjWnWCS9fb9uTw>
    <xmx:Cusqa7Cm5GPCk7br5P7LFrbbkHhtCuFeE4a-75ls596K1jA7xacejw>
    <xmx:Cusqa24sSMgbm869QLaklTXsQ9_ggUa9TbBJWBLVVHlsgZpldYGQ4w>
    <xmx:Cusqa9yCIY6zXWe4l0LHW4jnwj7lcJ98PJIulGEicIidMcnaJcptXwRP>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 16:26:33 -0500 (EST)
Message-ID: <9c6b7335-f05f-47e2-8a4f-7fd68ab0c387@maowtm.org>
Date: Tue, 22 Dec 2026 21:26:32 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 00/19] Landlock: mutable domains
To: Justin Suess <utilityemal77@gmail.com>
Cc: =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 linux-security-module@vger.kernel.org, =?UTF-8?Q?G=C3=BCnther_Noack?=
 <gnoack3000@gmail.com>
References: <20261221145202.843816-1-m@maowtm.org>
 <ayq3dKIeEJ12vRxS@suesslenovo>
Content-Language: en-US
From: Tingmao Wang <m@maowtm.org>
In-Reply-To: <ayq3dKIeEJ12vRxS@suesslenovo>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the early review!  I will reply to your reviews first now, and
look at the Sashiko feedbacks later in the week.

On 12/22/26 18:28, Justin Suess wrote:
> On Mon, Dec 21, 2026 at 02:51:34PM +0000, Tingmao Wang wrote:
>> [...]
>> (Hidden) kernel config
>> ----------------------
>>
>> I've decided for this series to follow what CONFIG_SECURITY_LANDLOCK_LOG
>> does, and introduced a new config CONFIG_SECURITY_LANDLOCK_SUPERVISE that
>> is just an alias for SECURITY_LANDLOCK_LOG, although now that I think about
>> it, mutable domains alone do not really depend on the logging
>> infrastructure, only notifications (and even that might be written in a way
>> that does not require bringing in the logging / tracing code?).  I've
>> decided to keep it for now for this RFC but can remove it if it turns out
>> to be unnecessary.
>>
> I'd lean toward dropping this. As you say, mutable domains don't really depend on
> the logging code, so tying them to it makes the feature disappear on kernels built
> without LANDLOCK_LOG for no functional reason.
> 
> That also complicates feature detection for userspace, and gives us another
> configuration to test.

I think I agree and will consider dropping this config option in v2.
@Mickaël, what do you think?

>> [...]
