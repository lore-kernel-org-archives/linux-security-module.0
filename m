Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697779;
	b=UIoKVJ2nJSq8kxMOKREGQ7WuPq3VQzPh6/h+jggJYhZ86fqA8kv6+3hQ6Wj2F2MunUuZ
	 UM8IILW+jZ4aV/m63oKPUmMr+vorxIaQGYRdIbK87XWniYuqiuTTWze4Kx1QFfjjSAACL
	 Ro5CKvGFVztW7WAL5Erfpmg8S/k8g6hFWrPVhCCQLyP2Bb5f4sGFlvC/aqtfh2R/5VAzR
	 IvIa+ZLdYTVgIB6589/jV44WimGJBaZ5XASMXua+Yy14ms42rM23553m9+vNeYYB78Ls7
	 KHqLnwCXb+7c8IjAUHTWJpDxqti76/1ZJJPaZ/n5fHpgOwSlmFZGct2mjhQipKoR1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697779;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=zQhYlnLvdyOdZJFgKALLozfxOsDAy29JILxm/cAFZtA=;
	b=d0AyQ8u0D4QT5x25j1D1Xk85KczzJFvXOcvene8VpwzhNnAZ3edAktMx50/O6UFS2Jo/
	 l/BZm0/UBhHBv4Me81Rjjtao8q6jQ1nFoxtcTzUUefbsG9M/lecCvmxJPbOtXYAPXHDYI
	 vyapD7NQ/cV3hSEpWHBbVcP+976yGOnxFg321WeoQUC1BWFC6++60nRismrzkLoTcxqDf
	 4L5jBwg/upEqo9eS8cDRcqz7lyhho2BIX1Rc0cmuzRUiXCaiRGsejePGdnpiDbsDJMiIP
	 M/xKjGLoLpxozyQc4wFZxg0oCT0wZKcOcKNUHYHD9c+8VHkAh4wpmqYrVC/nHkOzKfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKid2g6N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4A7606A32F;
	Sat, 19 Dec 2026 16:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKid2g6N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E35F51F000DE;
	Sat, 19 Dec 2026 16:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697779;
	bh=zQhYlnLvdyOdZJFgKALLozfxOsDAy29JILxm/cAFZtA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=dKid2g6NHFiX7pRYOc4fjgpJcqPbEqBZjxTLVwaJjeGrJypDdUftl8fGoC3AZWF+P
	 YrUr2fx3c460muP6rR+ZFhr9rR0uZFFrH1NBrQ0hEn7inKcCu17Jvj3GL1yhCf8Zia
	 LDqS3h/YvSEhpQVkssu2PyBJDG0qpH1PLS19Xb/W45mA63FREUlRnUswJcrBmSjP6j
	 D5Ie0uYoGkM7XWvgi8WB/EAQgmaE7TOIs+E4J8M+lrEZnme5CdEl2sifKEb+4MdYCd
	 MzNEMgeT8ienFTKQdXUq4984tbsaW1KF1cjg2PM4KPG86okPpg1smOH8T7/OW7w/rH
	 Gt+WujeAtd5QA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 24EF5F40066;
	Sat, 19 Dec 2026 11:29:38 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 19 Dec 2026 11:29:38 -0500
X-ME-Sender: <xms:8rAma03B_dxiBT6J7jWt9spDpqKFToUdO6JxGRa6A5FXYqswSW6itA>
    <xme:8rAma55PQej6SF6MQG87N20asI9BapYS2SNq804XmCq9Ww3MnvW2SHuGwv0bygScf
    tlkN-J9-2tLDZSoHubCJTeD0frkY14ZuSiaefWBG_DZx0_NQZ7k6wZM>
X-ME-Proxy-Cause: dmFkZTGAq6glrkR56qoUv0GyzSmgevn9iZJNH4vKGgz1voyjPvZJ0D3UkJ768Yb1pbpjej
    2564vTjf6dNmhDiBVawVGzCDaddBUvv4XysLNh1SmMujbhgwFerz8CWOLKNVifJ0sCIE10
    EZaLYV1tEuIoHHZGV0VexgIMuPHAxppIze+SpHR84pSKZbRCqyeqNYR3ydU8kcNaG6OeDj
    vZE4h7QlHwvFcUO520KwySn9UhZ46oiZNOw3T9tl+oIew+qk4QQYSd/8mISyWbin6dnWiB
    ocqiGiho6vd8hJ2YUS3gMcm8AH1sDIdxqB/77zWxIRLgz9kQkz7vzhohF7UQuiy4+fRsDh
    zt5FDG36QuwrQHafxb4r/u4dWJpooUygFGUCLHv4XnykO88CuruEu53k7ptq+pKtiDu2pR
    pZB19nlN79j/KbsrTbt8i3Wi8b4dsDCFoKMVVqDgjSin/y6QSbFZrj7T7dmE4aku62095Q
    ATVBAGZZb9Wc7r4PKMZKHQQ+XGyxG0vSEHmGyh4HjzzAh5WxIaxGIspKOOxL9xRP7jWcG2
    EjhOgrOueHnVDcoIt/hE1Bb8AjxuxbEuG4E3VmgkG1tUJc1vRDN9kxnxidbXbT3xUIbPsF
    VaOkmCrKaTxXQsjSTJ4x9jopzr19bBZwmpyNSn+3dW76meluARBFQ4slavxw
X-ME-Proxy: <xmx:8rAma3YckGFYWbVmrfEwQMdsSBspjW8gz4vkQrBpGu-62o1mK5dKGQ>
    <xmx:8rAma0N_IpmofS4diNKJrUJho_eJH4gbpBuAWENHIss3GF8I-RrR2g>
    <xmx:8rAma63grL5oimNqq6tlPwQmU8ehmqaWbqqYr1rDPNWWyJwFTn5wIQ>
    <xmx:8rAma4key_1gpYJEvNs4dZQUISaWzsIsRxEQ6kLVqroMoRps7BQ9fg>
    <xmx:8rAma47N52gZSaeRUINL0wkk6YLWUCTRcvxcALHsUu2cWWc7VGDv-Jl2>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id EB135780075; Sat, 19 Dec 2026 11:29:37 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJpH3gwN2XOk
Date: Sat, 19 Dec 2026 11:29:17 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Jakub Kicinski" <kuba@kernel.org>
Cc: "Donald Hunter" <donald.hunter@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Paolo Abeni" <pabeni@redhat.com>,
 "Simon Horman" <horms@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>,
 "Sabrina Dubroca" <sd@queasysnail.net>, "Keith Busch" <kbusch@kernel.org>,
 "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 "Sagi Grimberg" <sagi@grimberg.me>, "Chaitanya Kulkarni" <kch@nvidia.com>,
 "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, "Eric Dumazet" <edumazet@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, netdev@vger.kernel.org,
 linux-nvme@lists.infradead.org, linux-nfs@vger.kernel.org,
 linux-security-module@vger.kernel.org, "Paul Moore" <paul@paul-moore.com>,
 "Hannes Reinecke" <hare@kernel.org>
Message-Id: <a16d3966-9329-4b87-bfa9-300f8a9f2b31@app.fastmail.com>
In-Reply-To: <20261219082257.1864d693@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261219082257.1864d693@kernel.org>
Subject: Re: [PATCH net-next v4 00/10] Deliver TLS session tags to upper-layer
 consumers (NFSD)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Sat, Dec 19, 2026, at 11:22 AM, Jakub Kicinski wrote:
> On Fri, 11 Dec 2026 09:48:01 -0500 Chuck Lever wrote:
>> NFSD controls remote access to its exports today by IP address and
>> hostname. Neither of these are cryptographically secure. For
>> instance, a MitM can replace the response to a server's plaintext
>> DNS query. As a result, a malicious NFS client can pretend to be a
>> client whose hostname matches one that has access to exports it
>> would otherwise be denied access to.
>
> Hi! Sorry for the delay, I went on a long vacation shortly after
> responding to v1. Came back this week and didn't get to this in
> time. Now it's a bit late, Linus may be displeased to see extra 
> lib/ code and uAPI that never hit linux-next.
>
> I kicked off the AI review (was gated by YNL bug):
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-tls-session-tags-v4-5-849356f6c73c@kernel.org
> We fixed the YNL problem so hopefully next time it will just run.
>
> Let's revisit / repost after new year, please

No worries! But do let me know if you'd like some of the other
suggested improvements like specifying the exact character set
for the tags, or the tlshd documentation changes.

-- 
Chuck Lever
