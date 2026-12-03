Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308912;
	b=PrXgok6PhJhfjX1gdPsDNBR9aNvf2JLNPypQ9g0pWA/x/ZVdp0ftnAslBwmxNpsUIMD7
	 0V/6u+HA1DmMjMFq1+UUe/urA27WMnKi/P9Eseq470atvdDJTXXU3d7yOWWWkVkb/kpE2
	 QWNAaz/5X9GwRLMvb7AJUr7J9Gm5JYE0Aqb8WSyJlwhj4LfDEyu2Qahz3K4VNkR//gSmw
	 kkjYjWOZWR52hRXpC3VHiFgSL6sCc7hRwqkN9t8TEblOyIDH2shqZwLtJLTnlO9Ahyg0B
	 DrrgAN80J6SHtp4somj5mio+wCU2dYCfUTRQ2RzuCV8ihcwxhxLE4nBSAgQj1Lsjk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308912;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TBhOnFgYVVl2vOi+wznTz0GLuxfTjokxAdQFUiJ8K0c=;
	b=RFWMPtpw8nyUFQAhAX+iR8N462j7hsajm2VQqXkJfGkwetMC8DRlQ3vwV3IsTATXy0mE
	 hY6sUxk2ThBrrljspzdF5HBkvSdP2cvaBXc0sw0YeANSWCXnykmCTdtcnPnkPJAe8JxWt
	 PHfniMoNikzxCdfT1ZAI63KTvP9wCq9Orm3NITkJCJVVb1EUOY7Uu1mGQcwrrSI1uCw6g
	 iPYRLTcy+jAEWnG2oy8XMjAoQjS8DUgEf0mnnVE4BgJpD6SyY8KwCI1Mk77IJU9DCukHS
	 Zi1LePz8wt/hvqevg8/0SkjTmeoRAaZb/beLUYJCBlhxLSnhvDVBQlxzMRcY4ZwmzaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VAEQJJGm;
	arc=none smtp.remote-ip=95.215.58.113
Received: from mta1.migadu.com (out-113.mta1.migadu.com [95.215.58.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B19E606A32F
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 14:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B19E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VAEQJJGm
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mgtTV/4SPhEw3qyU47XG341nDAbCZIiAOy85oPnANKM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308910; v=1; x=1796913710;
 b=VAEQJJGmJfUQUREfkKJm4zjbLWJFspDHW0uSXqzcVf/SpQmpU7nw6eZc/SnOlRWSBqeDJKl9
 Y2cOFvuBUN9avh6m16TTGBCFdlEqVnhTbfBlo/JGqy/vx0qjba4zkk8s1SWbtaEdKAP6sQcuQoU
 dHDih9ARa16ZBvElEvcxGL0s=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68008209e510de5c;
	Thu, 03 Dec 2026 14:41:49 +0000
X-Mizu-Trace-ID: 68008209e510de5c
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:41:14 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH slab/for-next v2 03/14] lib/xarray: specify
 SLAB_MAY_ACCOUNT for radix_tree_node cache
Message-ID: <axF_cSpKs-4U7aCo@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-3-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-3-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:04PM +0000, Harry Yoo (Meta) wrote:
> XArrays with XA_FLAGS_ACCOUNT (e.g. the page cache) allocate nodes with
> __GFP_ACCOUNT, and xarray/IDR callers can also pass GFP_KERNEL_ACCOUNT
> directly. Specify SLAB_MAY_ACCOUNT when the object may be charged to a
> memcg. __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: __filemap_add_folio() (i_pages has XA_FLAGS_ACCOUNT)
>   -> xas_store() -> xas_alloc() (gfp |= __GFP_ACCOUNT)
>   -> kmem_cache_alloc_lru(radix_tree_node_cachep)
> 
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  lib/radix-tree.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
