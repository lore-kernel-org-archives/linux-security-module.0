Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854808;
	b=EaHOlM6+3KXqk9e8/TN1fupIVDdrR+n1BwgzK27WF0XwMDyd2Gv4zs+P9TYK3AGIUJFn
	 mdu0YalpsvYI2V6F4sDSx5YG2ZFm+tHn//3sh0ts9RhIlAJu8WQwqlxw8acA2W+0j/D66
	 ekmyD0voIvyyUdSvyk/gQVZXedUOHI6sdrK71Jl0fx5eDyFT19xX0vbYcADHUyrbOZYFu
	 MYiyeP9Sxgg9EAv7qPmc1Hht9Rtq7kleAGr43wBj3radq7V1XV9ofB7D55/XrzF2XH3gh
	 f213SSoZlTijz5agCRELUbYeLSliXAd8634mw97FMOomwf1cqb0T5H95z65tetLQS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=04lU5Ro3J9Sj6KtbJCpH0Fvk3y8I7RRSkfIoNPsQDhgqPNzkIiGW4zZWsrQjtZkJQ7JK
	 D3z62E8wN2S3k4WScaFyTpuSIJyz94Nbqk7lrS6S/O8amqUyLzGBdZQPoDGZYJNBvYhys
	 Pr2iIZy3zwIbmPcm2UcR1yCF8/AOeMsbGlnX5pFQZUl1VQ20R7zJys0FMKONlJqdQUydz
	 r6eSqoqSCOy0YlJ00CplEcGesYNPKz9EylNHbCE0ZjNluaq7rqNSXG3ysFqoo1dUC8nmR
	 g9PeWLaiWJGRvjXYRHVHjqjCbFVwiGZZ4sAlKxRje++m2rCrrFlUiHBhE9f0ySHsIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAD0606A329
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAD0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1212665f8f.1
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=x6H214zNKet77Zny0ptVMf1yRf/2rJ1TYO9dsc6eiUWbGltW0p3XWJkuTA3LmtMPXf
         FDz20R8PBJ+ay/E5CnwvzXLo9DtRBIe1SZI/z5Te7jh1OHbuCqnMGKNjtRt13qAHeRyo
         wpIA7eayUFQdqXxoeTg5uQv4MHcMdCGFKEnMpX0SscT0HDvUoAmnNtPv2RGofLfhtxgv
         +MaLttq4ysreX6HUr1AI2QXO/mMh5O3mh9VjyahN9+aoAntYZiH8WIvq5GiXel2laNV0
         D3ixXgBs/1wGq+KA9dINncH4fS/vUx0leb8/Oa/+Hc5fTAWqOwzP22Fmu7s5kf8zknnz
         HbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=KwztE2654J2fyzBp9+7yZxM2hJuO0azP+jAbmXn9YX8HtQzEEyb8kwo1U0X8M3ysKz
         6F5v/m9FvTXjntQEEl3v/wY/q36qv+PoX1AaP+a2L2+fEO31e83xtw5PBBV6PA7AzssW
         hKOYpa6/aqyi3QQ3KsXoz0EJNX9GYYqr9+lq6xO2p+5PIyOOGAyLc7SF1mxMcMT5aep6
         /0kDjcKqh/hyElJDg5b+az6JQkpEBa+hTRbgwhzGDNYpqgp4Cl/t5SS/5Gu+Sy1cnsmp
         ElwsN6pIQeG9hGH43LcpQZg8B6iBj9d6ubBwBZlKb2PCxWARv6n1vO6XnoZX87gLuB4g
         4mpw==
X-Forwarded-Encrypted: i=1; AL+hErFDVY82aY2xdJw0XiRLBuN5rgoY4EBg2VPkLIBQXB/f+/c+OvyPG20lEU/apRUHjF68CI3BOSW2bb33biA7FCi5jsvzm9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3T7GEvFIB21GsBL9a7x1frO4+folJ7q2e10kPoRnX9k+QuX3L
	pNYvZAcGM4GMKO5fwVqIPjCp9E0FQuct2PoZIb6nVWenshcL4AOpKMlC
X-Gm-Gg: AZFdTZeX9XyOP3iaFh6XKXcWPSWtrjFekO8iqXwuyw6hfCJkiZuO9qiClTL2ER5bY+W
	zAH01hVKltVj0FAIC8SZQRwPfF9KXdvCWB+nB4pB+zvu6VgKATRvM+z8odI9BEf0Hy5SrjZQdMJ
	GaaxL1S+aDqsVAUaExzRRTUp9TIu4cdJc15MqafBBhKP7Bn6GPahi3t7cRVbm7TNAfjkiHnlAYR
	8XFhNDpNNuV3KmpKDPMvUMEq3sE0CwxzxcvsqS4tO8rbOYeNkwUePzIs3mP+rdUyZX9FrZPWLyj
	zO6lfBbl+JERY5B2h3QP4riOV/iglArcq76uoPGvmQkGgbKPJLKaDgQXBWaWGkaw0HoRfVxj05k
	zPiqtaRDWaGbDMOhH0PDa9+eomnMMOHTwO6V67CXs6+wyR70fse7q99gxX0PKAszpIXrro2gFNE
	sLu49mfPUu6TGm7ykisDrGVH0QyAusTHF/asPE0xkw6WQ7zxQWZ9HVJd45DPl+2yh/Uu57B7BgM
	Y0xSK0SgdtP3t106IOA2SmHMBmxu1T5kKpAwMf6wsfP7c45nd3/Qj+smTffGlsvF6JQ9pCR9D/a
	0h80aHY4pCTmvKw=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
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
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 
