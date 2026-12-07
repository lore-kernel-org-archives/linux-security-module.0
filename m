Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652015;
	b=hkQ5uhwp+2+qkvr3TTYr4vojBea49OH8MvexbmBrx3qClqFUTwhOTyXOXZpzsmCgoDES
	 R4zQc5EtunUYQaoKRdoSJa9fYFq0kZ/ehbHJoY0K5xfePqevt1QeAMlMS4oPjkhwHOpyL
	 OELrOqJ6O1e/L4zFeE9s0bJNigmx9kvNf42ltcp9bdiv/nTgNKujS96uKkFvc7WBiJXA6
	 86Zwks68D1H8wuAKtqqOIV/xpLlzFf5tXl+Hpz+1WUqVfkS7A9xtQKs1lynVb40GznZpU
	 F6U55f1l/K4rww4neIDNibv3jJUTZ4ySdyNnfpiNzDVGuMPDZS3p04v/GLjeLUfw1Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652015;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7lbgHzK1WXzHDioOwRfCAldRyb38B4SZNi5ghLKlZUo=;
	b=wUtMpiJ8aaq45gl1Sf9m/osfHYWdyHUedY4u+qVolE1BQ7tfuM02cTMVEE1aGnqDdTbn
	 Ks3OzPPdoaXSEKqZ135EJ2dTcTGwb7W5G2+U06VBxgGTQuq0265GEF3OVfqVdIAADOsAi
	 T0PAm7STlBIIrAFXkH2aYjSmJhcQ1lQTT4cjOwTg8GK5OXby99Pe0A6V1ASh4ZP3TM7zc
	 qfasnSOgVYvUTW+7JjmioDriIA+SrWhLGxU2NrspKvI8h/bL6cHcdLU/RnII0f3p90Rvx
	 FQvaZVUH9fqHIxDhFqipPMV26gGM8iMxdWofjS2tswkx8SFtjrAnlja4MHEPOIxfzTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbngxwLP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785C2606A32F;
	Mon,  7 Dec 2026 14:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbngxwLP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404B81F00936;
	Mon,  7 Dec 2026 14:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652015;
	bh=7lbgHzK1WXzHDioOwRfCAldRyb38B4SZNi5ghLKlZUo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MbngxwLPDlYqZjXgeujn99HnT/Uyz50Ycv01pGrp60l77QYS3qXtWequUFPJLSFom
	 dTE70HnTbrWIbzpOauGgMbjEq7kcMzah9faDqtnXyzw893qVJ+AMpvJq9qrAX/2cdT
	 yhWFs+sOfdj8F54BKhmPwtDH9nw1oWAOEGheiK6KvEjJ8WHXEKO16WO+b6uIBDX3yo
	 vk31qkohJhANHKTcuDzg01wXLdMfRfd6gk2yQ6wG5lwXTzzzIvAT0FENNFBN3TdBwx
	 njoCrnhyvGI8lLANOZC9fre6VV1oHAwG/+aWnJPMs6nA11EKriV2vl9TAP0U9ArUpu
	 gsKUdbs+AEwMQ==
Date: Mon, 7 Dec 2026 14:00:10 +0000
From: Simon Horman <horms@kernel.org>
To: Linkui Xiao <xiaolinkui@126.com>
Cc: Paul Moore <paul@paul-moore.com>, netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	James Morris <jmorris@namei.org>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: Re: [PATCH net] netlabel: fix duplicate IPv4 entries in the
 staticlist dump
Message-ID: <20261207140010.GI192805@horms.kernel.org>
References: <20261127092325.3563681-1-xiaolinkui@126.com>
 <20261127092325.3563681-2-xiaolinkui@126.com>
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
In-Reply-To: <20261127092325.3563681-2-xiaolinkui@126.com>

On Fri, Nov 27, 2026 at 05:23:25PM +0800, Linkui Xiao wrote:
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
> 
> netlbl_unlabel_staticlist() keeps its dump progress in cb->args[]: the
> bucket, the offset of the interface in that bucket, and the IPv4 and IPv6
> offsets in that interface.  It clears iter_addr4 once the whole IPv4 list
> of an interface has been walked, so if the skb fills up while the IPv6
> list of the same interface is being dumped, cb->args[2] is saved as zero.
> The next round resumes on that interface and dumps its IPv4 entries a
> second time, which shows up as duplicated lines in "netlbl_unlabel -l".
> 
> This needs an interface that carries both IPv4 and IPv6 static entries and
> a configuration large enough for the dump to span more than one netlink
> message, but once it does the duplication is reproducible on every dump.
> 
> Clear both address counters when an interface is started instead of when
> it is finished.  The skip counters still have to be cleared only after
> their own list has been walked in full, otherwise the offset saved for the
> interface where the previous dump stopped would also be applied to the
> interfaces that follow it.
> 
> netlbl_unlabel_staticlistdef() dumps a single interface and never resets
> these counters, so it is not affected.
> 
> Fixes: 866358ec331f ("netlabel: fix our progress tracking in netlbl_unlabel_staticlist()")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>

This patch seems to be in reply to another patch.  But not arranged as a
patch-set. In future please chose one style of the other, rather than
something that is neither.

As for this patch itself, it looks good to me.

Reviewed-by: Simon Horman <horms@kernel.org>
