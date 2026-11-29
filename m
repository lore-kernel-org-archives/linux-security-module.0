Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929396;
	b=izT2adtS+zw6LO16AHWRr7T9oThhprsnoMXBf/XnqGsLx31CWO9lsST4CKCc0fw4a6lk
	 bNjRTDzUI48/EH+oGeDMakCw2BvlaD2ggYncgJRtWr/4lYr+puzGXS3ZFF2iSwC1azmvO
	 t2zqmt7hAxXeifCvu42yXlN1AnYgAw1Kgp1xHLkpDN4sLLX+4Yioj/Ce6xG/N+d4H7f39
	 s64ztOVnzgmwfaq7BP0xEqYgkyMyz/GsIjniSUO6k8CP3oPTdHcfocOjoLblx2icuqMlB
	 dXdivaDdgop9XfGVCzTlm+zgGdNKVate5/ZaR7h8Solg1+VOGKHhQrqJGvWkfHOS18g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
	b=PoS15JDWTnb/yUJAcsvJ4Gdr1ddIrKpkEGNV1YJwoI/Zx6MqU0blod4kpqekwo5VsJg5
	 /BnR7XMlFZdwSgx9po9o+1KvRz3HUKBePWVe1Eu9aalRau5N0GO1CAIqPaw/EoKfDn1tV
	 rihkisAbcsI8ExrEmn+kp3MVRtUHmxbKz0IjVYIxvLo/jEoa1NEoAjeZ/RTz8O5mhFOB2
	 1Kawexzp1Y2/fKaiWMDXJcQCB4TnAFva64/3R64jv9mTgQy6fZv1OMtCrwdrVSttxqpga
	 zQl50OQ7Pih1GlVYwsuDk/fCaSFa5qeZRvuMNEAOikvt6DKnm2TuJiQSvs00aY4PyCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mGWt0Be+;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA0A606A326
	for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 05:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA0A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mGWt0Be+
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4fb5d96b3so141950907b3.1
        for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 21:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929395; x=1796534195; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=mGWt0Be+ah338qt/qOVZAmCzV4dx2CZtYtMAP0/Uvp1F5hgWzVtZD/24mjrYMKWGMb
         6Sh3zILXEm75LJkwU0pfA2RGfqWCJMe30lW2adRCY6ep/F3K+aeMb0B6FROX/wZoTqMm
         mwLL8ITpuALmwjpmFfwuBRSO85rSb8VEV/quI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929395; x=1796534195;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=f/+f5JesHnUq5Dnhg5KG1B3znQ8Jl98kdcR9GxaQrXWlfGFaNfEWT7V6utSoXRV+wd
         Ggdd+Ib93niXI6jj9/6AdtuQj7oTrY8rQxiHm5I1z5jlqd5OXID9kNz4o5GEVSZ193jE
         Wmjgl5W+XlX7PAx+pGCqinZSqG26HFvok/4iXIqNC/liAcX7qOU8dFwKCwwpyQ/0FTr9
         Bk602JW7GrjpClNSSEZ8WoJywwm4M7hNFYZbtGC1lX/SY86+cvY+JtzP1vqYPPXBUiRD
         3DBuarg5pcFZSyvfuWlz1vIi/XyraR+2vna3SU7YZ5T3360+xTaq75Z5NsKBJwqFT/YG
         hTRA==
X-Forwarded-Encrypted: i=1; AL+hErF+NqdW1R7xwiHdtedlldiI4ei2FyASd3Jlvgl9uuMUStCPjhG4LwgBX08NNLzzGGkcIqfes6F97SR8EMQhnikgfzvWa/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cz+WNnY/yQ2N9v7a714XGySOgNUSd/blcUTZqMdkk/GHdshLf
	hru3jHuCZdm6lQWxjjJoxQgAmuJuX6ST/TaibOmNzdkI+hVqHCHUXJZm0R7af2AUZKE=
X-Gm-Gg: AZFdTZcFhaJCHEtn7REoRrB5iyufbu15NkCLKhfGfjzY+VV8vKkMjQRtXzFgsi7x0bg
	iurJnKIaPN2q+DQ9tC7S4fyWclyW7yQtjCca6i5yz7QLPl9I9tdao+ubdtkePh1tRf/OJF9B+P1
	SPf/ztIIFavkoqUeMBCXqsnREovDtv1gHXJD2WRm35p6KSj+SsL1aTG7Cu4b6ejisiqqvGiyAQz
	zbetvJm8aMN9MUfSMTWWl9VLFruzqMEzA7iGL6gsFiMch3FW8VQB5WXqBDHzpRtgrPXd//EWCag
	KrzQXN20IuRByP6RNSnak5gCXxereedXCLvUPx5+JteRTlCF0+PmL2eSqKAHMEOVoHttxIOfcqx
	CERt9EmBjWnpfbitKwmGPhlK1ne8NjjKFgEvTb8VgPZ2UmAC5M3UGL+kv3QBoZTRYk1xUn7t01M
	EOeOJkuLVxMlUzZoOst5Ifh0u20Tp58BwEL34sPqA1L38T5PP+cVH1kUc3CGlsikJf/XQajybnN
	Fj+DV6Roj+4LJ3s05hynixXs08XX5avAHmwl2tilhylKWmo/nMa+jxk/vBmVd9mc9pbUYqsYfmA
	u7C3rvaFbx9U/qU7DVmk2ITDsXwhou852MsDCbtgOOTqcDOLFbk71LwjFR31kNSzlUOZ8D41uKS
	IU7aPQIypCotO9/rNJAbW1YV6KtjSpgBzutHKQ0pbYwaLtgXonxf4cqCBus08oJn6YZlOFP3eKo
	SB5NztG1ZiyYrJ+GWTlnLWYFKnqO8CiNVcKF1CivWD0xM4N2Wtj7PkhrxsXE75cK9FUzFej+m9v
	gf5JoGXEu94hJYvoGncvqE=
X-Received: by 2002:a05:690c:9986:b0:8b4:c8f1:666f with SMTP id 00721157ae682-8b52047a8a1mr106267807b3.17.1795929395170;
        Sat, 28 Nov 2026 21:16:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm114089737b3.37.2026.11.28.21.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:16:33 -0800 (PST)
Date: Sat, 28 Nov 2026 21:16:29 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, Niklas Schnelle <schnelle@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev,
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-um@lists.infradead.org, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
	for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
Message-ID: <awu1LR649K_1PMrJ@chrisdown.name>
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

Hi Harry,

Harry Yoo (Meta) writes:
>While I tried to make sure the sweep is exhaustive, there can be a
>missing conversion. However that is not a correctness problem:
>the objects are just no longer charged to memcgs. Patch 13 adds
>VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
>missing conversion.

This series looks good, thank you. But in terms of documentation, I
think we are a little bit light on where the SLAB_MAY_ACCOUNT
requirement is written down. Right now it's only written next to
SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
adding __GFP_ACCOUNT won't see it. Could you also perhaps put it in
the __GFP_ACCOUNT comment in gfp_types.h and in
Documentation/core-api/memory-allocation.rst, which both still describe
__GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
also still says that only KMALLOC_NORMAL objects are skipped, so that
could be fixed in patch 14 as well.

I wouldn't block on that, but it would be good to improve this. I've
looked through these and am happy with them, and have tested where
possible so you can add:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1, 13 and 14:

Tested-by: Chris Down <chris@chrisdown.name>

Chris
