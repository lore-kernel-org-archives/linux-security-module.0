Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907724;
	b=5aDH1V1/JFQu6/fKhhSNgbcV96TJZeYTT31ch8EeZ4nlcvyOx6IaIjdi8fMMjYijr8av
	 wcwDNeIh81M2uDBYN88wRiOB1m5FoNJj8KIKA+PFCltrjkadnCpWxm1FOep02Nk7REFSN
	 Z/yJLoKM06Qqx6f1+1aHYouSLJ90zVd3ENSbwCm1jQGCB7nwPljuHOSwteNNTBer/DPDl
	 UvvPVs9kj/B6b5AdnslCXP5r1qPC5M/7hAskVFpw/GtTpfTy7zHhC6ZY9ukDJaLimeCcx
	 DWvk0P0EJhPiyqmP/Qh4S1gyqFx+7/WM3zwKaIkrxgFxDLxzIwLstG0v/F9iUo5WKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
	b=385pi9zjPCj+jXp4rW1DZZyN6q8cqg3l7tlAjM88kKQAjRvrywMPE5zqpRJXWZmCbOGv
	 wh6dkJB8SvdqwXYK8a+IIy+fzGXnXxyDy73s4Fgkqc7ZEJEUVqgjLLUur4SQJK84ufb1r
	 2ycQ/KLkFzhmL6yP2ibHPUOecuv8KUV6zlGY1ZJ/tQn6LGT9mBMgiOTWt08NuNKjZu6i6
	 JZ24OwuRBTzycf+F/DTkchBrYkd/28UJu6SS5q050LCpk0nCEKiV279SAsUkmNgfmdXhg
	 cEio+mg3zDAB/MgvO2j53l5s8OINlSbnlFygj5jWs0PE9a7lvc2p2SeYwvhx+0CBErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IaLcR/tR";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40664606A32F
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 13:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40664606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaLcR/tR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so14575385e9.0
        for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 05:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907722; x=1797512522; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=IaLcR/tR5a4ChiaIZTfT3Gx184w5el8i6mWQWUdFYXhuQqmujmt0NXU4MwyBPvaspK
         EmFmCHS2rWNK5/SJ81O0c8K1gaaw/lkzz4BbDEyzFb63gvyK8GxB7UveC8Cg9U0pDb0C
         P5GExSG1yWn7A531EXIAS4Dplc1JWveh/TOSnuOevPo7uUOrgk1gvLLTXipaLVTZk9Xy
         ksakOLstPDt94gyOKDJeFI8j9owirms3D+GCBJoIkNrq0wif21nCyfpUlwUreNDXT3aC
         USvZntFYqC1dTHNAZPmiVkDkrC1aW1uBQRbFYh/F1VxdlvNj1rx/xRrluOwDfVEayPzq
         GIaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907722; x=1797512522;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=AOgrEumMoymKrdDrbO+JzqxMEjBWf1ebPSrt1CCAUCj1h1V36NFSkDW9YntREvQZYn
         aS5Jl7htpKDkVvIOQCn/CKVKdcV1tWyt1mA51dMYuZSV/Mj9T67Zt8ryl8Ysz8koaIuO
         myou/5rWZYypFfR611psB4QiTzdziXDUCIyI1DCE9liCywkToFIJOKkXl4n1mQdTNvZC
         n8LNvmWOXpQ7eSR9H715mx3pfYSlEL/5Ti6WsjYSu6IwsDY/sSFKDIVdwIFpYW7IubTK
         sHw+4EwUlh1CRcI/5Aw6u71g2up19c1Cuin2xGmkmU8Q0mTzq8WqQJVOhOFgVskPocVd
         AztA==
X-Forwarded-Encrypted: i=1; AL+hErEdNS2I4il+IKsLW/HJ4uA3NbhZLPdTDVo/PjiIzBBIgMIRZLfYyzKJljoawK6w7ZPhwfiJus6scBsuYYNar8LYg0doft4=@vger.kernel.org
X-Gm-Message-State: APuU4Z83omoZ9+4+Gpn+ulHQRhKt5NmO8+1b2viy8jyz2EeHWQnyiiKQ
	eS/S6r8fR4PfmJ6uK1AoMDF0BDX1NQo7W2FPNIcR9mLVuS1OBgsVQ/Ck
X-Gm-Gg: AZFdTZdD/lxJRrkZVxpkvwCcSspeBIaqZir67hmAyWTqX6gTdCHLsieSsm9AQESzJEA
	Y49DPC0tZ/3rgpQ8YmqX2IFOv+jdAhpp8MY9Z821cMo32ebgSJUSckuhAvCq0gig3E9w7a8egZs
	yRWFVLLofRF24IpNVh6DCSCe3y6icvszGGmR7lPLoCo4Q2jWWiyCfXfweVlTNrv3P8//FEJKLYd
	9TvL7PfB2pgE2EEAwfHvTofS1NdZ1z6BQT/K78ioVVAek2c4PGzz2AfWciJZ7RrveEUBW77whkN
	9gMirl+u3DeAyRyDmhE6a6C7Obi2PnSCTTUz9dVFSO9JYZbp9Vvv59Sej0Kum+7w4HyzIPvyKmP
	GH37CmNoTGXWDAaRG9dFT3XBg8GLBbktlhLHQVbKloEv9hHycjucNwot3z0CFWkwf6kx1DdaoH4
	PQm/8VHOc8M5bDB28Z6L7aWO0skmxSO4JgMhfBSKpUl4JN8I+HLFQ7cH2dlXQpR6CeN6+ncv2ZI
	sxlwkJ4kFKxiBM0oDAo/JmJSK6S2jF03VgW6uaqkhvJWGu9wwrSmiDqEa3ABoexqcX7OajiiD8T
	KiNTsKgd0jq2ruqrffOQQ+E=
X-Received: by 2002:a05:600c:4514:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc1d2769a3mr32977505e9.34.1796907721325;
        Thu, 10 Dec 2026 05:02:01 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm58921815e9.9.2026.12.10.05.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:02:00 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 14:01:55 +0100
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <axqiwxCKHKxgT8ns@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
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
In-Reply-To: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.
> 
> Nothing is really leaked if the trampoline stays mapped, since
> get_uprobe_trampoline() reuses any existing trampoline which is in
> reach of the probe. The failed optimisation has already warned as
> well, so let's just drop the warning on do_munmap().
> 
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Jiri Olsa <jolsa@kernel.org>

thanks,
jirka


> ---
>  arch/x86/kernel/uprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..f3e99ec2c635 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
>  		return PTR_ERR(tramp);
>  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
>  	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
>  	return ret;
>  }
>  
> -- 
> 2.56.1
> 
