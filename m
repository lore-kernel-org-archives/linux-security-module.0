Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312874;
	b=LUn3iigsA0aVEPjCuDJ/gQtotbIzLJ+FmDam4IS1TNfUEZPTybldG0zWVliAwHW8Y7eo
	 Z0n7AGtt+AIDGTxyXpIUxzTHRubw7TpRWV75un5iq9cGD5/6BkOrFO23pUZV9vw2rXnYS
	 i35pCIPU96c8K9JD4RoceQis9bKrhnBCnUH/tg74UfMgfNxyd5cgh9d3CDyNaKEmciV+a
	 Ps64D3fjHi2lU8UKwDA57HZ1cAdvY9Ww3bjtmVUQ92ULwQm6Wr2Dz4YnasC/X0572vKne
	 dzRurwOAxkFk0CScoo0l82qtoZzyJ6ntKQGbYQSnTXPNcrwgSQt4U1rALOr2dd/cWRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312874;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iVqFyx4eEKm5axwDGZ5BFHB9motCDI788uXhTdfQvRM=;
	b=LvCpiLSOh9YgHvRFBaCzXcgOLfkzjvgRA1ui2zIWC82JLFgjHZomhmYL6vA0MiFT786b
	 B6zWgfkh8pOMAqIQR2AU89DqWXWoN0wgNGSdkn7n4RooUzr0SDrPnZ93KvnCRekv3r0Cm
	 qHYO6pqSMSFyjovrSc/mOHdj77KxwIVUvNgS1Om/eRhV1ycdEL7OHmSE5uJKg+gXy5ees
	 N7FGss671yUnkDoixVAW/pdHgnC6tPI/YwoFiKJNQBGJRUkFQZMjmzmUdJ2/++4n/MdgD
	 qqkFO5eUCQVgn7ri//iyrH4QVVguRk/FD/FEMfGr/VgS8HmG4ON2BSD19VRBeqN7N8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="pDDcZBE/";
	arc=none smtp.remote-ip=95.215.58.106
Received: from mta1.migadu.com (out-106.mta1.migadu.com [95.215.58.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7490606A330
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 15:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7490606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pDDcZBE/
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QqlQlGmxu2LmbSPTp+tsr/hojjHy1g55TMpi9cmZi68=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796312871; v=1; x=1796917671;
 b=pDDcZBE/glkqrdCAdO+BFIrrTWE/U9mpDPOAsoOfnUG98WVr71Juuo2r3AkQHQrbdZj+kDBZ
 22e4pOx/47fQIruHawyGZtn+BnD2D00ATEdxhGhRLUurdP+3F2L4GcNR1S0mQHItq7skvYY54Qx
 tu/iOhDNLtQGcyQh8hSonGqE=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 339cfd8b1d3524c3;
	Thu, 03 Dec 2026 15:47:50 +0000
X-Mizu-Trace-ID: 339cfd8b1d3524c3
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 15:47:25 +0000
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
Message-ID: <axGEqynYEexukm46@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-14-7c680f02a734@kernel.org>
 <axF1jxUBKq0Y00tw@fedora>
 <axF7O_lIG4zf9L-9@thinkstation>
 <axF9JUMywglaob8D@fedora>
 <axF_9PFvl-Ypa9dD@thinkstation>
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
In-Reply-To: <axF_9PFvl-Ypa9dD@thinkstation>

On Thu, Dec 03, 2026 at 02:46:49PM +0000, Harry Yoo wrote:
> On Thu, Dec 03, 2026 at 02:36:57PM +0000, Hao Li wrote:
> > On Thu, Dec 03, 2026 at 02:27:25PM +0000, Harry Yoo wrote:
> > > On Thu, Dec 03, 2026 at 02:17:21PM +0000, Hao Li wrote:
> > > > On Wed, Nov 25, 2026 at 09:37:15PM +0000, Harry Yoo (Meta) wrote:
> > > > > Now that all caches whose objects may be allocated with __GFP_ACCOUNT
> > > > > specify SLAB_MAY_ACCOUNT (or SLAB_ACCOUNT, which implies it), stop
> > > > > assuming any cache may be used with __GFP_ACCOUNT. This avoids wasting
> > > > > the objcg slot in slabobj_ext for caches that are never charged to a
> > > > > memcg.
> > > > > 
> > > > > Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> > > > > ---
> > > > > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > > > > index 193b5a03bc47..464695504248 100644
> > > > > --- a/mm/slab_common.c
> > > > > +++ b/mm/slab_common.c
> > > > > @@ -367,12 +367,10 @@ struct kmem_cache *__kmem_cache_create_args(const char *name,
> > > > >  		goto out_unlock;
> > > > >  	}
> > > > >  
> > > > > -	/*
> > > > > -	 * For now we assume any cache can be used with __GFP_ACCOUNT and thus
> > > > > -	 * may need to store objcg pointers for objects
> > > > > -	 */
> > > > > -	if (!mem_cgroup_kmem_disabled())
> > > > > +	if (flags & SLAB_ACCOUNT)
> > > > >  		flags |= SLAB_MAY_ACCOUNT;
> > > > > +	if (mem_cgroup_kmem_disabled())
> > > > > +		flags &= ~SLAB_MAY_ACCOUNT;
> > > > 
> > > > Btw, say maple_node/sk_buff/... could be merged with cacheX before. After this
> > > > patch, cacheX loses SLAB_MAY_ACCOUNT while we still set SLAB_MAY_ACCOUNT for
> > > > maple_node explicitly, so they can't be merged anymore. Not sure if it matters,
> > > > though.
> > > 
> > > Hmm you mean SLAB_ACCOUNT and SLAB_MAY_ACCOUNT should be cleared at
> > > run-time during merging decision with cgroup.memory=nokmem? 
> > 
> > Ah, not really. I mean, assuming kmem is enabled, before this patchset
> > all caches have SLAB_MAY_ACCOUNT. After applying it, some have the flag and
> > some don't, so `if ((flags & SLAB_MERGE_SAME) != (s->flags & SLAB_MERGE_SAME))`
> > in find_mergeable() might not hold anymore.
> 
> Ah, I see.
> This is intentional and benign I think :-)
> 
> We don't want to merge cache X and Y when only one of them has
> SLAB_MAY_ACCOUNT as that'll bloat metadata size.

Yeah, you're right. I just happened to think of commit 08c78a6d33af ("mm, slab:
rework KMALLOC_RECLAIM handling of SLUB_TINY"), which drops
SLAB_RECLAIM_ACCOUNT under slab_tiny so that caches can still be merged. Still,
memory savings from this patchset should far outweigh the slab merging we lose!

Looks good to me!
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
