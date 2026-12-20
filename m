Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782786;
	b=CVpCDF9k5kh+0M/n/4JdcucAoxcPdPZ05NqGABMhZ0wrKXGnuSosMzenywJIJ623S9XV
	 MmBCqeBw4G6iJbalTecS1lpCERN7dwDoPipPogar4a1cKxM+IJMGEpQvePdx1wsjwhhyj
	 7Nf35oxttbOSgV5F1HSk0HvCnvhREsizPY5zMrAPcE/oQXDHgbF5Hl7kWVMYUQCYN4e8E
	 hfoNphUjuiRYXnsCr/cMwJ2Y3o8mUh7gCU85lebegDv/uqJZstpFwvdXAA3B7stZ8z5sq
	 tzsfMUfWiahAj2pYokM5Wlt0uxKOp83O/SI1CP3HRhry+zRJMiAq+mPtcHMIcH8t+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=YQ7Ere8zNtQcuLLp2RAhJb+qCrKdziTYk4ycsChKip+RDSgLLCRl8f3ZemYqECqvRJCk
	 SzTFZz1Ahj433qTTOC4QdTahP37lUdhLoODpWOre4Bn90h14Aqw8bqjTWhI6s/dVtAmbj
	 MvCEuCdxBkKoKxak9clr/aR9ZYLEBedkneJnpVqCsLX34S5beSbt6wAaXeJ3byKzLARcn
	 4S8PNdmSMmEh5hzVsTxwaXiNs8dGCwyY0LJuHF+Q3MBVdsx+d7HAKDOgDegVMJ340m0yB
	 jMbB+IhJPFXnlK94x0XTGfJ2yhTOz/zczff24Mvu2HpV5SS/8tnmOoGhcvgi1m84hrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9279B606A338
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9279B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RFrL0ESe
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso1447215e9.1
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=RFrL0ESeHP7sMYupKvtOc3y0ICr97F40iVHvM48pPFfqjkM2BDdcPyUjftW5Gd5oh3
         N+1Qo52qn/iGxd/oU9xQRvIi+uvwTOaSv6iUJcPH2wi61Hf01S95hM+q1GS1k/h5gqnk
         77MQ8SUOsgIvOIp+KtlHsDfS62o5j+5bzVMQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=zWa1sIJFDbtRSKBnmul3xGxVCnDM0/pHPh0lzWUVzR8IfGqoSVfE4W5mPoPWJ6VN/F
         hFjI2WhCqsSlbjLeeV8VshS1kkcUEQc3vn/0j8ttyXBIQWY/to1kaTHc/e33qWa+okC4
         o5HWE67m5dvFS7J8NWJKM02YglVxi2cEl6TNnR9vRUQoCVMG0zOGKHPL231GITU1ZffH
         EdW9hE9xA4sojQ74b1wKQepC2g78lc/aUAWIvc3fuBD2Okx91bTTXuHHc1lqPPAJeqD1
         ZQjx07K+BcaPar770Buuix2z84NRMJcaj4zkYy3g2vvo1HX/YCByXzFF9kwW2czjXh2h
         wqlQ==
X-Forwarded-Encrypted: i=1; AL+hErFBXjlmvreyWAbliIDsiyzITkf1Lh88/d7/8rpV+S+xMeknLwEMSTBWl2YW7tL54At5gt0oNhPESpJDYQ3FUsJjK37/jpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdTy7dI7Pl9GY7Mw33p5bTSbBxfd8zq/zITnV3Q+S34jexF0kF
	qRNTmG1ZnzPfuYZeEbCXZElWlivhVZfnhdddHa0jAsnJaxcmqX+jJnK/VW09+SqVA1g=
X-Gm-Gg: AZFdTZfWHbLC2xGHwwm4Y2IFCz0OlOF22eVosnD4YjO2M0CSaWGQG4H8CvQilHbI0j4
	5Z1OU9sz/c6LY5ylE6btIrBtu9bx9YEs5I87Ez3DzDYvJzknkUwakBga6KrapDC86xJtBpZXaB9
	JPpy8zRwKoHSw8kmrr0UOckvTW3o/qnd9n3JaJBJ0NRejhMugjz5/8Qi+jbNGqTXGfkIKuxi/Li
	+FznrK7RFIPVgI5libfHcXWHe8exxnDK1Js4I5Qgi5AF1zjKobVIGyO2CQXE8bnViOI71dNdQGV
	rCTpMXdYs2lE4RSbUjOedPGXOwo86e5DMQnjcighISa8CRqPzf5x0PBSF7w+mYAG2d6ULPcXTQX
	nr1Q46ZIbP7U3K/Im/qG265mwA3LakT7i6LxtnsmvL8mNmt0fXqGwo3bNwI4Xq7w+Kiplm+UwCn
	r1ThraOqRRvsSNX1f/5xA5EJ3MksdJgbLmavPxBpR4gX7359GDWuOjpjaox0APxD5f6YcyCS815
	IvcwsYzEopA6oKUqhduQt82W9KZ4TqUNmXThkCemQtQx0gc8ZbA70YXCQcTq57paQg/BmFAEw9w
	d1CNxfohC5RpqdJdPVPea/UB+hoNobo1g1Y+bhrXtPuhYLbvaSezjN630VCf3m/5+IAfRlh/g+9
	kuNOmsB8mK+yin0MxEZdKouzBmrfdcFXYOudVBNvFlJf51Dbl/m29TdOK0uZL2mWaq2cAN16JSI
	Ah+mijRTRI8SND0mJBzco5Qp965huGfR3LO4ooN7mwJ0Hxhh0ynt9aoAMRrxScuN5vzhC57k9MF
	qDhNUAvfmorEa03SgsT5rty/2Ii7vKNKD/65uocI88=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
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
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.
