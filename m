Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026410;
	b=wkDkFnJXl3n56w5f/22+PumrdUKhZ/vB2YYIIkjJILDDukKTvfBGpCW2G0MlXqrUgKxM
	 TeR7w6KanQ91qmI//M7r37qUxdIbUS//eD2I4DH66h8Jv5XLRQQc/ezxD5P5qAtks2OC2
	 GPabgS4fbZIO2dnPix78il+fTkSM3QJjdRJ2eg7GI7SkaXD0E2MFHto69c8M/f4Ie7alw
	 m4nBWOHKbrqewywAa87cCydSTrLVpY0gpMTT9916EysD4UCUDXbIBN4X+Im7pHr09NOPW
	 yINFExz827rHaea48yeRvWlGmsd9Gzj259aWqfDRMy/Zn/hOw36CYlu5J5jevPkMPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026410;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OBPDBhulq7/cbSA0P+KO9lNSL7P0hwksA5/Hg7MiQTk=;
	b=aoEPLWTV6PeHd8wglgF9L2igtAWn8/aSIrW+wNXhGxachMXEH8IJxUFkFFURdlH4nFMN
	 S8dqIjBA7RwbImk9uduCclMwfDpOPHLU+TUGH/o84eH8w7aYPbreZXCwb03+xg0TGEL5a
	 HnfasFmLjxXGQcy0AgNIsLodxTT85gVKiW6fvMBShBPcwVTxS3BTxhfV7Qo/kHp04MCFA
	 lTx8Plr6rPu4KXikbvr/jaWMxWrgVYskV9tdxaHTQWzixiNMdzRdvLdB0t0SMVsXu+kU4
	 9heOKTdJQ0lja1L0+16MnJpx4KgQ5RhDwGaTKwmD7rekP2bJJuJI9O5JphcBcPS8NoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=G+Cal0CC;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE9F606A325;
	Mon, 30 Nov 2026 08:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=G+Cal0CC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=OBPDBhulq7/cbSA0P+KO9lNSL7P0hwksA5/Hg7MiQTk=;
	b=G+Cal0CCJcUDWvZO1k6l2Rj1iYURiuU27SVRCucrwrFFjvV7IoNoHe2+jb3AS0
	+HzsRB1AzZPglIxpJumkjY++kQM2UotrdC/EoLJpBi4BtBm4KUMNCBsi+avS8yeA
	j9WQ/1L/+8i4n2rgGjt4B/avMejUTMJCWPVx1lnQsQh8c=
Message-ID: <3f8e7f21-ddfa-4bed-9225-ed21319db5b5@126.com>
Date: Mon, 30 Nov 2026 16:12:32 +0800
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
Subject: Re: [PATCH net] netlabel: fix duplicate IPv4 entries in the
 staticlist dump
To: netdev-bot+sinfo@kernel.org
Cc: Paul Moore <paul@paul-moore.com>, netdev@vger.kernel.org,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 James Morris <jmorris@namei.org>, linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org, Linkui Xiao <xiaolinkui@kylinos.cn>
References: <20261127092325.3563681-1-xiaolinkui@126.com>
 <20261127092325.3563681-2-xiaolinkui@126.com>
 <179577180965.3294.12209541123439066397@kernel.org>
Content-Language: en-US
From: Linkui Xiao <xiaolinkui@126.com>
In-Reply-To: <179577180965.3294.12209541123439066397@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wDXN+vwLw1rtoQuEQ--.4875S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtry5JrWxWF4rWryUKFWUXFb_yoWDArbE93
	42qw17JayUZF47Aw1UKFn0yrZ7Wa48ur1rGrykGrnxt34kAFZ5uan8Ww1Igw4rXFZavws8
	Wrn0y3sxWws29jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1hID7UUUUU==
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlRAm-GsNL-CnkQAA3Q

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

