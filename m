Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701544;
	b=5T0TS7lZedYWozeuB9rY8tD7KY++FEyWfBqdpIyHnJ5fB047pLC/VwW7I8xRWvwtzY22
	 LwJdUZ8AKfnTfm6V26LUSi4/a64eBRFELfAPJ9geca2Bv7GT6/sKc6EdEuhiwWdoTG+ZI
	 EFUvoQPOCfgNd3hiVqBFQNjNPwQgAUAqfzM/c4kutvM0tGV3eex0b82xEuGn6VSsiCTPo
	 mNS7ChcBVW6cCU6jikHQQaxtuiHz0YOo8k/oMc0hQXh4i7/U6T9R+mJkqTy7xiGJBlpdC
	 xC/IoSNjH2NRiCqbYHTaUqs4YJ6Sea07tJKhvSW1MyjRBpownyNg1RYIeQTPiqs2VjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
	b=fCBU/72CMsIbmAhZj5QhfseMa6c4FmKEuPjYGzSbQwU8+B3OCyc3POXJpYEZhMGR4lpj
	 tLfq7CAXR+7ZzGKvjv33LTKbu3H8DKhLqbG6HE42QP+vEl0eQ1CYtXE7+redMupf8VF42
	 fuMQcg3HP2bjcGK3LXdwucSD2105Bt5CyV3mE7Lps3SMfnvrIFuc3LHei1PYKJAFsPE4u
	 5AbjIBdnU/toy6wwMjTok5yoqSyn0AS51otwEiqeVqLr8NDQfJQr8uvamm6frBCDbvFev
	 Lx37FaaG+q3UWb6i0GK5r2j6f1KlNo+06N7+sL4VOfQLiVnWhlazEaImYQQBqLj/GKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E830E606A338
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 03:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E830E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eA6+vGFe
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1726845f8f.2
        for <linux-security-module@vger.kernel.org>; Mon, 07 Dec 2026 19:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701542; x=1797306342; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=eA6+vGFeDYm/RA9XNtBTctcALyXSb25MJ+LamKHD0BGymT+TRdYlFczNWz0BqhaeqT
         oLdxLLKQvnx7LqTlBUXl9dGfAUG+2rpd7iI4+0m5DLgkkRhDdQx325M89lqSpTvIRmMw
         6Jr2lgxeWPFzdEuiTYYf533bp9QQATvQacLVo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701542; x=1797306342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TCJ2XlNlDplYQ0pr4FvrJB1pecdDiIyZ6FGDY1MbXRo=;
        b=Qt2myM2+gfMIM+OoixUwDpoFbTgnNeXMBBeyzsJQOzcyKXINcofha1g2V0r6UnmPka
         ynajHsGX1E5vEg3e4z2rK3j/iM7jtmGCoogXhZjuPPSf7ZOO9ZaI4cTFhN9u0TZpF/HK
         eJ4rHvliah5j84Fa+iE3AYjY2ZMVrpV82YoTx2bFT1J1wk+cYMbiPhjD8t/CgKKDJgmu
         DKT2C1W9Jx6eT8Elrsa1zv6knT6oeeCxuxfbOrjc64l0P5h48TIhsnMho9VXKUKHyO0x
         S8/NjetYrf6csl3NRUVEHB957VmT84wvmB5leaQ8mSFdfn9qi4tLwePbTG360I18HMG5
         8UaA==
X-Forwarded-Encrypted: i=1; AL+hErEVqnJoLzM92cdSgfoNRhjjLRJMjqEo9U0OrFewJ9L7pvzvorhu1+rGNxcHxqk3AhT0mGFpuEqsRpMvAGePubMRlCTL+C4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FG5n7Ep2nE5jvTayeJl0qqnqj4yzz24HhVJyX+skU6LWfF2WA
	6/pwtfq54Be09e9+j+0OuCwRz88XDKaU22AHmS+vDQU6rHmOPEP2Qio3ZkAcEtvEhOM=
X-Gm-Gg: AZFdTZc+/viHlLGRJx8YLcoqsC1KMcc9LPBHHQX4nIrZKixO8tRa3Pznsq7b4WdWb6j
	/VF5ybfGHx+M1wy1KHPklFTj0ptNiDtuDoSEdE12MRGA6nrxS4NIYG8D0yNskoCKmXCiKA3ca6G
	L1cqcoSASVldc3OfOV9mww3GZscTqynbe8JeW7AoYdJYvpd+HccwftJe62C+EwEtjeP3srC2+of
	3wyT3Zr+4FG/y8+7kpruAkqgLgraa1vXROZD5dCx0hJa7zrOMxdFnXBHZHpkzU3fYETXG1Svlsb
	766XxcXGhM+sMZwLQUnMVVTlJzHRqYYw5LjczJKirJMarpwFSl9hNz1ALWMOtrzrYqVuiS+tBeD
	KNYc36gkBMs4F8XyJld+AAVjGDa8YzHYNd4pFj8GcXzfxOOlM6nrIVpjNU4p05c/1NinAHEQw/J
	fM+QvpEOkyEaYPFcXwLQ/T9mTrI5GSLFOcPGQqAuPnvBuuaEE7N8mriXSpIv7rCxegwkiELm0yN
	EiIJ7MjlmukXJdNRBc011zUUpPEBmzQ7EGobaupNUNXeIejGXMuD14ucv+ZDmGr1QOJ/RNoLhPW
	9EOPXbTylExCgo9kg27HI0MKk9i+1rsg/W9oRsSHdp5uQv+1PtP8d8QnygfhKZBNysHac1zCRm9
	D9DTLN0fzsWInEdslSJIZirIR+8n/94QXJTXtmSnHiAQBoQ2+HNA+tDFycfYR9vryjHbVekkQ+o
	EUFzkc/A58IdnrydxMhSnSq189ogx6WWQ1mSWfMnhuP26UdnjwHjm1DXmWAXMHwr1JdhKDc3bdA
	6hCrI+kww==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr250521535e9.35.1796701542423;
        Mon, 07 Dec 2026 19:45:42 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4971sm19432125e9.1.2026.12.07.19.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:41 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:30 -0800
Message-ID: <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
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

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if we leave the trampoline mapped in that
case, since get_uprobe_trampoline() reuses any existing trampoline
which is in reach of the probe. So let's just leave it in place when
it's sealed.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..5427cc37c72c 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1183,7 +1183,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (WARN_ON_ONCE(ret) && new_mapping && !vma_test(tramp, VMA_SEALED_BIT))
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

