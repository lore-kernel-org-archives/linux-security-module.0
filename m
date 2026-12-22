Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959810;
	b=3bcCiOQldJwBdBTzMjTPabYwClOngi1yytmcI0luYk6j2LVUxNYHvfN0CvdvGbCuD9Uh
	 nLzZSy3v46YCxU4tPu896nrVKD+GkP/VCzQxZvwNP1+hg9MPI7SWy7C7AVquO6WxvfcDl
	 YUMFWsiFqvzdB7uffZX4ydhiuB0GEssKIDDqSvKtymTAWkCAZCkOKvaWLqtYVUdfTlHm/
	 4EsimvBBfZjPaVAvtLk3UrglnSma6Nz3/WP98DXryY19xWaT+UE9PKT2D6RK385HKtNLN
	 SD6TbMrSMdXs3l2HgnrgnBAm0aDnuJO3gMUhBFdo8QyHsNViSn/dpCW6u+6T602eS/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
	b=tG18HAUb3HbY0hzqL1V1mmjSG9H0I/aVQStTH0UhVcy5V1dMbT1KXubUkbnSAhjOdaUC
	 nMnZVCxuzcQotPHjoUOkdHJkAEyQeAmJXOcYsEMhVVL1vN0DxRT9ZdVvha0E7+gKX/YHX
	 Hrw6FGBcPI8DmgxawIOtMnu+1m9jfrv57Yay97fJwYYah8N/1yYTHoAZaEfSvhpcEc2aw
	 T4B6fjU3h4gluu4oYjtaePbIhdqT/uBeZKwOczfnT9F+/lXOWdCTJ8nMdOBBuswVcprbX
	 73RViaQfN8Sri6I89KL8HUH6mRWyTn90Idx7SVHjN2iHiTjMxCt2w3qwlbm9vAMSTGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9j8pSqI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F07606A339
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F07606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9j8pSqI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7250615e9.2
        for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 09:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959808; x=1798564608; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
        b=M9j8pSqIPybVVeeILASjHn1cKDG1gLH28fY+jrcpcQo0qQBTOBTmWNxDbs15yadwNT
         wBSZN/7F/uuCRvtUu2EPYCNHMiv8jJZyV0QccjzwDxF9eStFhf5HloHTu3OEAeq12Lnd
         bG31BWdN49/3wVYk6uCmao1pmfqtuBuQpFO1ZSzodgXRH24Yt5HMX4g9peuQDCthb0sc
         o7Sk/LpKkljJ+WN55qySNSI0h4jSnfYbxbA2wHYyglWRV4mc0q6kPLLPi53Ks+W+g+IS
         kwoD8Z2y77OvKYnSyTuSfRcI86LfNkD2Lq1UTxEdw7D6OiYH4ZEdXt8frgvWFlCx2slB
         v2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959808; x=1798564608;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
        b=Hd1C+woGsZn9wOINJYrBgPHWOzQ2lXcDmXwb5cIrK+eV5KzIMkcj1OtcR2ICe8hk1z
         vtEd1/0EDIsDuVHssw7UzHKArXJK3OndFqjkz6IBE2YHAdTyH7mr8/qAWqyiKbJdC/35
         mExRWVgBGA/tN3UZuqQZ+XXkssuQEM0fDoTb8edXOBzmr36YGLOWOfH829gZdflXKWim
         bTqyf8jBYm+hv2jW5YKzHckWzOAZgPvC1EETFSpaopdKQldIbmkMWxrYpKP7CPhKx+cu
         3SgS9Xz97Wk7UmjGKW0ScCNpwyfffagMCXRltd0qntIJfzc/cMg3tMDss9hkoAgA3O8j
         Ev4g==
X-Forwarded-Encrypted: i=1; AL+hErG3QC0iDcyeVcT1PD721CGr5DutgAGT7gRY5+j3zFFW5aojAm41nfp6UgQ/ih2Rz9KrCw4+FNYyo7Pu77YaObFh8Nxc7DI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmN0rl/7T4TucCm9znc41LGj7JdXFuBkHxTD+d/bxsaNLQCthp
	x1qzrpYaDKc0Jph58d0iWQNVnrO8uS7XPrSSZrCarhGPt/P2AYvKBiWI
X-Gm-Gg: AZFdTZdxfE+r7OgIaKTLit+3cpUVdSoZ4+ZMNiA7fAHWMzRVl95+sL3HIho4E889G8W
	ABm6FxGgJgrHNIR2Q5norz5VsnLYEXO6+pBVbYAH+84mNUzyv2IjBluDd+3qjnACrCjSFeYcXdt
	6BH592d3ywS71VJlJFvriUh7koER29h/VWkC9oWWJDoxj7iatYqe5NpJtyugrYTe3sMeyBprNj1
	2BVnM2riiuw0UJtqnFHlxRlCPETYGjU/9u/JtfwlAGrUmaTGAqQ0HIrQ+A898j6laRTgRVqATRk
	wVxLBZjVXY6WhKGwXRuKZZ/z8KM36ck8goJeSh0d0Clg/1CdANZtvuqwnrlATy/VCqCFjplqnpr
	Mj9b30+ad+L2SBCc31Jjd9G0szTLn5dW8dbc3OPfXGJP/bJ+T4U9x5VllKXiFhOOkQhm8/Vh01l
	IetEFjDCTLB2j0cpGjxKnPed9qOpPFMG/A4lDBOpbh0kh4KkyzmIqmNZzwgP4hYhtQ3lvvHyOWV
	RaJ2sokSDQ+hYQ0xr4j2szWKXSz6GHbLzBKnb4+6hRKfFr//A20e3VhTMiujxsGCy5il50M8azl
	EGhp269SBOJGCTDVRmgulng2rW5K8s4U/KAG7tgspFrzQxNGTDw6TKHpq2kPFdJYl5SXZt66C4U
	=
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr56231725e9.23.1797959808360;
        Tue, 22 Dec 2026 09:16:48 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm300639805e9.14.2026.12.22.09.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:16:48 -0800 (PST)
Date: Tue, 22 Dec 2026 18:16:46 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 26/27] selftests/landlock: Use EXPECT for closing FDs
 and stopping threads
Message-ID: <20261222.ab2965209a8b@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-26-c52f23f7ce33@gmail.com>
 <20261204.iJah2viiboov@digikod.net>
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
In-Reply-To: <20261204.iJah2viiboov@digikod.net>

On Fri, Dec 04, 2026 at 06:08:14PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:12PM +0100, Günther Noack wrote:
> > diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testing/selftests/landlock/tsync_test.c
> > index 2b53596c986e..aff973ba4735 100644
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
> 
> Could you leave the ASSERTs here? If cancellation fails, the join can
> wait forever. If the join fails, we can't safely check the no_new_privs
> value written by the worker.

OK, undoing that for the cases in tsync_test.c (which all use
phtread_cancel()).

–Günther
