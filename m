Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782792;
	b=sqtSHxz+TybQ/3GWhFfEX9KZwpflgIa+b5REW2suXZP8EUVEVpGnT+XdtcEcaZHN2SGS
	 DfZkajmy1s21JxIRPKl4vAP4WkqBo5u7j+ntCuJ7GxrYxwcXuu5KphvSTsv2T4/BXAhED
	 dSzc2kP9o3vFnAjYfhX8qnQGtk1ZnaoqFHuYyiS4ppqelONzmP3czVcQk8perGHEDRseN
	 58mnkSieVk7uDk2pKnX6o4ijop2EkmijtTdNmw5w65ZEuY/KAizLdDUXSZe2kBamvMeja
	 V+f0KrGR3zLWyZqRpY6OyK2ffUtfpbUUQmv23PgQq7TLjqOswusTKd3ILm534iUv1nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
	b=kALHaGwuqpLuvuTo/ZNUVDFjp7I2Rm8Gv4ZvrKYa4PFux4jOho4bffKKUwNQpzuzFO6M
	 LlbpT/vczwUTZiZTRXNTPsI6LugUUuvWXDTJzTgMNU9IQkfnNfyaFWaU1dDVjaPyVKzGD
	 nV9t7mVSR8i5uisOy8O4avwZZYMeueTepU5ZKZDY1BiUAbVGqakwOwq9n7o+T+ps15WRQ
	 Pb6kbrZuQst4/Z6Xj7HJPt/ADF8ESYs019/hdASKWLXzp+wi1MXMHoY0PcEmXaJP0iUHU
	 WvFTr/uc+HYPSOPQaOQzdz/UgkK4jD5JCahAwYczVvOa+q+Azx4Fp4ZYFRNX0T4YaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E1B606A335
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 16:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E1B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eZEhvzse
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so26448995e9.0
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 08:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782791; x=1798387591; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=eZEhvzse4VfPQlqaHq32tWFgdE3d9dRoXPibTPzt9qPhTmbOtSAVRwC2BNJDQZ65ge
         32shf8kHVZg+wck+UKqvXP34NBqlPiAfxch6S1CnfFiaNdQHcFIqT3t6vgiwWrbX4EtO
         dRFn7UTixRJd4B1x9BUX6uJxN469xbxHZ8mzU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782791; x=1798387591;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=zlSUeKfIqElCG5k9Mrfnu7r+96n3nFH74tw/he/bgLnXGMl+1IKUMSm2X/qnv8SLr4
         DTx9HfoyxXjPTH8Pz+fGxGDPRfJtet1R3Wb0NCexGUNcK0InNT9JJ4+L73RHRuNCkmB0
         3fFGOYe/8byMHyZrDvok9+ps29QNLXA7zDlDQXn1DN2pUg/U3pDO1bY8NbyVFPCgfkdO
         OX8TyjWgBVdsbi5DKsy+ialxZHhMGiCMYilx81mXznx3r9JxWySNp4L91Y70rQ504zvH
         welN1DgIqGK05Z1t5urhbtQ+7EPHA6SbvJohp0S+Pj+8O3gjzHn9/HFR/7iXAgqKlTjR
         I0Ig==
X-Forwarded-Encrypted: i=1; AL+hErHN8kkD2ZuVrOC/eJdPn/FRXrxivnFtEax3jdODe9szefXnOWT23BjSqSzCEgVkPWEPXBJ5DaxArS3fsloqPl/Gj+rM218=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIkk2ylY9erAhCYNhwWvtk3lEUDHAy8Cm2g21SR4HTxLtQCX/A
	A8s3zEiHUxoYEWJhKxPCKRA5VJ86rzvBr4iiczz4AOqa9PFEonFc0B0jNoANBaY3T2k=
X-Gm-Gg: AZFdTZdcRhN0UswtCKm+7Mng2t/EKyp29jBCvue8hsBilk3GoCHhcxo1fK6tV67D+Ld
	RL2iQ8tt8Iwsk9SmK79HMzPA5Rtbn5sXazuDQ02fbFjZ1kIlkPtT5p/UgHaAhn8TPrUw/sYsrox
	3ek2U3e+xV43g3RU+/MGxyZ1Hjmk7W8Vg4rYczFnF9RGNQdNY5duy+FnNBhtec4k085NeY60/2S
	zZrV+xQaYIQJ84bA4Joc4NJV+4dZvUt3/Gb+jYlr7j+YZA5tpFL2lSJyUUdLxkylssqEGTKEbBX
	aeMOfF+bJkZS9wBrQQG3NaQQ6kx+GSMp8xQk8OXtWf8ehHy7H59+x0m9qABUkMPfjO9t4DhUvrO
	S1g/Dw0GYwH3UXnaIqTVBkzk/9bemko0bITXp+q1hNjMj3MnIP8ZrS+jowW0J/0GCp39dNGgscR
	ZbFPsNYAb67o+jvZln8e5/sCRCerzgZKVwgttD2KqCXmL7PNy3P4+aH3vZQF8y8K3hlv/tQHaTz
	Kh1Ex3svVvjzhkAjsphEdA7IFT9jQu1zfp7LRm1dCnkcZmVLL4b//9QZPpOLRnWpmhmeQHINzsz
	1yoUSvpLk0eY/bsiLp7C9nv7g4jCIa7PQ7eWSa2PAeNJqqKZ0iu4p4Oggnl97g+umXM+ElWwX2g
	MZdqfHjxzIVCsPvZfpBan59qGipEPE36+6Udd2Qi7x+xrRJfBuu8YjJ3Hp1kYPJJwHE20cLLZGB
	UOfV0XKouY5Ny9TkBHuYJP0EJjgP7vpkhJkkjcycMzksH03UPJ0scWh58WAUH2V0wK1YKR9Bozu
	EdkLl8MadTdLIcpZfwloYVL9Ut3GwHc1r2VHiQL2oc=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr82823415e9.22.1797782790704;
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm11897858f8f.26.2026.12.20.08.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:27 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrei Vagin <avagin@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9A_FuQW7nn3Lc@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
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
In-Reply-To: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Andrei,

Andrei Vagin writes:
>If CONFIG_MSEAL_SYSTEM_MAPPINGS=y defaults to enabled at boot (with only
>an opt-out via no_mseal_sys_mappings), major distributions will not be
>able to enable it in their kernels, because they can't break existing
>userspace tools (CRIU, gVisor, UML, rr, etc.).

The last paragraph of that commit message (dropping !CHECKPOINT_RESTORE)
will be gone in v5 per Lorenzo's mail [0].

>I think you need to add another config option to specify whether sysmap
>sealing is enabled or disabled by default. The default value of this
>option should be 'n'. In that case, we could even change the default for
>CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.
>
>no_mseal_sys_mapping should be converted to a boolean option
>mseal_sys_mapping=[yn].

That's more or less what v1 had, with mseal_system_mappings= and
MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON [1]. Lorenzo found the second option too
complex [2] and asked for the parameter to be negated [3]. An opt-out is
enough for what we need, so the series has had that since v2.

I agree that the series doesn't get a distro kernel any closer to turning
sealing on. But for that, sealing has to be allowed with
CHECKPOINT_RESTORE=y first, which means fixing the map_vdso() unwind, so I
let's please look at that separately instead of as part of this series.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axrjE_5ZiEKI-twA@gremlin
[1]: https://lore.kernel.org/r/7ff59c2ab6c234ca4d799f862eb7c3f22d671f99.1793094611.git.chris@chrisdown.name
[2]: https://lore.kernel.org/r/auC7SFhV_qj-agQp@gremlin
[3]: https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin
