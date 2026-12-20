Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787642;
	b=3AbKmaEf9uzv7Yn/e/ltLX9kAn0+rCagMkTUc/X+FUV4s0h6AjxG679dF8WzQuBrKrPn
	 eFyeWbdhLm1oQq6apu7DP5hUyGW8uFpEKSlN4CBpq1HQybjmfvOtpuAxSeHTgJbrC03Tq
	 4IUTcKUoxea0nhK00V0O82ep90HTh2eeJmOUVaEy+p2F5muKK9SF0yiFXUKTQY0o0IGxY
	 Hg+GKNIUyw0g2Y/pHjTAV+hgiE4AQSXpuF2JBKUzF65/eGabxs4elx+gdeM+2kIAiA0IN
	 sedauw6BOiGSjRDOsTrvgh6LFXc05S0lQEZE120BUCVOyyE/PZ/cNzU6BPnSRgFUsFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
	b=MRUoSoZx0VQmYqomXexVqwN/tuHQTdYkCkce0GNeeHxlz1nEL7tROQA71o50NUhkPsp3
	 wdvIJViZXAjQAOoBJGgXdZfZF/FVR7x3KsSX+Ca9ivp7jvUF47a6AeD1cHL+zbbBL5XVT
	 Dy+3kaGSl36UKJQu26tpyhkmqfH/N+dRkil6+4jQMyxzhVOdHWMAsZVArMe9wNGSBH4yu
	 GJf307q9FZYKBUBhxVTeKk/obMajEo9UsGT5xxY8pf9fTStrkfoUM9fMjXv11U/Pge+3b
	 Unci+i4eQvzGXxyDAgStednjFIdZfoiTWa++MltkvHTJ4ItTL4yZkezIdPWfKP51BAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C4GWYFX0;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F210E606A337
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 17:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F210E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=C4GWYFX0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2268465f8f.2
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 09:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787640; x=1798392440; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=C4GWYFX098bMixDfScFk1O5CTwQmV1YA6w0FW4bwMy0aeM9f+WMU594gHiN/rbEOQE
         OAaGVFl9fbYaLhhUlD00u0Ye6HzhBCxY5gOAQQMXwkkPLWausgM7NqauVpTd+/Yc+kc8
         DlNQwneQj06KMi9Vr9BaO0Rh1tCPFtobtLePc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787640; x=1798392440;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qyiX26jNdjDs7YlpykznDpef49kso6V8IGQYqEsI0ng=;
        b=2cWKNLUsctgzKTsJweBbqadUcnCOWG091ntN5sgxulWxHPP3k9AHk6jPZLpmmstfqM
         iStHfx5VpwPRuUYYLlFrkceze8BHEM7e3x5fJrjrAxoyMyokmUPxITsMiws5w7ZfZuu8
         bAXcQjCzawdD63x8tvXRpKNxo7tqVChk+VI8fZzPAEhKnhgEwQm60ykDQ6co0pZNfYUJ
         nnvv5Ibs0vZUfEqHQZI6+4iXkkQLTW3QbjluAnfSAtc6e3twGFmyRe5FkxlhApeF5Q7Z
         7PkCqR0wloNLTtoWFb6z/f1pgCE0QKL4RYyk0jqOIwGnjjqj+uzGMbK6uKOJAuII3Cd3
         80ow==
X-Forwarded-Encrypted: i=1; AL+hErH0uafULcSTieBBcPeEw93gA8EfixMqQmOV0OfTcoo5+fjS3KVqC8HtObYNo5dCKOEiOzzIXx8mbl3/Hv7FGmr0X88lzrk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX/mTggGfbtME42OItpYidqqNH2ZYGEhmLswxbDZT6DIRnMQ0+
	jiSTNdx9P4YW17kzxnkE7bi0G4z7vSMwo9SKLGhkxTzL/fwB129OEkVIcXTfLj9HwXk=
X-Gm-Gg: AZFdTZexzSTq2OC1oUtuKT80Dp3EsC19hv52fd9XQjdhMruMXFTpNWeNF+LZF3izC/N
	425UjdCwDn0w+0UyJ0OsJO4lTypHAJ81AkAERyQJxZka4lwaiA1ZMEF32KlWEUllbifUwmBp3nA
	IRXo5FiwpIMhe4l31qPBVR7oasjyNi99Q9nU34dW9B0OGfXhsAeLofOurqCsUch1LI4fy2OEIxN
	pu5c5HiXV/kyY8R1+69KyuqbqTCjYLesQhIT66BW7J8cOkQTaRxW6i1d4XNooxaGdoFwWryRzk6
	Jk8/910TooKuKviSnSDgSURcugZWxplQjMgeyKIsAsLdI5efG9O7OyXAJISuvETbBvCvso75tAf
	kXZlrgR/uBaitpVA+piaj02NMsfAcK8JxJjrc9Cc6+oz9gTsyU1Iuh0mZhFb4zsSIX+cStkSioB
	l47edDHhfi6+//3LgqYSqcHAWLT5DSXFRV33p+lR+EkeBHXJMFcRMcrWzKaThQdnyoRL+MD6rFW
	NWlP5ZRvnDYmbZI2ygHzK4rWoT266E0oZhUwFiJwUmFw7pDXclb/e2US6k88s8LPcHuStdCFJ/N
	vQ4Hb6OBShsqaLgtfiyEyl6vQtOkQ6fDD3jXT0K2kh5EAskELs3eNjFkxrsGvr9vvosJXQjMR3c
	Bxl1SnNy5kk7dEeKfWKFqzYXpmmxdFk05ttZUfcJsPD4pKgDMJsiYp8AzUt9T+k1AghgaKP9tQG
	EQP+Azy3mNBtoq9P8dVw7Av+ZYdn2Za2xC6b+SgdwerC20kh0gIItbr35wFmnotdK3T+d6PYfHF
	wKpzxYP/uIsFVf2t/tn/q44SQWZ+ItdZKCgKRFB2oY=
X-Received: by 2002:a5d:5d11:0:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4eee13230f4mr8126712f8f.17.1797787640282;
        Sun, 20 Dec 2026 09:27:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm12109754f8f.9.2026.12.20.09.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:19 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 0/5] mseal sysmap: Choose system mapping sealing at boot
Message-ID: <cover.1797787473.git.chris@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

System mapping sealing is currently a build time choice. Hosts which
want it and hosts which need to move or unmap these mappings therefore
need separate kernels, which is not ideal. Let's allow the administrator
to choose at boot time.

v5:

- Move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig as part of this series... again
  :-) (Lorenzo)
- Keep the !CHECKPOINT_RESTORE dependency, since without it a failed
  ARCH_MAP_VDSO_* on x86 could leave sealed mappings behind (Lorenzo)
- Stop listing CRIU in the documentation of the parameter, since a kernel
  with CHECKPOINT_RESTORE still can't have sealing built in
- Make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST (Lorenzo)
- Leave uprobe trampolines unsealed with a new no_seal in struct
  vm_special_mapping, since the kernel unmaps them itself if it fails to
  optimise the probe, and drop the uprobes patch as a result (Lorenzo,
  Jiri)

v4:

- Drop the warning on unmapping the uprobe trampoline instead of checking
  whether it's sealed (Oleg, Jiri)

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

v4: https://lore.kernel.org/r/cover.1796862702.git.chris@chrisdown.name
v3: https://lore.kernel.org/r/cover.1796692823.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1793718940.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1793094611.git.chris@chrisdown.name

Chris Down (5):
  mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
  mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on !COMPILE_TEST
  mm/mseal: seal system mappings in __install_special_mapping()
  mm/mseal: remove VM_SEALED_SYSMAP
  mm/mseal: add no_mseal_sys_mappings boot parameter

 .../admin-guide/kernel-parameters.txt         |  7 +++++
 Documentation/userspace-api/mseal.rst         |  3 ++-
 arch/arm64/kernel/vdso.c                      |  9 +++----
 arch/loongarch/kernel/vdso.c                  |  3 +--
 arch/riscv/kernel/vdso.c                      |  2 +-
 arch/s390/kernel/vdso.c                       |  2 +-
 arch/x86/entry/vdso/vma.c                     |  5 ++--
 arch/x86/kernel/uprobes.c                     |  1 +
 include/linux/mm.h                            |  6 -----
 include/linux/mm_types.h                      |  2 ++
 init/Kconfig                                  |  6 +++--
 kernel/events/uprobes.c                       |  2 +-
 lib/vdso/datastore.c                          |  2 +-
 mm/Kconfig                                    | 27 +++++++++++++++++++
 mm/mmap.c                                     |  2 +-
 mm/mseal.c                                    | 12 +++++++++
 mm/vma.c                                      |  4 ++-
 mm/vma.h                                      | 10 ++++++-
 security/Kconfig                              | 21 ---------------
 19 files changed, 78 insertions(+), 48 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1

