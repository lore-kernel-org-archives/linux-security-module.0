Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652294;
	b=JcbDm3cgIyzCHLM9eXzDtBdASfASxQFHqu3o+gZ/gDdJUb/doCkz4rqL7p6zBibVL2Yh
	 1tMa0mLFb10+UjQne1g4VHr5HrBob7qYPRk2i7TQ40AFFdBtlC1mngZ7IrNJlQrVBVVDS
	 0A+S0tNqT+V7MQ0TPhwYXW/w6VR2mFo887GMOE9diwFFeALaB8JEtNtC96YKzOOiyQPSL
	 O+eEYY79DYfbr1tLiI4qogFKW9WtT8j4Eqzdhk9qv7V78o6asX2hTcELA9QPzHZsyhO9P
	 QoShN9PzUerkrEXjCUoX+dIx+FTcEpyAKLH67U04Q0qJ6teyO45jXva46MNgiQxeXQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652294;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1tBFfeoaKQ9FKIiRS8WkbJjU6fJM/kIGMZ0I2zSYsT8=;
	b=P4QBjtT/c3Q8yt8eVN3++I7F9pmm2HGpeUQCP7kiTfdsERl2q9YQREiNmcWRU1g9Xrtg
	 ZEgF2+xx3Ntc5FlwiJqRbmt2SBYx5GEMq/qsUgerswwvS3TtHHxBLhw9kEQJrPgXFrUSS
	 3AN6fLApz5f+DKDgkazolNfYW0p7Ikwfbv4vFLWnTgf07Lzkj5dUyYVn1W2brpEfueTYt
	 NZjlphAExq1sEU/wRxNJNkzRIgD1uK0JSKz1jig++By0XSb9yQPd/68hMH5Nzds3EF3vh
	 OxFv8OPP0yCp2DmVOZmJ05/+bXmAIG73V/Gp+WXELhdGvduzcWS1Etg+XmOrvQMSo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYKsOhuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8366C606A68D;
	Mon,  7 Dec 2026 14:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYKsOhuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142A01F00936;
	Mon,  7 Dec 2026 14:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652294;
	bh=1tBFfeoaKQ9FKIiRS8WkbJjU6fJM/kIGMZ0I2zSYsT8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VYKsOhuPSVExjf/8wOvu2WOYdwvP/0jgE0uq6HGueBjXoEuj4U1oDF/2L0kIXt7FO
	 W981Rt5hkn9OW3ZTFCrBaxly0Jfawwe4qis9HL8qEhpokuwY0fzsOV5WN3JBkn2m/Q
	 hB+OxpWLvoZU3vFeafl6I61fOrgGIbMyrFS+qLUjudkbu/UML7y4RQIk6uFhZSyIId
	 7mYYb7anHs+LyBLHL1+EOuhQB+fInSFau1x+OVLMl+1MeyW9NtVTyWjlx8YeXgcrI9
	 g3Thf9t9qgDRM95gN2WOvJrso9dKjEA8VXtTLpnLvy00HNhpCp2vdVAvSB8u9wHq5o
	 h8Ej9/1Kb48FQ==
Date: Mon, 7 Dec 2026 14:04:49 +0000
From: Simon Horman <horms@kernel.org>
To: Linkui Xiao <xiaolinkui@126.com>
Cc: Paul Moore <paul@paul-moore.com>, netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	James Morris <jmorris@namei.org>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: Re: [PATCH net] netlabel: fix a race in
 netlbl_unlhsh_condremove_iface()
Message-ID: <20261207140449.GJ192805@horms.kernel.org>
References: <20261127092325.3563681-1-xiaolinkui@126.com>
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
In-Reply-To: <20261127092325.3563681-1-xiaolinkui@126.com>

On Fri, Nov 27, 2026 at 05:23:24PM +0800, Linkui Xiao wrote:
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
> 
> netlbl_unlhsh_condremove_iface() unlinks an interface entry and queues it
> for freeing without checking ->valid, so it can do both a second time for
> an entry that somebody else has already removed.
> 
> netlbl_unlhsh_remove() looks the entry up under RCU, drops the lock,
> removes the address entry and only then calls condremove_iface().  If a
> NETDEV_DOWN notifier runs in between it takes netlbl_unlhsh_lock, clears
> ->valid and does list_del_rcu() plus call_rcu() on the same entry, and
> nothing serialises the notifier against a STATICREMOVE doit, which only
> holds genl_lock.  The second list_del_rcu() then dereferences the
> LIST_POISON2 that the first one left in ->prev, and the second call_rcu()
> queues an rcu_head that is already queued, so the entry is freed twice.
> 
> The default entry can hit the same thing without any notifier: smackfs
> reaches netlbl_unlhsh_remove() through netlbl_cfg_unlbl_static_del() and
> is not serialised against a concurrent STATICREMOVEDEF, so two callers can
> each remove one address from the same entry and both find it empty.
> 
> Check ->valid before unlinking, the way netlbl_unlhsh_netdev_handler() and
> netlbl_domhsh_remove_entry() already do.  Everything that invalidates an
> entry does so under netlbl_unlhsh_lock, so the check is reliable.
> 
> Fixes: 8cc44579d1bd ("NetLabel: Introduce static network labels for unlabeled connections")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>

Reviewed-by: Simon Horman <horms@kernel.org>

