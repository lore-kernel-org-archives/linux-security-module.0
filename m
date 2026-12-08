Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701533;
	b=xzKpZv+MMjXxR1I9cQ4bLZS0TCSWWsj8N+vzHSmqhSz3YkXPpv625aNb4TapBKYG5Ke8
	 IY932fi129Q874JdXS/bM2V7EMrrDish1GdelSf4dJtCCF9q6I4Wi15yxHkwVKmmTzyuB
	 4D3EzxWYJh7JR+tOwUHEDxxgUh5KwOzzJ4bH0VAp6KnIGjZFSxUCfd6S+3A92DmBM++Tw
	 NdLAp25HpUpCXcOQY18wvdWban8UqY3hncjJoXpmqsYH27tKcBMp9ZYRx6R68auN3DQy1
	 aYiHPISxPHcfXL+YYCIp5BO/kyIJS0+puAGQLYAvkSIY/eVhm3l1c/dyqf0UcxueJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
	b=DdnQHutxKtlmd3s9HjO/E9I7BbY1B0QKCniUYFDt4rKo55j7/+0Bzt1LlKucGTQKgMkV
	 CDPhNV9W3VUqjYO2Op4B4ErCBy5oAU/Sq7RyQCfqCkcnj0w5ob6yZBsjDkfISWFpMMDtK
	 6UKXqhNw/Qua0XYdkG/jDPf+/E8WbnI0n6vn4ydy/dOPtz6lut64gQ6p3MaW2gC1YpAjy
	 KowpRDDUVRzNZOCNXl1o9rbEa9YI7lJXzZdtdDg7adJHmQssd8jPNXmtp5xxuF/pArxYO
	 qriVezyWfx7LWy1p7YkFdvxfloKouTrR/675BCqoCJ5cD8YWMO+DtSTAOBs+KauqQvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4929D606A33B
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 03:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4929D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBRc9ZyG
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so26365825e9.3
        for <linux-security-module@vger.kernel.org>; Mon, 07 Dec 2026 19:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701532; x=1797306332; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=UBRc9ZyGVM2pa3zJS6OJfw3nK6BQjhJ65yAsn+UYhLh0kUxYB7b64bPnhs3Wm/Ju8U
         pRCdee16NxA47HMNCZWvIdNsWsWETIYl9EsgZ3VaGkJ6LvOEddb9BomsRLKLvQ0jKODz
         f8Ii5YzzYmbJVS/eXCVkBcHPHQutR//8dHKF4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701532; x=1797306332;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuOa0kdDrHIZ+fL6vHdnXY1XazCAXlfai9ysbQhrU7Y=;
        b=cTzVsj86vRzdz3esvL2eRXEUhVH0tZt4FVRUnfXPvByPIMiUKU2+lHhIRPsPhcysIv
         cmLgbYWMvdvhb8pf3lG7fY+OTyh1IKeNeSFW4Z/YfZsZznx5Kbz/2Aq9NSzCqso0LzAt
         ARYRg2oZ4n3oQQltqXViuXPNqNFzxQoKIi97pTHkLpMC/9WnN83Ca/qLHhupXbGJTwRX
         hJe/7/B+isBACPhvbosIniKDXSqvONLowgZhgtSVoiMUVaG5XjeJ8dsBLS+5IZaPT3Gb
         IUcVrLGSQMVNjwIMd/koJlIv+sCQ4Q3WIdCNCQ7DcP9ISy0xQr56bobb6sZ+XOyjONqk
         lW3A==
X-Forwarded-Encrypted: i=1; AL+hErGkI2cTTOX4AI5H+HH04pRz+nUr4aTN/nEgwPMwl+OcSu4lLbvtxWtRKKi5Ff21C+q3Xzynp8ICfEx9rRAwpHEHaYl4awA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FtS5oaPthw97vTIGSJEBYnQJP+L1XTMvD4WNXozFNu7ERy5iu
	6v2T9vj5CnyvJUBO6uE1H+p5QR0I9HLVcFCKLypNpoU2rhbdGcP2cWd0QyD92zx5XsU=
X-Gm-Gg: AZFdTZcqEzrY7bVoVlV4dGfvqMuacNHv9uP8jJ7JPaVBpEF3dekCeCzX+dHewWdtATo
	Mnlus+tPpzxi7ZquoudqbmKBbSb9RFAkoykZn2vEST+pkSDc1bUZWWZ1DKgAcJzKf5MX2oLRwlT
	BpqxOzeaGQMiZrC0d7kHGSgv/DZXLBy6mZrhOr+yK1nJEMvd8I2DFf/xCIfENB5qh7uwh0XqeWP
	5POAkpp3H6bMrvOFsoIE4eGbaj7fXsAO/Fh3TIyIVZJirPz0f6zsImgyxpXOogcWyTzPQpXO2cV
	gWQihpEmvvRcpjOnov0PtIDsKFMWXhJaxs5mIjrcvXrAyVgJXZaJsls9/HkNtQULfwu0vWMCZrn
	jHl8gjp/yxEjPwcxI1C3YpJmMyUBc7nXpBufrb0NzhOwaHs+vYs8EpJufCNytoc5/s/R3h8Afjm
	N9RFLdNfwCqJP6PMG1luA8WL7tNMCXMib0neiwmGchHFzA1/nj3CaQWAgJFdRy2RKkmdc3iVnq8
	1LnM6d5e8JAi1jzNNx//oC9aMQ1sYh+KR9v/sdlD3VXZixiFzLCHzqZd46QZEXVs8IqXb3+6AZr
	hAuwV01u9vQf2rqF+KnXLnHrM+9r4BqTuzzwVi4uD3QCQqITYQets6noZqIiL9nsVeiV7JGRby4
	/jQpUPgf+rBWPUo23kqPuc0YxgYHuHYxLTK8QrXjyHZgNoDm2sruj+N4ZMko9voBWvRJg+McQFR
	Q0DtYG0WTRLxLoCfXDqUf3e4Nh5ZdRdtvxFZCbdiV6bIlkFB2IfTP8w3Wy/WC8
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr24338425e9.7.1796701531662;
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm21140115e9.3.2026.12.07.19.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:31 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:19 -0800
Message-ID: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v3:

- Trim the series to the boot parameter (and mandatory infrastructure for
  that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
  selftest changes to follow separately in order to make it easier to
  review (Andrew)
- Split the removal of VM_SEALED_SYSMAP into its own patch

v2:

- Skip destructive vDSO tests on unsealed 32-bit x86 mappings
- Move the sysmap tests into selftests/mm (Lorenzo)
- Use shared vm_util helpers in the sysmap tests (Lorenzo)
- Use PROCMAP_QUERY for the vDSO lookup (Lorenzo)
- Keep test changes in separate patches (Lorenzo)
- Put the enforcement tests before the kernel changes (Lorenzo)
- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig (Lorenzo)
- Remove VM_SEALED_SYSMAP (Lorenzo)
- Seal mappings in __install_special_mapping() (Lorenzo)
- Leave a sealed uprobe trampoline mapped if optimisation fails
- Replace the boolean parameter with no_mseal_sys_mappings (Lorenzo)
- Drop MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON (Lorenzo)
- Drop the CHECKPOINT_RESTORE dependency (Lorenzo)
- Document the software which sealing breaks (Lorenzo)
- Keep Kconfig default-n regardless of CHECKPOINT_RESTORE (Andrei)
- Retain sealing by default when built in, with no_mseal_sys_mappings as
  the boot-time opt-out (Lorenzo)
- Explain the security rationale (Lorenzo)
- Describe the Meta/Reverie use case (Lorenzo)
- Skip general checks on unsealed kernels (Lorenzo)
- Add expect_sealed for strict CI checks (Jeff)
- Use the existing -T filter to exclude strict checks when needed (Jeff)
- Test that no_mseal_sys_mappings leaves mappings unsealed (Jeff)
- Add the vDSO mprotect() enforcement test (Jeff)

v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (4):
  uprobes/x86: Leave sealed trampolines in place on optimisation failure
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           | 12 +++++++-----
 arch/arm64/kernel/vdso.c                        |  9 +++------
 arch/loongarch/kernel/vdso.c                    |  3 +--
 arch/riscv/kernel/vdso.c                        |  2 +-
 arch/s390/kernel/vdso.c                         |  2 +-
 arch/x86/entry/vdso/vma.c                       |  5 ++---
 arch/x86/kernel/uprobes.c                       |  2 +-
 include/linux/mm.h                              |  6 ------
 init/Kconfig                                    |  5 ++---
 kernel/events/uprobes.c                         |  2 +-
 lib/vdso/datastore.c                            |  2 +-
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.c                                        |  2 ++
 mm/vma.h                                        |  8 ++++++++
 security/Kconfig                                | 15 ++++++++++-----
 16 files changed, 59 insertions(+), 35 deletions(-)


base-commit: c3d678a97d8033920cf1ce048dc5aea22c9c81ea
-- 
2.56.1

