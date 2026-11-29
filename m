Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965005;
	b=sIidSB9YhGnLeLswV5OsLvKH3ukNrsPBY6vu1IpTYk1+EmSKNEaP9wN/WrJJ10pn6DY5
	 cORs1iQyNtfOLWx1Kpk+7KCZTDRBwfKFok80/+ZzzAiMSKpHhyu609TvOER5eSPQioMU1
	 1rGysILQK8yLkwD513DbMeoY3haGaazuj71U8Xi8OZq7lvGXr0JllkZKGT/b41g9dOXGw
	 kJiTMm7hrAhgtdlIGEwZQGH82JZ/S1lMvfh0hKIHX0dBd6KbIZesfcvUkp5agkSKHRMTd
	 BIyXgTCtU2WhRURr6UqPpnSNXYQ9OLiyhZ7VpNwWTZ760wRY/+MXCCYjj4w7p9zGROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xj8hGaB+w5/HuYX2sEqctoaS1b6nV3KG3jd4EMvMqPU=;
	b=lC3KjnxFtTk5f0mxrL7MTJAIhwUPMum+3GG8xIg/VuvoYQYFnu7WVjoDraVXPDyJQruX
	 9A9XgVwxHmXPcV2uDl4efilVEEgT0JMM9DWbmJ8R0/FEKKwUfsrtQIlGWl8ydzwWKopBQ
	 ZVymnJ+wS8G2aQzCfb3jVKV6qvpa8aIKMqm6XYgChBMk3WvzfDFAOXpVNFK+Vs6u/7sL1
	 JXUu2NbxT5QL/AwEZQio3h1Rva6mobWq0bU/koyYxFJ6tqtEVSDLgicgv0nQyvg/jtXOP
	 9wxu7MGUgNdGFS5Wog5wnsVNlek9sQIrDn7WEg6g7+xXCia9ZEBZ+ii2u11h1Ld1qgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQSA+1lI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5CA606A323;
	Sun, 29 Nov 2026 15:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQSA+1lI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7F31F000C1;
	Sun, 29 Nov 2026 15:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795965005;
	bh=xj8hGaB+w5/HuYX2sEqctoaS1b6nV3KG3jd4EMvMqPU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RQSA+1lINyZ0wZ0eHkBvfd8PC4OzHdl7y3ys47wTfGq7pc1u32Qcj80J90tT+0QA7
	 SO7cEV5OawU7i4cmjOYfVG9YJ6rvLpPJseNFZvHb3WcY6VVfTmV8H++MEdBiVb+iDj
	 SKRedXDCT+m8MWPPWRUiv3BW+rKuYMija1Z3Y28oDyRdR89wlRSYZEBU52amr0InN7
	 k8Kdj/702O1sApOsYEO3NdcUKRAKa+M+3qr0FRSWAlAA4ZXi5ZD8fbx957m0n80Ujm
	 ItCsAFuOddR88nNz6BbwRd4ws9QQ7PNZj9H72f0CtK2/eancpPIWxr+gI++qVXHFgV
	 rO0ezyfAp0Oug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34839392B1FB;
	Sun, 29 Nov 2026 15:10:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net/x25: inherit the listening socket's security
 label
 on accept
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179596500400.2331421.4556531715783053824.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 15:10:04 +0000
References: <20261123-x25-v1-1-4432d3892f8b@gmail.com>
In-Reply-To: <20261123-x25-v1-1-4432d3892f8b@gmail.com>
To: Wong Steve <shyckless@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, ms@dev.tdt.de, edumazet@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org, linux-x25@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org,
 paul@paul-moore.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 00:31:20 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> x25_make_new() creates the socket that accept() returns by copying
> fields from the listening socket, but it never clones the listening
> socket's LSM security state -- there is no security_sk_clone(osk, sk).
> The accepted socket therefore keeps the security state that was newly
> allocated for it in x25_alloc_socket(), instead of inheriting the
> listening socket's security state.
> 
> [...]

Here is the summary with links:
  - [net] net/x25: inherit the listening socket's security label on accept
    https://git.kernel.org/netdev/net/c/c972b41fe1a5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


