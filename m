Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026380;
	b=EZLFeJtSe9X60e1xahpmENaOLHm3dAfjaIoWeVKHp8lVfbDrhrLIlGHdZFsRfxnpnry7
	 U7/5KpNh2jHCfELywZUCdkWQrk/WvkdTja8acU9b1uCjcooZK1VJRxqJjduGK6L5QXlFi
	 xpRoSbNajP8yew6V4IDsZ9eim1Ie6k9qrMvJIryiZ/Tpg8OkcNHL7l+cIlfBQ5t5qmyL9
	 ObVna1Juw6ygAerAYNjvoEtzli2DPSqZLZufgGWm1wVxTBZgwyzDFTSJDK90C3OE1Crr6
	 mJnUSQsscdTc/8DHLNRMXmG1vxvuZboo347MkkgiEB+10HnEi7g9QEv8nSO4zd0rMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026380;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=858VUaca7IGGJBeRjtHhsfXTR71Rjr7QSqnpq0qseV8=;
	b=16OIhlOzgz1bp4wyHvXoCrpW5G/9b7tYROMgys3eOxWM9U+e1ik0S1X+ur9VXW7LNzju
	 ZxLZNb6eqslZSn1cOz4snEhzaBXNjq0+GB6HWVyUM9eS8bqlWRmcaSvdHjxzQHls6pSyT
	 IuVBG9pR5xKQwPbvoBuYRRAofJ7ZzO+OezDMXYNWfG2AWILRlM1seo3yLj0Qkwei54kMh
	 K6k7B6ELAbDHRSRh3lUtqVoQqsrtYOoAOpzjCLrg0FEYUtHbbBE0elijDdBLEWgj2M8iV
	 sqeeBOlHAExw9G1ewe+99uRrethpBDgJ+bJJfX/IwxxRPMKMTc+ev09TWEuE1844SZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=kqR7ndIs;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F92606A31C;
	Mon, 30 Nov 2026 08:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F92606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=kqR7ndIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=858VUaca7IGGJBeRjtHhsfXTR71Rjr7QSqnpq0qseV8=;
	b=kqR7ndIsR2fMZ+y/mnnrRI+ApziAFPJ25LNxzVSdHBV3ZtqPZkD7VFLJZGi1Po
	+WGrTC9Pm/tBeab2egj8s7K4kE5Fvy1f0dD30Z1qqLdk8LFCTM7Lhktu/N0vsADP
	XAiJn70k1OvgnDXqhBUIU55r2DfU+z0FzGjA88+QMr58A=
Message-ID: <345b2a78-b829-455c-9cd1-53213234eccb@126.com>
Date: Mon, 30 Nov 2026 16:11:57 +0800
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] netlabel: fix a race in
 netlbl_unlhsh_condremove_iface()
To: netdev-bot+sinfo@kernel.org
Cc: Paul Moore <paul@paul-moore.com>, netdev@vger.kernel.org,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 James Morris <jmorris@namei.org>, linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org, Linkui Xiao <xiaolinkui@kylinos.cn>
References: <20261127092325.3563681-1-xiaolinkui@126.com>
 <179577180092.3294.8221608635673838533@kernel.org>
Content-Language: en-US
From: Linkui Xiao <xiaolinkui@126.com>
In-Reply-To: <179577180092.3294.8221608635673838533@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3V2fNLw1rrxUfEA--.18322S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtry5JrWxWF4rWryUKFWUXFb_yoW8Jr4rpa
	9xuwnrZFn3JryIyF1UJw4Iq3WFk39xGayUJr45K3yjvwn8KF1jgr92qr4qkaykWryS9a4v
	qrWjq3WqvrWvyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UZZ2-UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqA8d82sNL89wpAAA3b

Hi,

On 2026/11/27 17:30, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
Thanks for the reminder. The issue was discovered during manual code
inspection while reviewing the netlabel IPv4 staticlist dump path.
There was no production report or syzbot report.

I will not repost the series just for this. If a v2 is needed for other
reasons, I will include this information in the cover letter and/or
commit message.

Thanks,
Linkui Xiao

