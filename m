Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782777;
	b=1FtX4Tdt7jiqZ3qkMcFT5c5lK6rvif8QeK7xGsn7L8H7SYw97n0dyXaVWvo5TzQaZLTK
	 Qnjh2IxPrmmVc6wAuJOh7R4YjcTBbpTPep04seLxC+ZxrYzNvdiZdIJmUwjdwo131Fjpk
	 p5xRwGEV8UYmmNU4CeZYRyeRVk8w3cMhQr7k9pMBbFULTJYSSvtig13UV2r+LHg3I+oMC
	 064fucW8eTSAQ4Tw4wa+di+a65ctv+HnZ11F3XsIdD/hx0xhK8uprVARDj4mPDES7JRUm
	 /kGJ1pb1oZSbfHyjh8CM81ijecP2Wg5R2QCqOn4hDt5onUJAMgKcn/qeguP55LbXJJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
	b=sFf+dJ1p6h5Gg22JVtQzYghaRF57d2UWVK13hCA0Xx4tDY/QLI/u8lSAHYFmuvsWAj2a
	 8bQz/f0LHmzHEnbXqNz5Xexmr3bXZhEMFZm7CjHvrb9VkeryGfBPwy7W+uQnXGOG10wbc
	 o/nIdwLRVSqfFNU6LBHDpepLo6IB1s5UcJMJtupcRTYgR0hSXj6p40pGBe37yA/ZnVVrS
	 pj5LJHVQA61PqlPyH/54VYP/ZfHmILH6WS6df++5bTzDqgdQsyUjHDGhWoanj/rIrWTI1
	 nV6og+hiMNryXZ6Zxj8VsFpTkXPw/53GXRPyt86NVCl5fupZbfGqIvfBaxwC9pPZ9AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05842606A336
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 16:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05842606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GydHCw82
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so30755135e9.2
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 08:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782775; x=1798387575; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=GydHCw82YDNi73P8CQ5Vg6M1vuqszKCD1iEVNTDPk1F+CJpTJ0XYq7a67qBTMeoHQH
         1e3AKNcG/TI2ucqTAUbOZFAdiiD0xRUzM58lByOJHvwwxq+FKIhTHHzJi7vFqgaRCx11
         rXOBehiayG1IknIMUVR9PZO+qadc9B+8jd7lE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782775; x=1798387575;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PYjZMC/foKP+FBeM34ABs9aonOhtqNcc5LR3zr0/sVg=;
        b=YW+emu+aBxbLfDDR7PGPOMnNt8itEBhsRSO0hnddX9UvwjfcsX9f6n6GexFIbyh+Zm
         MeRxtcgpTkTZp/pYYcAyjMTxlNyBlu2QlliegPO/50TV/os45KVwCptwJ+n01NICycf/
         dVB/cBQavtT/dep3wMGkuOPO5nJ5JG5icjHiu9XhXqye+3xVdi37T/NmlX5OqqbHa9Bt
         UejTLBokYYgo8a4b6EymR4vyqaLhnETtqXc2zlDGmrq378aOiydvf57YCx6DGMxjNvbG
         KezpI46nGwU+ByZv0FHA/snocTq82SgpQ2Um5m0c+dqQr8dVM/h2Q3a2RVj7a5EIwaNI
         WDUw==
X-Forwarded-Encrypted: i=1; AL+hErHWGh+/kontcVfuIBz9GAlG97AjOo6GyYt7VFYV7tbMfzmsVicBpvnDy3t9H97ZjFtXihhrLRg1F/HCySU9VHipaEiRbek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHumC4dWJAQj0rjZCBLXM33u0iBk0EGPQB7+QiMhPC0u2xNPney
	H6qd6kCZQyO+g296BIo8v9u0YtjvZ5nF7Sxef4xkddesr+WMrce7tfbGwMS+5t/5vbI=
X-Gm-Gg: AZFdTZcV4ly0oDd3ZgUp4DjeXSVZ1SEDKkwspORc99q53O3CTuX3tsDenRGc5G6MFfg
	+ATc4KnrF+awwyuP+0khOAkaXzdXBPJ1IANnZG9OZGWySwQLx8Pqk83xGTmAs7G8wBbz7pYsy21
	4RHC/CFq54L00NXPDi/nwQP2S98feW9eG6P+EHIyOVQ+zetdzLpMcMQdxuI4Hqrdf3GDbh7BoDa
	R+MB97xmeJWJWtXKixtEIe8RJKpSc8AaLfgiTg/oS2i//+An32Oad//svSo+BkyexKjVs4DU4KE
	PTvHkOahnWDZHGaX4UJbhMo1GNNGjNJexZhhzHxv/o/KP6QKn9pA2iNqYGGL8Pm62mxwVxR69uk
	xEEvu918GmjeS+ZZ9K3PRO9c1FQuyNqcxhvUcp9jxpa7xrluOVH6F/Wo0711e4DCSYZmAjha0Lb
	klbpRChm5vM5oKbatIJs55H+fSnYOHxkCnIAQTKMvsh5WgM1tBDhk39AI5UiD84b0XRB+MB7L+k
	12YVbsjAc/ByzuogX5knO2Cs0OvVui3dsgkbjvDNZHiYSA0Cn9rOIjY2/rkN2LX10mKFHenskaj
	gLdSj5Q1/ndt4q2uYeK5IJaswzk41kMABSCWE/rPsXR0fGjRq3gRiaNYx/TbcV6kAovDNWldEf7
	egdoO+jf4Yj+Z53FNZRk/kVzaW42aUKV5HFbqi7ospmH5dtUJgeac5AI3gVgv5wDZ9j/ed71koW
	yPryZGcd6yRf8PREczlfPXt3YueUiL2Fj7SlJcQseBOQf9p5nI04v6hi5Pxabef1gCU1Wz3VNFL
	3yFCtWyTtA7IsRxCuXedS90Y+acv/B0e8Cg9Oie8OotNxQS+oXq90aFMPOP9gBiVA==
X-Received: by 2002:a05:600c:4e91:b0:4bd:bf11:c3cf with SMTP id 5b1f17b1804b1-4bdbf11cab5mr28171825e9.16.1797782774562;
        Sun, 20 Dec 2026 08:06:14 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm117593885e9.13.2026.12.20.08.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:13 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:10 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <ayf88sLKTwsm7NuD@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <axrTVeU4vOf4hM33@gremlin>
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
In-Reply-To: <axrTVeU4vOf4hM33@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Andrew? :) I don't see anything on-list about this, so presumably an off-list
>request.

Yes, that one was off-list, sorry for the confusion.

>Can we not just have that change be part of this series?

Sure, I'll put the move back in for v5.

Thanks!

Chris
