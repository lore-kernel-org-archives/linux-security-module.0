Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308666;
	b=lf5nCdOP+7FybZMxaeq1ygp3ogGSZJPd/JcS/WlFV+vmVvV0fQYeZ+3v61ri11B3Mage
	 D4T6RneCGs3Z/jT1i5JAT/4JJg1cyV+5OejW/9iGXrXTofhtAf5txhOgNW/vqfQa97HQo
	 OTy6Mznek0YnOF770afjEYz5JBrskFxut1aHBaeliNXyBsMl/Ck3hSYX36anaNeG+AAbI
	 nyXAkLNtsZzxWm0az7x+aD6uy9viV7MFKC2jzCfw6oIZoWcgZw9e///LyltNsYgF7M3ww
	 rNRsoAhztCppn2w2zFI7dlshtccqjNcCaC6pO3J4X5uMQmDAAyCo3XMrEslTpLPqbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308666;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u/sZ43CtsatgcLByph+Mszo24qr8McsuK03/fpBzrCs=;
	b=AR7q5ompD0nUUq1Y/vXbOF387UhCJR8BnKslTsyfxZnM4QonXgRclJb6Z9dpKD+8vT/4
	 SgpB6MS/Ad0vN4+F4RUnOCWBR3hZG344TJ56ONDlxl/64DhQBW9lr6Emcu+ObQ+/glM9U
	 Ohgw8i5cnoCppjAeKS781QAkXRxPGVZ+KYqk0JFCjQXa7jSYr666sK1BL+nEZ1hmHeUiP
	 V/v39Oehc4DR53oo4odk5NEgZvUvMPZ231VJaSoJVy9V9o7KwzdnqGUY+dqneV+UwVR5R
	 epPsdIGCuDCJo3RtFDRe0mn+sFydNkORYCeBTYfrdxp8jcPSHblN6YOm1wQz9Y0WbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iqcgrCtn;
	arc=none smtp.remote-ip=95.215.58.25
Received: from mta1.migadu.com (out-25.mta1.migadu.com [95.215.58.25])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FB2606A685
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 14:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9FB2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iqcgrCtn
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3tXayMbI/mYd3TxIlp6Hqm1HgvWj3yM63x9AbrEnjCE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796308662; v=1; x=1796913462;
 b=iqcgrCtnSGIhv7kR2cVyR/FOMY+O20JonQQFG5lOnT90rwztW3pIZPMg2FbHIjjy05N2V7gC
 fNzQqtPxONFAxCqsTRPtpgyQ2coPhvdAhDNSKiA6H5z+wjLYCc2Sg9khm9Y9Ib5aKRn/Rb45aCl
 aulv+XTc5mrfZoSsX+Q68qZM=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7f613f6d896ef488;
	Thu, 03 Dec 2026 14:37:42 +0000
X-Mizu-Trace-ID: 7f613f6d896ef488
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 14:36:57 +0000
From: Hao Li <hao.li@linux.dev>
To: Harry Yoo <harry@kernel.org>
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
Subject: Re: [PATCH slab/for-next v2 14/14] mm/slab: do not set
 SLAB_MAY_ACCOUNT for all caches
Message-ID: <axF9JUMywglaob8D@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
 <axF1jxUBKq0Y00tw@fedora>
 <axF7O_lIG4zf9L-9@thinkstation>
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
In-Reply-To: <axF7O_lIG4zf9L-9@thinkstation>

On Thu, Dec 03, 2026 at 02:27:25PM +0000, Harry Yoo wrote:
> On Thu, Dec 03, 2026 at 02:17:21PM +0000, Hao Li wrote:
> > On Wed, Nov 25, 2026 at 09:37:15PM +0000, Harry Yoo (Meta) wrote:
> > > Now that all caches whose objects may be allocated with __GFP_ACCOUNT
> > > specify SLAB_MAY_ACCOUNT (or SLAB_ACCOUNT, which implies it), stop
> > > assuming any cache may be used with __GFP_ACCOUNT. This avoids wasting
> > > the objcg slot in slabobj_ext for caches that are never charged to a
> > > memcg.
> > > 
> > > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > > ---
> > > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > > index 193b5a03bc47..464695504248 100644
> > > --- a/mm/slab_common.c
> > > +++ b/mm/slab_common.c
> > > @@ -367,12 +367,10 @@ struct kmem_cache *__kmem_cache_create_args(const char *name,
> > >  		goto out_unlock;
> > >  	}
> > >  
> > > -	/*
> > > -	 * For now we assume any cache can be used with __GFP_ACCOUNT and thus
> > > -	 * may need to store objcg pointers for objects
> > > -	 */
> > > -	if (!mem_cgroup_kmem_disabled())
> > > +	if (flags & SLAB_ACCOUNT)
> > >  		flags |= SLAB_MAY_ACCOUNT;
> > > +	if (mem_cgroup_kmem_disabled())
> > > +		flags &= ~SLAB_MAY_ACCOUNT;
> > 
> > Btw, say maple_node/sk_buff/... could be merged with cacheX before. After this
> > patch, cacheX loses SLAB_MAY_ACCOUNT while we still set SLAB_MAY_ACCOUNT for
> > maple_node explicitly, so they can't be merged anymore. Not sure if it matters,
> > though.
> 
> Hmm you mean SLAB_ACCOUNT and SLAB_MAY_ACCOUNT should be cleared at
> run-time during merging decision with cgroup.memory=nokmem? 

Ah, not really. I mean, assuming kmem is enabled, before this patchset
all caches have SLAB_MAY_ACCOUNT. After applying it, some have the flag and
some don't, so `if ((flags & SLAB_MERGE_SAME) != (s->flags & SLAB_MERGE_SAME))`
in find_mergeable() might not hold anymore.

-- 
Thanks,
Hao
