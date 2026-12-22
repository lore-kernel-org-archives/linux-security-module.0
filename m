Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960132;
	b=ulR1C7UNE6RP8YpMaV3xqUF1WZZJP1bxyNU/JfqEyL//fLcbt00KfXWq+iXi+Bx2pXhV
	 HAow5XDbaDWkJrW1A4MU6wBDrHHOqKW4BiAci1Xt3kJLji1js5RFRGvuu13zKZp244QDY
	 I0YKEu7YcREui+WpqTC5Tfma4qnEQytVtYJJAyNTJQ3H5l/SNxYIURRm3xQZ4DrmQTzFW
	 OwHekzbPpJlAYrFKKGaHQx0q1GdHtLLdxCsRDklIPIvG5UvicZf9POfaYZCMwqqfAXIlc
	 XmtojRSylXBUXX2l+nJL32Tcm8Zv/zHgwVi2QsFhMqMH9un49DdhIqXVA22NpWSAEqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=dhBCAw1BJesZ4vneOOfr1BtJPvIabSOA/RBCENXFyNA=;
	b=oUr5TGKwqDBZ8mCNlYGQs7JknVhRqgSY6jhZvaDx1TQxQy2vJVMfwUouAv2CCbNJ9sHL
	 3jofyXJPh7vQxYUojtz02QvS8aV99trthVCM6huCKwplPvIkD0fpSp0LMakl7SXQRGo2H
	 W2wzih+2Z5qNbk1cmgAzpbhc8yKUvVFhU9BdtZ5hpzTxi98QgNI13e3UMoBmyesUJhmJQ
	 6JcnSDvDzCq/fBWgz5mPs7jVtAO4qDYe5swNP8uxznG2ORN+dvbCNbUlOjgZRVC9tDnkb
	 an0gElD57ctcfLE5f/QCUSyN0NPm4iRvxwxakcppIkStOYMEHs02gRijT3h3tPBDXsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqjHQnG4;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B11606A68B
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 17:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B11606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqjHQnG4
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so8697935e9.3
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 09:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960131; x=1798564931; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dhBCAw1BJesZ4vneOOfr1BtJPvIabSOA/RBCENXFyNA=;
        b=CqjHQnG4/sd4U+Kirpl/UAOYSQoJXS+BDeXfxSmnaSn55x5scl/ya53tq/hzCVm/Ed
         ct07kdlx0oZkCMoVGKVljhpspvY7bOziWWOb+o/h9MVylaITVUzY2eVppzhYltmdKcpD
         NSjlsMw6Y1rUWrO9sOZ0kJdui4zz2wqJoBnc3VGFL7Tcu4oz2idVyfepzRiOpli3+fAk
         myrcNw5dQVL7+Z9+hI+qp4IFYkjzUxwTsUJZHw3QmH2YehBZ+5iSYrDwtF2K1/QepjRg
         ijMrRVc7vAQd45F2pxOPzzweF8kqm4FxrixW4LCSC2TDzfrLlmpt8J7fp1fcMcBB+kc/
         Q3pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960131; x=1798564931;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dhBCAw1BJesZ4vneOOfr1BtJPvIabSOA/RBCENXFyNA=;
        b=BPFWcNQXuZrbe4Lp3LMOWizc3qa9IS/T32BsbtqeS+CJQFMAub1eSqStXA7Tr3wz0l
         1dxjMjxeK2wogcicerJT/JLw85JaO3ysLE+bdRNIPTqKYM1gov8HudCVS7p+3EsNolhV
         U9FSQ6l3iw7ptUwjjElu/jzedYgnJJBI4Em71kJnYFd1MtaEIxOxQsyKGopnmgdDLHBs
         puHx6mkzRMB/hC1HoDkH31gxRF9CED0ByO40P0oeMsLS1/zjDTq0vdMOT+aY8IiCko1c
         5v3WPI4DuO4Sr1Rcmg3T78eMujUkwwUNoo4wyADLlVLTNthHW+pLiaKhEinIQwS0NeG7
         l6ug==
X-Gm-Message-State: AB4q+uHkDjHfs0W2ThArD7JQLimVjrCWieNoVUIys1r3ogH07ZqrhsH3
	WwSWRy9qfz8w+DLvpS1CjlwD8//hY+TY8r0qCpGaikvIimy+n44MyYvK
X-Gm-Gg: AZFdTZdW4l5R1TNRTspwSOmErcLsw0n4Fb8vlBYGAKONidErSk+CvGXjijKySNYYXE+
	GF7raZdGp/WvN4djgLjhKQ+D60YjWi/iHefLofjubY6MH6DnGrSwz1BArLHpUOyLGPiQBe4DdkV
	FOKOpfZy/X6HMDTMZnt1CQj/bk4hBUkfTYwV8ADoBmf1pncLJoMi2NmMDpqD68wSYQy6Fzinrnj
	ZGgDvJvLNAJTazVkYg+z/mHG/2I+Do7MJ3Au67y76vdZAhO2/pAmpi9mHMR3aYd3P6q9d6TETt0
	6td9FisbRTtLPvVMjgGjaqT+WbGjoPnGpWYDhSvMZzSlDknmh+gTAtuc7zTMb6uy1cuZEi19FwK
	pvw7PnkHqIY0Cm+ZCRB6RTwSZiqU/0l+yddvGOiNePFFjuhW4G4ALeZaC5Qj4M22X6rxWa9zvOl
	PdVHv6ioK07c29oK4hSMCzC3mvRkPbCmc3EPxXmwwrzCfB8dZs677VOQAD4RpHag6+Nd3/uHsgI
	DV3zdX58To7KQDn3Kjcv/pcDZ4HIW1UfjuXIooPEZpDR0McxJUCSNF24ZCp6ayWH1h8SnYjCIfG
	r1AFBUcP3yxw8g9KJMCv3tWWtCZ874k878MrXzJG21ZExo6riWmCVUm902QoZFRXbBm5rPjC4G0
	=
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id 5b1f17b1804b1-4bdcf8be555mr47625955e9.27.1797960130554;
        Tue, 22 Dec 2026 09:22:10 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm197883055e9.1.2026.12.22.09.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:22:10 -0800 (PST)
Date: Tue, 22 Dec 2026 18:22:08 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
Subject: Re: [PATCH v2 26/27] selftests/landlock: Use EXPECT for closing FDs
 and stopping threads
Message-ID: <20261222.ff55a343d80e@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-26-c52f23f7ce33@gmail.com>
 <sashiko-outbox-198097@kernel.org>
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
In-Reply-To: <sashiko-outbox-198097@kernel.org>

On Wed, Nov 04, 2026 at 09:19:56PM +0000, sashiko-bot@kernel.org wrote:
> > diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testing/selftests/landlock/tsync_test.c
> > index 2b53596c986e0..aff973ba4735b 100644
> > --- a/tools/testing/selftests/landlock/tsync_test.c
> > +++ b/tools/testing/selftests/landlock/tsync_test.c
> > @@ -152,10 +152,10 @@ TEST_F(multi_threaded, restrict)
> >  	EXPECT_EQ(variant->expected_no_new_privs,
> >  		  prctl(PR_GET_NO_NEW_PRIVS, 0, 0, 0, 0));
> >  
> > -	ASSERT_EQ(0, pthread_cancel(t1));
> > -	ASSERT_EQ(0, pthread_cancel(t2));
> > -	ASSERT_EQ(0, pthread_join(t1, NULL));
> > -	ASSERT_EQ(0, pthread_join(t2, NULL));
> > +	EXPECT_EQ(0, pthread_cancel(t1));
> > +	EXPECT_EQ(0, pthread_cancel(t2));
> > +	EXPECT_EQ(0, pthread_join(t1, NULL));
> > +	EXPECT_EQ(0, pthread_join(t2, NULL));
> >  
> >  	/* Checks the no_new_privs state of the sibling threads. */
> >  	EXPECT_EQ(variant->expected_no_new_privs, no_new_privs1);
> 
> [Severity: Medium]
> In TEST_F(multi_threaded, restrict), no_new_privs1 and no_new_privs2 are
> declared uninitialized on the stack and passed to the idle() threads:

(Gets addressed with Mickaël's suggestion on the parallel thread)

–Günther
