Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=UOCVTKHA576mffZxhpnbfaQyMYECE1n49uM3cdHIoxjiX2IrdkATu346nuFUX6V4iVYY
	 045RIbu6oHzDavXZI8c/QyE851FajWVMl/pFMCZwb7exS66v59VbeQlK4XLl0/7kY8gYn
	 WJ+1gUs2vh0fAlrHZ1TaaxGC6BQ3HDKFoP/wAk8FIet9fDa1fjMz6ZVY4G/1b00dNDEDq
	 kpKvp9o8OOzn7ohKVzD6BBesj2eO+Ueq9dJkQyHSUvIxdsN1N2+uBpXn7raZVrnohjS4e
	 UFNIOV3pPvGJAawq/P5Js3557vF7X606wetxbQrMtQrzOdV0A8UOQxrmMH17nyxawNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=AhyHVsfralUkIrobRz6Q+/Pwtp2kHVspnTvX1lSKVJIRmw9R2DHC69HG63jhsWvAW+Vm
	 dX+ikW8oCcjO0K3WJsu3y30J0azDYDyevmhddP0ZeZGptv4o35ebzCkMTABJPqLpJ7IrO
	 NOWS+dXIaxvplOwGwGt2nOt0Up2Na+KywjAapN4RsUkxjC+qLEIRA/p2xrC1JL98+UGrn
	 nlZkRqYGJLWvRN/KIIKFcwjTsX5cuDhKs+h9dU1PWKcfoV4OyxnJjURh3IMxhFuAkPsLp
	 ATrsz48YSNoLg2N7sngik1CbC5HX5kyv1xYLFxvJNl14bPghoQcHiXkDhGPNHqtX1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85B0606A684
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C85B0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b32daac9d7so4131667b3.0
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=sBZTaW51C/Fc2Qj2Er36jpHaYdS68epAN2XPvcp5eu9YR0oBreA5iaYMYedvnEZgUS
         Bt/m/j/+Mz/nfcSTJoSEbJr4xF7K/NYBb0Ru87JwITm4GiRz9A/4lDAmpVIlSXYuBCja
         YqRa1+cgeHeD0KXzRmf4Rju7Egtzc4HIP3MxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=oDDdGMHuaYcTS0iHYiA5M2bjc36F+INYoqjMx6WvD1sm6KvrGOlXxTReNya/fRVMU3
         QWvJpa6jLi42BirDVEYG8HQes67aNWayqk2sEf7WJZCe98s/18ciLxvqX15/z9SHo9xk
         W8D3qO8wkN/B3OUOtb0xpjCzukOfuqI68IOtQhQ1JmKKV5gL5fKZieBg1UCsYdEFfXYp
         TFy26c01IxI5/U9qnx7Ondz49AK6pZHB1dkUkX9sYJsT/HKcfNKnBKKp1G4tkhDf7Dj0
         zZ2EM+iiI5jm5gez1Zk9xEG7FJCSu7l/fIlO6FGsz12CN/g0g9m9MELiYd4QgPOPY42f
         KTYQ==
X-Forwarded-Encrypted: i=1; AL+hErE9F3Ur5ywGWHNdkvdgxeSa+RvR5Tn4D9miRKToB90Te1ImOq79sadYyARdLD1R3xOejSAQHWQ3ND3onkC2aRJg5amNNes=@vger.kernel.org
X-Gm-Message-State: APuU4Z9h9D8Umg8alW6dB1QePcZWYuFjcqMcgtyWxHq82a/0FVJnQ/UB
	5KCJfIbX8cwbm0HaD/Siicl2fxeGWzOwg/NTHrw/i9NGXxt3YYfLGtUwM62NBTSDLZk=
X-Gm-Gg: AZFdTZfCv34ybgTVgRo+RjBELekDy+xg3NG2RQgfwt7wt2ZFppGY0kjMxndWBXMXTIl
	JHidWHTl9+vNL8Aafb9UOPKiROZJLTKQG83NC0YfGXeBMFzm6m7d2xssRB1yemvYy18AQQXxWd0
	b5CQVLLB/sFfAPxcW964LlhnHmG6rcsMUOGGade4tXZjUBYaa0gVRKu/pEFtOFwJY7KaEbv5vXW
	r/xGSNDnj8OFD05Fzctnn/I1nwPT8IQymbW1if034p22PWzH52uuFHjNHHQGLirjddxtpRA26eC
	f8ljNdmKh5ooFzJD9P2EuhXClJIZ7+jl+CwHbBrNnxQFBGvF7VqHyR9lVwUBPX9F1graBoIhgV2
	drt8fyZBsLGNmnvy4+SYdBnUqgMTa1KJ5+MCbkrX1TyK8sSv7uT81H2jffFabLd+xPXaOiKej0r
	yzhqssbqc+dttgIMHTcNV6CT8HOVdIt/jOswqQ9cPiDU0dGGz+fuMgmrlSYTgQX0X1IBQlX52g9
	NRegMhSaGiv7/urtur9oYMf4xgRifpQ6kfRKbfunt8IHX7CWqBAivpS/qQCoOjzVsf+K6gfDNed
	9Kj7/oGK3gqmL9P6nxKWf+/Ql9uCBUrvsbjlJlxC0mu5NICow3kT4KLx9dx0mPjWnKs5T2K+b97
	duhHmM6UKfZvoci/Hs/5BRQhNAt5jSvl1BMpnRv8letfT+HnZFXuVnQeCTJJ4BF8LmPSza7LmKD
	k5bpZtT1Be1cpSX4vKRBA7x7r6pB26WbGJaCse8Tiv9IgN83vcy5NsHVBVJ1+YaEpoHNdyn63K6
	1uJ3JxFaSA9xuDPYC0=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

