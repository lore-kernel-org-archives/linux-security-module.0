Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=Kd6/yaVJ8RXqt3/pF1Iz2/HYIDIVYYOOK9M7CJCN0bV9Om08dT44TQyu01hHeCy6NYRF
	 Mb9rhK+ElKWMdp7zMvzJVX+1z82GpCJj9wz+rfBxG0BlqmQybYyVlC3c1EhjlaPsLQOPw
	 dRHeBU60V6p6Dr0Ffx5j5wzONy1GWByr+zGItW0wQl1QqLquDPT8XaxpxPkXWdgTvotJ2
	 cMLTvKia3XA85lGAnvcU3zSYJwYpu+GyTkR3JdvxlmUqOEiSCPOydYwPdOrRIzymrUZWw
	 Uz7P/EOry9mItWkFrMGX7LwFTi8IDDzRbljnmCJqQ2G2aVJUFgEMcM9JxzAmgOff4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=KF1r064tPLESrMICuPhPKZjQ8dKDNOAcb1Zy66BP1Bs3O/hue2TXb8UwRM5JtLUInvZm
	 Mo2IBhj1GnmT9R66zSYNScOc++rzwdKsKGcYmcSKJByCPi0FwRge+Xyl0KbIkYPPz95X+
	 hCapSXgVn9x7MngKX2ystK9qfmCpdo928hiA/4Mss19Q5sb9GYDZCmzAn/qR2+szeYUTR
	 SeCp5dmsOrN9JsVViaA9J0fNkBHMMeFFPdi7EEKHZmZ418SSIXnoCrfK3/LbWytvsTbpI
	 8qm3lBotyMGLoL3CTpfRp+LmXLTLblqQDUbidKRYSCuxrkrWwdARxeuAheNu5T0vHlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B6E606A339
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B6E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23946845e9.0
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=uU6DiCrp1cG6nHzsSRtXEJDlMEgJClTPoQ/QeVLQORqLkllaMDUD0j4YU/cN9lB62y
         U0dhCdzFz0a6xGkngD/48gTzt01c4tPK6aEzycW8dXXooGx9bP/iMaw+fe5sYf88KK1f
         lMl7w90T86E44rlTvbLQAi299VIXKW0sJE5X8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=Nuex8eyJZ7bVU6b/ORcH/5tFpAZiMWNCKbRB3N9Sij0cvlGqEqtbajYlk/HPHgRi04
         4bWXoXuw7AIEM/fuktHxY0Z4771hZHkEw0quGqgM4sPAz4BmIfmAL9JgLv7ZuOa1WBib
         6X2sJvm9e4FPoR6vVsYU5IxfyDoKV3PBLsk8vzF4aGk/TZdKF9AbwS5ze1kgyrPFdndZ
         tJg3MPiSortVIBXoNsQ5lMMq9MLTjX/DTAXdN8Wc/6xtdSMwJ4ML+DTOJbhN1hqxoOca
         aofQdLHIxr8mQgcjegZTxewhaKTE9mfQFPmWLsgJ7dwWFx1kE19p78Uzu2Lx9LixagaG
         sjkg==
X-Forwarded-Encrypted: i=1; AL+hErHToFRREKAU8NfbkBkEHtlX74eED4aoLcYA4nPXCVELk9Y+km+dSTqrSl+ujvCOEZQApxOfz7zvS/37Bf6eCGVSYVJykGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMKPWrvD3DgyJ8OV8JPgO/APuGebUaWFTHPH83fa6uEwoybKCH
	KtecbDShk6JIBHqtKDDjn4JvTPBg1ls8fIAlyEvS++teGwL8envuK1rNRBDOWp+rgBI=
X-Gm-Gg: AZFdTZcPsUyPsWC1HB3f6tryLA85yX6TTmFF/+TYyxN2e2XwiskPUAt/VQDwjqtH8QE
	YF4cDAPdMEDBxSUEOBSVf/muEnBA+/f8cBQ4P8eV2RaW2Am+loIKEHgnUYGRZ3+pMZxWZ6Sy/Sf
	W7EcWs0G3BUK3H73Mt2xWDSlpyEOEU7GuMFO8xCA/udh6vNPgz3tHKpTuqURUwSk7IzqJOJabLI
	0jR50kGdS4fDxpmNY0102+mtafCc3iQ0esGXDY4jBqfxNocpobyw6B70kwnbxDoTZMxeBVGr/kN
	tFssYJHzgpOJloOHKiLpLxye4bZUiW3v6VkDaR8La7cvimorUQzFCmfpDUO7Gh3ObFQdqs2j7VI
	Jm1U2uAzwo3sv5DIH8xkztQJJBZifpRoBEzcvyJd4u80pkzUbzw5woC/EvqSK8O5fjJb0GCoGhY
	Y6KfzIKpBApmywQ2lAaGKwHSOg2nYU3X1PtZdyYW9o3UgbvVHGoGgHBfT7x9JxZgaEDNnP9/C2R
	grF/EUnHHeoHmGQguT24NoyJnzO0NNeJnLdbvkm5HHHeo8PJnT95sBBgZO6unqA+hVGn83i4nDB
	ydO0O+xatWta1KqIa/7+GgogIzsAkpIyBsXe0lsFjjYMDflO53ktRvQBhWuN6E2OELwyBcG8J7d
	5vdsBZzGMG7XFV36S1jmw3lkHVv/SuXZpPY5Ivklcm4zM1KcIalDWAxGDe51hHwAgtTvJRiNTug
	0/O99xcvP9ucLRkjJAprF4VypeSQiUz6lkO7WuHE5At7tsIOTpDD0xWDpQ/pyCjwuz31rJFczNO
	rG9t9RWi5/OR+rqZUbEHGyypzfyrgBqhuSXRViy0/A=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
