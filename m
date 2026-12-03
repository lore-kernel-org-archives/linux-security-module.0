Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309665;
	b=BDPDfoY+NiQxqy5yUICcBUPoZo9uSplZdkSgrmrWBbQB55aWXExsDC0eZdfeSB1Q+eeU
	 bM+WqfunI0/f33hXUumSjfershnfhpzkKHUBcHNZ5rFYOM1j5B7JSNpOlBmYIr8E52ycw
	 hzAHf+D+Cy61/kEuhN0wl4HfUDc+XNX3QyqTPIRx4FsDOognmqCQ20l96fi5TvGNVSl4t
	 yJ2lHCqIrnOeiBZQ01OGDY29gH93SXevfMkYSkyV0uTVf01UDlixAwVPQyqVtJCBcryNj
	 hAGiituOXOuD2HkpAt3O9pFG0l+JnBGVIl6WWyN0qtuNi4xT48rpRakgyMOMCmiYvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309665;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vr+TtZJgfVmeIhXaLogqILLBoPcEPlzoj9fxq4BzxU8=;
	b=i/Anh7ayRojjWhPR8hAVXDYSrAMzxYPkvCueMJts8q4rmtTlGMkV6IKgcBfcFPoUamKf
	 20bbkFVVQZBbo2LmivbFROojiTcIVZ++g5LchMPo77L3E3wjcqvnW03m8nf4HQV94mM1j
	 Q9VeBtMVa7rn3XfzpDedz3nfquIb6kpeKggcQxf52sUXSwkcCcvI+KUy+m4bsBZXnIRUq
	 oZgqY+t4lyy2fs5FcmagwGX3oA0kSSzd+B47yG0UxzAiFCjYhDLoLcKPXCRz6FaprJs88
	 72eb1IlICF3m2puCImA/SUpoEjuHU7tXdlgtlEqzLhzfABT+ppauYW/ESttcbQvhdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XlE+oefo;
	arc=none smtp.remote-ip=95.215.58.92
Received: from mta1.migadu.com (out-92.mta1.migadu.com [95.215.58.92])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8724A606A334
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 14:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8724A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XlE+oefo
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iwCUXFDxQLBnDBnEd5fjt8hGs5mZYn7dX3009oDR0Xc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796309662; v=1; x=1796914462;
 b=XlE+oefo76xGVjyt8GZTxEP3yiXheoP13flppAaQrzvDp7WVDDDj4VAn89bBI6jDHZw4EbDp
 e9D5jiYVJjaPxhzPxW0gaY7vmEzKeAjJjESkLj3ZVldTdPbKz5Wrk6/Ny8FNNAVv4K29yKgwIvg
 CQy6IENCjNo8cxMc+bRnngNc=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2d3019dcc0b60f67;
	Thu, 03 Dec 2026 14:54:22 +0000
X-Mizu-Trace-ID: 2d3019dcc0b60f67
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:53:47 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH slab/for-next v2 07/14] arm64/mm: specify
 SLAB_MAY_ACCOUNT for pgd_cache
Message-ID: <axGCYYL4G7x3jnQz@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-7-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-7-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:08PM +0000, Harry Yoo (Meta) wrote:
> When PGD_SIZE != PAGE_SIZE, user PGDs are allocated from pgd_cache
> with GFP_PGTABLE_USER, which includes __GFP_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path (e.g. 64K pages): copy_process() -> mm_init() -> pgd_alloc()
>   -> kmem_cache_alloc(pgd_cache, GFP_PGTABLE_USER)
> 
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Mark Rutland <mark.rutland@arm.com>
> Cc: Anshuman Khandual <anshuman.khandual@arm.com>
> Cc: linux-arm-kernel@lists.infradead.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  arch/arm64/mm/pgd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
