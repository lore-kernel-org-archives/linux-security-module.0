Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310152;
	b=3XgFIX2j9djVLEhuvoNd7JoK228dnmEQXlaSe3LcWKTQL2A7H9IPc6cXGjFZ1d1aSTZ3
	 A8Wq+AeJpThN+HJToInklAGb/SvKeZ+URtA/Zblg9IDjboNvimXoxUC+RXQuXA0/rhbAC
	 +h9uk0f4zqmXKx0Y0epZ2rOlc7X+RJ/LlUCOBHTtciZKfmo6HPQQWJ2nO+ttjRkNyuF+u
	 PCcwyoDpD/+9Oyg02xYxxBpZBh/tNJvO7xsV/eoZzskrT8zBpQ/S/qNmiHOV69usE3F91
	 8z2lpTY6E4jbD1cuRw3wvyQS1/byOxJ72dyCTUPojWdQgi3iecSzm89yEsXaFwtZDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310152;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ahkvBuSObCrPzJqDGpc9LIveICW28dufuhf4Fq01vKo=;
	b=RT8jQNRk4jTGpiD1IJojIE82keJFeL4kOh+qfqxfSw9pTxv1LnXO0WngFHK4nslaa+lp
	 2XIA81FCfOP16L4HCc9kgxL/Dbsndw0+uHPw+yyJcBAb2r3uV2/8F/r2o4NFpES9aSPep
	 dPpOkQ5AETImyP1qa1jbM2oj8+UTeqkYorGGj12axR2xrERrooVgk1ibiNJMyqMW0rHRs
	 6WaIrOltaGU/GGfowonr/jPqz5fPTPKjVIJaTVTeJBQjTCfPztI/gC78P6tNrzQzjbeAw
	 wASmNK+22vr28d/hVMjBbfB2bzMm05nl2+F/Min/mJeopRNFZ7ZTaV2Z629rvp00i9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="qkBFz/Kj";
	arc=none smtp.remote-ip=95.215.58.48
Received: from mta1.migadu.com (out-48.mta1.migadu.com [95.215.58.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE17F606A695
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 15:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE17F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qkBFz/Kj
X-Envelope-To: linux-security-module@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T6/oxiQU1IuLM9EW5X0Sv8qcb1Ys/0XOSNuqJK/tMT4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796310150; v=1; x=1796914950;
 b=qkBFz/KjPTemPMc0QRWS1Q+DidvLNwx/lN0YgF8znYziv+o3XA/cnw9qad2GBr5rm8QdZMWA
 CoPPyamwRbqqim8l7SW1LBwyPSDQOgxTa2pePD9hKmutedHzHb8op5B6hmiEFT0CCBHgmvWpEc7
 FqeiAmIEWBXyC2Arby7AcoUA=
X-Envelope-To: linux-security-module@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 032807d8229c6890;
	Thu, 03 Dec 2026 15:02:29 +0000
X-Mizu-Trace-ID: 032807d8229c6890
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 15:02:02 +0000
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
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>, linux-um@lists.infradead.org
Subject: Re: [PATCH slab/for-next v2 12/14] hostfs: specify SLAB_MAY_ACCOUNT
 for inode cache
Message-ID: <axGEU_WtFGtDDxNs@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-12-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-12-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:13PM +0000, Harry Yoo (Meta) wrote:
> hostfs inodes are allocated with GFP_KERNEL_ACCOUNT. Specify
> SLAB_MAY_ACCOUNT when the object may be charged to a memcg.
> __GFP_ACCOUNT without SLAB_MAY_ACCOUNT will not be allowed.
> 
> Path: lookup -> hostfs_iget() -> hostfs_alloc_inode()
>   -> alloc_inode_sb(sb, hostfs_inode_cache, GFP_KERNEL_ACCOUNT)
> 
> Cc: Richard Weinberger <richard@nod.at>
> Cc: Anton Ivanov <anton.ivanov@cambridgegreys.com>
> Cc: Johannes Berg <johannes@sipsolutions.net>
> Cc: linux-um@lists.infradead.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  fs/hostfs/hostfs_kern.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
