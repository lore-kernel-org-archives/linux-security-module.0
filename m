Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864957;
	b=IyZ0toVtu7ebg/Ch6KRMmN4fjGbY71ZDz1QsT669CSHu0qW+4ylBPrTlhtBkJzTGNQ4J
	 z3t18IwOt2x3IBsFZgfpeUmUp2rNni+APGEndQReZbaEL82iy6GgWuaFWpwNOTjUvAU17
	 MaNDke+oem5r5ewAg3dLldmjBeEnFm6kPiCRQJY0bmL6m0j9nfu+fPljZR8YNpJd/IyJ/
	 IOGVZ765lmHT0tmuXNp3+Z9AUfdUD6p+WuP7fHZZpnxfxGS77cMzskgzfoenuCCkU81wi
	 b9l+Pf4W/KWgIx4Kzp1pwtM0mSZsY5dJaEcXFG9ZRxE7R4WsD5ecZvUG1cwjnF8D9cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
	b=hlrshPnxOZedyM3oFKDsv1S0QSUWot/+kUoF4deIE6NT/OA7afvXwOrismDSlatVqRZj
	 LRHEIzhE+VI9ADs8XItIzMFY3Wr+AJVZsONzZ8+hQoTo6e4PqProCIYGiMxxshs/ug2kD
	 vuP5gtORJJqNsNi1ku+e6gOPE16/PJqQZdHIedGgXJGUBFZhz7hq2xRBVuDg/VE6frFhT
	 XWgfFgwTcVcFb/9d3W2iHAyKc3QbrtMdA8fgOiOOEEqMVelWZgw+0VC8yQE9m01xA74S6
	 q+P3csje8qrXE2iJ2g3ch1w3BY1X6bDlTNa4OPFUMFT3sKGR5hNLURB21fBsDOPH+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2ZYNBig;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AD3606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 14:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2ZYNBig
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1187582f8f.3
        for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 06:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864956; x=1798469756; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
        b=i2ZYNBigeU4TfsbYfY+rEbqpcjeAOnNvDXiuDbuBPBkOt2X/8QkoLCVzFOAgtw+Asu
         rddY0mJyLHhwX986nKJ6gj21/1VzPE61iXkAFN9VHG9p8963H3zFJKrTrpaqNok2kqkd
         sDwt2fcVjN3zgC2WE5PbCf1hNbjMNXOSbeOnGew6KTluoZPjqJ0DJqgLsysIJC9tRPll
         wY05RpuYYTSgj+Zt0KiDy8WfGcCf90Kr8gLd7RYIzfLMrCDTcA3b7BqpMU1OvfnHvte2
         qTn+GXFn0+xAHR+n7w5gamG+aBCtHEkvOdCVs9c1fvO0FR50xM5D9PpJcQuHbSU3QnhR
         qzXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864956; x=1798469756;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
        b=QSmtpHpNf69v3YtCWnayxxXpcSqc5b832QNAk/S+AYaE/KIFsdJYzuIV8p2P1INtTP
         6aTHfsgJs8lj3+I6fGp7GiS61f2TITJyeKigSj+t8P0yLTIhure1kRhqqkggXtAjfsYl
         8HcRYelf98UsbYs+LA5HnEGB5xjxnC3CeYsWYmnqdpNq59PrF/A6v0y/vddSW6riSjrG
         dAIA9n4XJZzzOugJPR/AjT6Fi960eoWcXKVjhlSLVAGt2dDpTTPf5BRqnt4MGBpSQGM/
         JpcvEVYI+vOndtfu/c01lB1S+sMdo38RK62c5jgy6DuP1EIBasmjMDhSLGG8J7qf1xc/
         O4JQ==
X-Forwarded-Encrypted: i=1; AL+hErEnTzY7TvCmWBitzcPLRNB4RJnnEvH6PPSfnEovHJbaJ3ezU42ZregwBwR3PJd48sWgw1X08DJ4BlavGGeCOuu1exrXlek=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp92DGFYTCYxaiwCEN/FrHyoeFWI8+ZlVmBPAbhV7kIuP+Hgan
	Q5ZNjvEkALRfwenLcZP96f+DvW0phdRM9aA9liKCQ231V1PPPKI8zFcZ
X-Gm-Gg: AZFdTZckOpXMRGV7tQ9B8p58zS262Ex/S3QLGFIBsezZ13jAZW70B25o4ClUemd4AFx
	RZTt99v0eIAfL/zHmHQZP6zdNEi56OGmVH7LWYJc3LRFWen1YrPQyyV0TkYNJxu/oKVxtXAmxIi
	wbFuHqMYvwpnqdh2RThhFkPtdir5yct0pcJxeyBK42CyDRYkVUCWfEKAXLNkd/XWRPri5RVY4Fy
	79CYR8+5/OYmbVRaQqexEFbzttv6gOzwCcE/ZLrv9WxJXxsAvOn7YV/m65n/zylSDdVecPT16AG
	UcG2dLKgNqYon9BDgCdVoJT391wyJuIo2EiJ6R5Bi5WjHYA0+vQVOevCiq9eKSscPU9uPHTmykX
	+e5LIrjUTORUVJX3p/cPEdYz/tGeG9vtcu7LZmEb4lz0Vt3ogBy/xIqfuLLJXcEm8gAmukJdSV5
	YVmzFL7xfq5Qu5kY+ql8D5aFSjDgyvmX0DdPZJqLcDgKTWnF0o0WI4q8zRBpdTUZHVUI5oIxlJi
	67COEQ/XiGzd4bsQredDod9DGTAAwpgo4lxxdOTYXb7pmJ2VSXcV9n30MP6A+8RMQILLL0/auOq
	ZMDwuSJ1J21ybGhH29us/OeSzsnqxabCiBZlCldS+r4V62UarWawgj//zrZZ6YF/dTfo4jo01xY
	=
X-Received: by 2002:adf:e907:0:b0:4ed:781b:6596 with SMTP id ffacd0b85a97d-4eef68eef44mr9631706f8f.34.1797864955661;
        Mon, 21 Dec 2026 06:55:55 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff14707a8sm4362748f8f.41.2026.12.21.06.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:55 -0800 (PST)
Date: Mon, 21 Dec 2026 15:55:54 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 24/27] selftests/landlock: Use ASSERT for syscall
 failures before errno checks
Message-ID: <20261221.fa67df1ec4d0@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-24-c52f23f7ce33@gmail.com>
 <20261204.saph4sah8EiT@digikod.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.saph4sah8EiT@digikod.net>

On Fri, Dec 04, 2026 at 06:07:56PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:10PM +0100, Günther Noack wrote:
> > @@ -414,11 +414,11 @@ TEST_F(audit, trace)
> >  	ASSERT_EQ(1, read(pipe_child[0], &buf_parent, 1));
> >  
> >  	/* The child should not be traced by the parent. */
> > -	EXPECT_EQ(-1, ptrace(PTRACE_DETACH, child, NULL, 0));
> > +	ASSERT_EQ(-1, ptrace(PTRACE_DETACH, child, NULL, 0));
> >  	EXPECT_EQ(ESRCH, errno);
> >  
> >  	/* Tests PTRACE_ATTACH on the child. */
> > -	EXPECT_EQ(-1, ptrace(PTRACE_ATTACH, child, NULL, 0));
> > +	ASSERT_EQ(-1, ptrace(PTRACE_ATTACH, child, NULL, 0));
> 
> I agree with Sashiko here: if PTRACE_ATTACH succeeds when it shouldn't,
> we still need to wait for the stop and detach. Could you leave both
> checks as EXPECT and only check EPERM if the attach failed?

Done, OK.

Slightly longer now, but understandable.

In one case, in the audit.trace test, I also added proper teardown.


> The same applies to the namespace tests. If clone3() creates a child,
> wait for it even if we expected a denial. If setns() succeeds in the
> cross-process test, we still need to release the child and wait for it.
> Only check errno if the syscall failed.

Done.

I'll also rephrase the commit message slightly for these cases.

–Günther
