Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862788;
	b=Tz/M4pUkj98S9qGVd3GyItSVanPxdEd+6eoxe5FPtZo/xgGc0dfbwsArwXvLWCdJn8Oe
	 o9f/96ULcHnjkuyJC54m7ZFuaZPyur4xce7Lh9IleIT6xBzzGrOE0+69cKXGZjFUyNsxi
	 MXApTgE3HjjjsILv6OB5JpIrlyoYMIbHToCr//2xjVYo/+bnPh4zP4RzGg4yHSYOkRVgu
	 j1JYtD8LaTOQSbOanE2E92xkgp5gjFDSOnix/EAijfL+xkGd9vGLO2cfIgSXl6UVCByXL
	 xJ08lMhfsUVlq8TKdlrbqoDYlOerZnw343WBiJdsh/sfvrUjWZ4B2YPjvVkirPvfawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
	b=KRQkQnrLN9NpTuxr0Yo6axGn/nJ2HrH6Tfn6US7hRTy6Iv2Xvn/KBeEHnJ02dLbUqn7o
	 a2z2IoXSzFHVMgZ4hqTGdlGyN7Jam8ygz91iPFbROwHzXbJRqaYxrS/tNmcKvtu2s8/9a
	 K2vobYlkmW8oOVs5ZsZAPmJ/VI8LFG22ZPK9Vx8IDopWK158jLiTDGaxlRV/rWOTdlSLX
	 x/lduKqTkzWJ2FtkgGYz/f3ql4enj51vjjuITNPo/u5w7WnZJQ4kD7OEAfCa55R0vG1wn
	 6907e5MFfHxKg57tkylYWt86oo7gSR/4S/w9wkDzTPyH3D0/cXorR6276ZK4XKWtZcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmKUim8I;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD0606A697
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CD0606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YmKUim8I
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1443725d50.3
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862787; x=1797467587; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=YmKUim8I+vm/UBGwsOQDtUXUypZT/EgzDIizTy+fLbU9RAOpsqYXaHXNX/Wfu8p6u4
         96J1bAryT6/qRKi5GPZeR96GzN1UOjM9ZX8RFNIa/h2WBAJ3gkd0f0r+2p28EMb2rsEw
         TYWYt+UGtwxEe7/+DkUjrFGcSak9XzillRgfc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862787; x=1797467587;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=Wn3c346e1Db4D8cUrQHYZjnCPs5KLAYTk+Yx9CxTL753B7XtetOFTL7k2W9pD5tO+m
         mg3SXAPbUCYa9rMYE3gnuF0Eo3eqL4PcL1URkZweQC6r5yd5QSyOvHn9CBzsaZ6e3yGe
         in2j5g1bv5/FHUOZJYImxcuYTBpoMjiryEgx37TZFM+t/h9yG5j92KavMDIpSQvhCyGo
         acD4lmJn+R/U5DBYZGvwXstattEBqDVV1/BnInpIlK3IOMUoADsJu9lZk+k48sM7hpdp
         q+Tx9TiA9jMIaYoKoW7W0gep/FAGLOp6frOhIDMg35UjTvAQ5HFzwV3cHw8y1lR2p+WT
         1VfQ==
X-Forwarded-Encrypted: i=1; AL+hErHn3c1CIjb9J7d+MpVY9B4waNjAYPT48VWoY4GRXYsjgletYtJLmYHdEKr4oxfB1SPt1beAmOzD7/FxMuYfken5/hKKPoo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zPqJCnt6iRWRtQ3p2F1wwLmimjKnFJUzSvzZO3sLZdK2TOej0
	ZBBNzdWcYxQP+9P85BpGEM+m84UMOMpY4wjALlTWLxL23Vc9Vt+sM3Eu/3Ygz0B1L4k=
X-Gm-Gg: AZFdTZcijnHC7LubNmE6hSLDv6hJsCO1yctek5MApqif+UquXURX3LUKM2rjxp7nzjw
	alpG1udSe5V8NEUoOocXmXj94enSwqCMXAGmDswbNt1O3yZ9b0//K9Xi1eViVhBcD4jcqB3e+hp
	S24aTfgVn2A9aQH4wShor4k2DywvQjSLEibJ+FqQuX/FQDaqbq/Mv7eguDoMOaYzLbyBr0qOUK8
	zLCTwrxGmvscXYMmGOi1TFuxGXK7R+MMEIBMVJMwEIK5jAeXGpFlJUZ2uTl6ydezJs0fopZL9c/
	r4rn6p/d9ltqPCBxQjZ+C+06Eyz8dxHTXwmSAmyPI+p53HUn898vZLci4q0YmXHTUd7GqfvOlrU
	VKkP5Hj1phLKNbaxupEJjuNd7kwyF/XBEdE0gOORiG/Vd0O+Z9a2dnzshDUTfSNcq+eGTuqAvRQ
	UIcZoiNKZ7e6Rp//gHzhoOjGoC8y0rxL7tFFhlavrNiqV09XIo52R27jCwy9tnqIek96zG8xCd9
	elB53GXy6iKMUz85V3LnlEsxIbaJ9enV0DuCshuxZPk2LvuUf9d7reprPb+5nYBFsvDoI9iqHF8
	FQKOZqqX6WEOyz5pUI/HujpRDxELPKQgtTLgqxvBY0TSAH29pRWyBWnSIzgU2ee0qbv4vjXjJ1A
	yPmn+qA8AUnVtvW+Mx6Gt3BJOy6QKxXTngdkYqKYuPcaj3kxGJmcEh4h1xN1QCVP/HyFqLInJIO
	iBvQCja+J1g8m9ffo1VvhDPyR0+5A4JEMsk0NcBsINO5Kd15I8TuRnJaLucP1LuwIwg6PSphmSc
	+JYNb0O6SoC8UYjT9s=
X-Received: by 2002:a05:690e:12c1:b0:67d:ac2c:4002 with SMTP id 956f58d0204a3-6802da8cbc1mr1610083d50.52.1796862787383;
        Wed, 09 Dec 2026 16:33:07 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm17441167b3.36.2026.12.09.16.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:06 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:04 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
In-Reply-To: <sashiko-outbox-257990@kernel.org>
References: <cover.1796692823.git.chris@chrisdown.name>
 <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
 <sashiko-outbox-257990@kernel.org>
Message-ID: <axnzQEhZXRQkQPEF@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>As reported by Lorenzo Stoakes (ARM) on v1 [1], should
>config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Yes, that's still planned. It's left out of this version to keep the
series down to the core (as the v3 changelog says), and will follow
separately. The same goes for the identical comment on patch 4.

Cheers,
Chris
